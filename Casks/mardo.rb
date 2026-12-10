cask "mardo" do
  version "1.2.5"
  sha256 "97bb4db6c4628eedd2d417eeb9407d79c9cf5d46d150d653cce3ab23da557b55"

  url "https://github.com/FloofLogic/mardo/releases/download/v#{version}/Mardo.zip"
  name "Mardo"
  desc "Native file-first Markdown viewer and editor"
  homepage "https://mardo.app/"

  livecheck do
    url "https://downloads.flooflogic.com/mardo/release.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Mardo.app"
  binary "Mardo.app/Contents/Helpers/mardo", target: "mardo"

  caveats "Open Mardo once to turn on its Quick Look previews and thumbnails in Finder. " \
          "On that first launch, Mardo asks macOS to become the default app for .md files. " \
          "If the request is declined, select a .md file in Finder and use " \
          "File > Get Info > Open with > Mardo > Change All."
end
