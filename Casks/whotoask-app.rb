cask "whotoask-app" do
  version "5.2.2"
  sha256 "fe35066999bd90ba1d6195f4a5ddfc3216b3a33538f749ea8fe46d4063514ed5"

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
