cask "eps-quick-look" do
  version "1.1.1"
  sha256 "f0214bba21ee2676dfcfc5738a1fba4c2cdbad21d43a36fa78418a1f7901783b"

  url "https://github.com/flewgg/EPS-Quick-Look/releases/download/v#{version}/EPS-Quick-Look.dmg"
  name "EPS Quick Look"
  desc "Quick Look preview extension for EPS files"
  homepage "https://flew.gg/eps-quick-look"

  disable! date: "2027-01-31", because: "is now downloaded from https://flew.gg/eps-quick-look and updates itself"

  auto_updates true

  app "EPS Quick Look.app"
end
