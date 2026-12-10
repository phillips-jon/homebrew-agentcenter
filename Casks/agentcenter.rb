# Homebrew cask. scripts/release.sh fills in version and sha256; copy this file to the tap
# (phillips-jon/homebrew-agentcenter, as Casks/agentcenter.rb) so `brew install --cask phillips-jon/agentcenter/agentcenter` works.
cask "agentcenter" do
  version "0.2.9"
  sha256 "78e89aed8b7cdfc48d5bbd79e3e78cd20950cc627d98fc8f2af888fb2b69f55c"

  url "https://agentcenter.sh/download/AgentCenter-#{version}.dmg"
  name "AgentCenter"
  desc "Stops stray dev servers, sweeps agent disk junk, and checks agent configs"
  homepage "https://agentcenter.sh/"

  livecheck do
    url "https://agentcenter.sh/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "AgentCenter.app"

  zap trash: [
    "~/Library/Application Support/AgentCenter",
    "~/Library/Caches/AgentCenter",
    "~/Library/Preferences/sh.agentcenter.AgentCenter.plist",
  ]
end
