cask "eden" do
  version "0.4.1"
  sha256 "f6cc81fd2b73c0d23013e790c741a671bfee1def41b59ec4ca2f09019425e7c8"

  url "https://github.com/kobums/eden/releases/download/v#{version}/eden-#{version}.zip"
  name "eden"
  desc "여러 터미널의 장점을 모은 macOS 네이티브 터미널"
  homepage "https://github.com/kobums/eden"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "eden.app"
  # eden list 등 CLI — 같은 바이너리가 인자에 따라 GUI/CLI로 나뉜다
  binary "#{appdir}/eden.app/Contents/MacOS/eden"

  zap trash: [
    "~/.config/eden",
    "~/.cache/eden",
  ]
end
