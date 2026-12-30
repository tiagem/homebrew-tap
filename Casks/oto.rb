cask "oto" do
  version "0.2.0"
  sha256 "c07ed3d9011bcec899209fad113c373e0b00417b132ae5b3be52c80803a6b038"

  url "https://github.com/tiagem/oto/releases/download/v#{version}/Oto-#{version}.zip"
  name "Oto"
  desc "Control for Sony headphones, around a 3D model of them"
  homepage "https://github.com/tiagem/oto"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Oto.app"

  uninstall quit: "io.github.tiagem.oto"

  zap trash: "~/Library/Preferences/io.github.tiagem.oto.plist"

  caveats <<~EOS
    Oto isn't notarized by Apple, so macOS blocks it the first time. Open it once, then
    press Open Anyway in System Settings > Privacy & Security.
  EOS
end
