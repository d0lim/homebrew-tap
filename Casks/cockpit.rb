cask "cockpit" do
  version "0.9.2"

  on_macos do
    on_arm do
      sha256 "8e4bb163e6e95c436aeddf2885f33d29a15f039c219cd106cff3d69505f21de4"
      url "https://github.com/d0lim/cockpit/releases/download/v#{version}/cockpit_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "1838ad1b47e3cde1467fc8729af48c05d6c8609c770bd4bb232da4e6379bee4c"
      url "https://github.com/d0lim/cockpit/releases/download/v#{version}/cockpit_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "05386dddd630ea6bcc91389e9bb5511f3e30f52eeab98d9f0d3b0ac0c6cb1186"
      url "https://github.com/d0lim/cockpit/releases/download/v#{version}/cockpit_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "83ff143b2c7ec98c77b7ed59bf7b71f74d635214f5e4c9f9a71272fc7d9bafec"
      url "https://github.com/d0lim/cockpit/releases/download/v#{version}/cockpit_#{version}_linux_amd64.tar.gz"
    end
  end

  name "cockpit"
  desc "Runs end-to-end flows against a compose stack"
  homepage "https://github.com/d0lim/cockpit"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  binary "cockpit"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{staged_path}/cockpit"]
    end
  end
end
