class StoreStock < ApplicationRecord
  # 名前を必須にする（空なら保存しない）
  validates :name, presence: true
end