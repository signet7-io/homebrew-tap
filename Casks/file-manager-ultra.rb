cask "file-manager-ultra" do
  version "0.4.8"
  sha256 "e888e7c61b34f37faa6e49bf2ce0bf3f6a5ebc1e1ff1d0e579f838bbf13227f1"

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
