cask "whotoask-app" do
  version "5.0.1"
  sha256 "59b8e7187ba0a21760229ce11a25f7fdd57bb806c270843b0c058c5b4e28cc8b"

  url "https://github.com/dcadolph/whotoask/releases/download/v#{version}/WhoToAsk_#{version}_macos_universal.dmg"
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
