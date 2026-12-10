# Homebrew cask. scripts/release.sh fills in version and sha256; copy this file to the tap
# (phillips-jon/homebrew-agentcenter, as Casks/agentcenter.rb) so `brew install --cask phillips-jon/agentcenter/agentcenter` works.
cask "agentcenter" do
  version "0.2.5"
  sha256 "584842fd73df9b7521c4b597712ab46256fc59c4c15db39c64ec77861ebc7810"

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
