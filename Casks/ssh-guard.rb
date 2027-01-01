cask "ssh-guard" do
  arch arm: "arm64", intel: "amd64"

  version "1.7.2"
  sha256 arm:   "bb9d9eb6c7bd4b0d2eaff1216c4234471576b203db24250fb4d8161d486b71a3",
         intel: "58ef416b1c665aa594bb67572944c257930a4410fa05e8ce5840e3ffe3784408"

  url "https://github.com/pandasir/ssh-guard/releases/download/v#{version}/SSH-Guard-macOS-#{arch}.dmg"
  name "SSH-Guard"
  desc "Local-first zero-trust native SSH desktop client"
  homepage "https://pandasir.github.io/ssh-guard/"

  depends_on macos: :ventura

  app "SSH-Guard.app"

  zap trash: [
    "~/Library/Application Support/SSH-Guard",
  ]

  caveats <<~EOS
    Current open-source builds are ad-hoc signed (not Apple notarized).
    If macOS Gatekeeper blocks the first launch, clear the quarantine attribute:
      xattr -dr com.apple.quarantine /Applications/SSH-Guard.app
    Or use the repository helper:
      https://github.com/pandasir/ssh-guard/blob/main/scripts/fix-mac-gatekeeper.sh
  EOS
end
