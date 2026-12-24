cask "whotoask-app" do
  version "5.2.3"
  sha256 "3ccf09ebabb9c755833362eb0b4139b3a5a7b794c6cedb4ba5206c12f3dce1c5"

  url "https://github.com/dcadolph/whotoask/releases/download/v#{version}/WhoToAsk_#{version}_macos_universal.zip"
  name "WhoToAsk"
  desc "Menu bar owl that finds who to ask about a topic"
  homepage "https://whotoask.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "WhoToAsk.app"

  uninstall quit: "com.dcadolph.whotoask"

  zap trash: "~/Library/Containers/com.dcadolph.whotoask"
end
