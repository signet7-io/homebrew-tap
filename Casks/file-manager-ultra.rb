cask "file-manager-ultra" do
  version "0.4.6"
  sha256 "6cc8ace8eb80c722ea0f1e5e9f159f4c73cce61049ad98ae1b9ed679fc9b20ae"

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
