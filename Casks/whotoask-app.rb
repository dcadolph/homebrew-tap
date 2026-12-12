cask "whotoask-app" do
  version "5.1.0"
  sha256 "fce36cc31a168201e52246d32a842248cb8535b5cc6e7a73742861f367aea117"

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
