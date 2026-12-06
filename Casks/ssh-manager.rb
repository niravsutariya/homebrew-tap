cask "ssh-manager" do
  version "1.0.2"
  sha256 :no_check

  url "https://github.com/niravsutariya/SSH-Manager/releases/download/v#{version}/SSH-Manager-#{version}.dmg"
  name "SSH Manager"
  desc "Native desktop app for managing OpenSSH connections"
  homepage "https://github.com/niravsutariya/SSH-Manager"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "SSH Manager.app"

  zap trash: [
    "~/Library/Application Support/SSH Manager",
    "~/Library/Logs/SSH Manager",
  ]
end
