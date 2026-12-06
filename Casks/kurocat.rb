cask "kurocat" do
  version "5.2.0"
  sha256 "b82da03af587fbbb7b159ac67f7945ae4cd4ccbe541dab335a18bea5a88a13b0"

  url "https://github.com/qianyiai/KuroCat/releases/download/v#{version}/KuroCat-v#{version}-macos-universal.dmg"
  name "KuroCat"
  desc "Minimalist open-source 3D/2D transparent desktop cat typing & AI companion"
  homepage "https://kurocat.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "KuroCat.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/KuroCat.app"],
        must_succeed: false
  end

  uninstall quit: "com.kurocat.pet"

  zap trash: [
    "~/Library/Application Support/com.kurocat.pet",
    "~/Library/Application Support/kuro-cat-pet",
    "~/Library/Caches/com.kurocat.pet",
    "~/Library/Preferences/com.kurocat.pet.plist",
    "~/Library/Saved Application State/com.kurocat.pet.savedState",
  ]

  caveats <<~EOS
    KuroCat is open-source software without Apple commercial notarization.
    Quarantine attributes are cleared automatically during installation.

    To enable global keyboard & mouse reactions on macOS, please grant
    KuroCat permission in:
      System Settings -> Privacy & Security -> Accessibility
      System Settings -> Privacy & Security -> Input Monitoring
  EOS
end
