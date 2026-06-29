// Entry point for the build script in your package.json
import "@hotwired/turbo-rails"
import "./controllers"
import * as bootstrap from "bootstrap"

document.addEventListener("DOMContentLoaded", () => {
  const dropZone = document.getElementById('drop-zone');
  const fileInput = document.getElementById('file-input');
  const form = document.getElementById('upload-form');

  // ドラッグ中のスタイル変更など
  dropZone.addEventListener('dragover', (e) => {
    e.preventDefault();
    dropZone.style.backgroundColor = '#f0f0f0';
  });

  dropZone.addEventListener('dragleave', () => {
    dropZone.style.backgroundColor = '#fff';
  });

  // ドロップ時の処理
  dropZone.addEventListener('drop', (e) => {
    e.preventDefault();
    dropZone.style.backgroundColor = '#fff';

    if (e.dataTransfer.files.length > 0) {
      // ドロップされたファイルをinputにセット
      fileInput.files = e.dataTransfer.files;
      // フォームを自動送信
      form.submit();
    }
  });
});
