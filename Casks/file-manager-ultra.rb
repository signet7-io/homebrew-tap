cask "file-manager-ultra" do
  version "0.5.0"
  sha256 "09ad160c30e661e5ea40f21cb7080809c87fd6e907ea9aaf636276f327693f0d"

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
