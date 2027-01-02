cask "ssh-guard" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0"
  sha256 arm:   "bf6b1a1651a56a9b250c6ecc00c768d06c9f681b63c57a7a95a8da9be906b150",
         intel: "6e023bb6a515a975fe823f3e9b49a59329bba3ef3b57bf4ae2b8315bcdc7861b"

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
