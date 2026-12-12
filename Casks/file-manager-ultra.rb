cask "file-manager-ultra" do
  version "0.4.7"
  sha256 "4cd843de6af936b5589cad9fc7fd1a46a49f46a2ffab5a92bf43386a2b5ce82a"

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
