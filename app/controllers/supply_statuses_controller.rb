class SupplyStatusesController < ApplicationController
  def index
    @supply_statuses = current_user.supply_statuses 
  end

  def import
    file = params[:file]
    if file.blank?
      return redirect_to supply_statuses_path, alert: "ファイルを選択してください"
    end

    # メモリ節約のため、大きなファイルを一気に展開しない
    spreadsheet = Roo::Spreadsheet.open(file.path)
    batch = []
    batch_size = 500

    # トランザクションで囲むことで、途中で失敗した際にデータが中途半端に残るのを防ぐ
    SupplyStatus.transaction do
      current_user.supply_statuses.destroy_all
      spreadsheet.each_row_streaming(offset: 1) do |row|
        # 空行をスキップ
        next if row[5]&.value.blank? && row[11]&.value.blank?

        batch << current_user.supply_statuses.build(
          name: row[5]&.value,
          status: row[11]&.value
        )

        # 500件溜まったら一括保存してメモリをクリア
        if batch.size >= batch_size
          SupplyStatus.import(batch)
          batch.clear
        end
      end

      # 最後に残ったデータを保存
      SupplyStatus.import(batch) if batch.any?
    end

    redirect_to supply_statuses_path, notice: "取り込みが完了しました"
  rescue => e
    redirect_to supply_statuses_path, alert: "取り込み中にエラーが発生しました: #{e.message}"
  end

  def destroy_all
    current_user.supply_statuses.destroy_all
    redirect_to supply_statuses_path, notice: "すべてのデータを削除しました"
  end
end