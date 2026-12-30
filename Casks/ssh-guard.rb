cask "ssh-guard" do
  arch arm: "arm64"

  version "1.3.7"
  sha256 "39d70338396eadc848703c7dc8111c1279dcbd58f06bd236a800bf178fc49cd0"

  url "https://github.com/pandasir/ssh-guard/releases/download/v#{version}/SSH-Guard-macOS-arm64.dmg",
      verified: "github.com/pandasir/ssh-guard/"
  name "SSH-Guard"
  desc "Local-first zero-trust native SSH desktop client"
  homepage "https://pandasir.github.io/ssh-guard/"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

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
