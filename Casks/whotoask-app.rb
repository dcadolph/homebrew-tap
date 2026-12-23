cask "whotoask-app" do
  version "5.2.1"
  sha256 "ca5117537d7273edb7d5778e0523b5d701d71cac8474b98a6ca2a002453bbd86"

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
