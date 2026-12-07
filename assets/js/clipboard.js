const copyButton = document.getElementById("copyShareButton");
const copyStatus = document.getElementById("copyStatus");
const quickShareText = document.getElementById("quickShareText");
const copyLabel = copyButton.textContent.trim();
const copiedLabel = copyButton.dataset.copied || "已複製";
const failedLabel = copyButton.dataset.failed || "複製失敗，請手動選取文字";

copyButton.addEventListener("click", async () => {
  try {
    await navigator.clipboard.writeText(quickShareText.textContent.trim());
    copyStatus.textContent = copiedLabel;
    copyButton.textContent = copiedLabel;
    setTimeout(() => {
      copyStatus.textContent = "";
      copyButton.textContent = copyLabel;
    }, 2000);
  } catch (error) {
    copyStatus.textContent = failedLabel;
  }
});
