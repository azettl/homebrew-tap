cask "duckwork" do
  version "0.15.0"
  sha256 "54a7337ab0e1ed13a9663ab65585dc485d9fc3b04de4941b5a6d2d2efbf4be99"

  url "https://downloads.duckwork.ai/Duckwork-#{version}.zip"
  name "Duckwork"
  desc "Duckwork is a macOS menu bar app for thinking out loud. Talk through a problem with a global hotkey, and only get a response when you ask for one."
  homepage "https://duckwork.ai/"

  livecheck do
    url "https://duckwork.ai/changelog"
    regex(%r{<h2>v?(\d+(?:\.\d+)+)}i)
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Duckwork.app"

  zap trash: "~/Library/Containers/ai.duckwork.app"
end
