cask "ssh-guard" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.0"
  sha256 arm:   "85afcee9cc2d04c2f408b3e28a649006e87991c9979aa63814e7237494078217",
         intel: "6c502bc8b41c8792f0c0ac9e5de18d45bdacf942d6a1f94076ac1d4fb0cc724d"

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
