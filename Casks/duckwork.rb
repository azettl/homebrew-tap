cask "duckwork" do
  version "0.8.3"
  sha256 "34bf7f299463edaff478b37ee8dc0eb021f84a7e3ea1cfc4129deb7c45346a13"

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
