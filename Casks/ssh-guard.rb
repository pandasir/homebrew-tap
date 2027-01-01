cask "ssh-guard" do
  arch arm: "arm64", intel: "amd64"

  version "1.8.0"
  sha256 arm:   "c5a01f10d7ca3363e0094e24989fb5aa64bac3203c977a9524e9655658596ede",
         intel: "7ac6a48a885ed74ee13dd5f0df9eef597446be2fb7e4ff052a35cb03e0eebddc"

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
