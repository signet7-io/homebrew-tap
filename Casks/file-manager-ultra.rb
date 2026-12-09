cask "file-manager-ultra" do
  version "0.4.5"
  sha256 "9159a07907acf4ccdcb19716d5e6230bc6a5a5b2e25ffba69672dd4eebb8e7c6"

  url "https://filemanagerultra.net/downloads/#{version}/FileManagerUltra-#{version}-macos-universal.dmg"
  name "File Manager Ultra"
  desc "Multi-pane file manager with an integrated terminal"
  homepage "https://filemanagerultra.net/"

  livecheck do
    url "https://filemanagerultra.net/downloads/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on :macos

  app "FileManagerUltra.app"

  zap trash: [
    "~/Library/Application Support/file-manager-ultra",
    "~/Library/Application Support/FileManagerUltra",
  ]
end
