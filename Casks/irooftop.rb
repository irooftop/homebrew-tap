cask "irooftop" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.11"
  sha256 arm:   "212b9ebc5715715e60bab66d138dd5d0c61597a3e3c7d4627c7ab13d4c7b16ca",
         intel: "474b70af7ebd6b93c421bbfe7705bb18504cd951f94cc10a6dc52d915c271ad1"

  url "https://github.com/irooftop/rooftop/releases/download/v#{version}/iRoof.top_#{version}_#{arch}.dmg"
  name "iRoof.top"
  desc "Talk to the people you miss: continue a chat with an LLM in their style"
  homepage "https://iroof.top/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "iRoof.top.app"

  zap trash: [
    "~/Library/Application Support/top.iroof.desktop",
    "~/Library/Caches/top.iroof.desktop",
    "~/Library/Preferences/top.iroof.desktop.plist",
    "~/Library/Saved Application State/top.iroof.desktop.savedState",
    "~/Library/WebKit/top.iroof.desktop",
  ]

  caveats <<~EOS
    iRoof.top is not notarized by Apple yet. Open it once, then allow it in
    System Settings → Privacy & Security → Open Anyway. Step by step:
    https://irooftop.github.io/guide/unsigned-apps
  EOS
end
