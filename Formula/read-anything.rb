class ReadAnything < Formula
  desc "Menu bar app that reads selected text aloud with local Kokoro TTS"
  homepage "https://github.com/typehead/read-anything"
  version "0.1.0"
  url "https://github.com/typehead/homebrew-tap/releases/download/v0.1.0/Read-Anything-0.1.0-arm64.zip"
  sha256 "9ed7b50e3b2d227d1884c9dc9ae7e3a9759dc24325fbbdcf046847799e6fa5fc"
  depends_on macos: :ventura

  on_intel do
    odie "Only Apple Silicon (arm64) builds are published. Build from source for Intel."
  end

  def install
    prefix.install "Read Anything.app"
    app = prefix/"Read Anything.app"
    # Formula downloads are not quarantined; strip defensively and ad-hoc sign
    # so the unsigned bundle runs on arm64 without Gatekeeper intervention.
    system "/usr/bin/xattr", "-dr", "com.apple.quarantine", app
    system "/usr/bin/codesign", "--force", "--deep", "--sign", "-", app
    (bin/"read-anything").write <<~SH
      #!/bin/bash
      exec open "#{app}"
    SH
    chmod 0555, bin/"read-anything"
  end

  def caveats
    <<~EOS
      Start it from the menu bar with:
        read-anything

      Grant Accessibility permission on first launch:
        System Settings > Privacy & Security > Accessibility

      First launch downloads the Kokoro model (~200 MB).
    EOS
  end
end
