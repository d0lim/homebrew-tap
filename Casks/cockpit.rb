cask "cockpit" do
  version "0.10.0"

  on_macos do
    on_arm do
      sha256 "0014925e3dbe5acbd4cb3307ac060110814e2baa4e533d400cc611695b10ecbd"
      url "https://github.com/d0lim/cockpit/releases/download/v#{version}/cockpit_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "1e2a59c37e7c66c441980ae2cdc01cac320b374baa3b6fafebc3a26c754bcb37"
      url "https://github.com/d0lim/cockpit/releases/download/v#{version}/cockpit_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "db2154c4f36254cacfa51d2b70400a6fdd86c5a060d347adde7211e36e83cc0f"
      url "https://github.com/d0lim/cockpit/releases/download/v#{version}/cockpit_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "f01074617dc3bc8c5794973c0f9d8751eea5481faa863188f142cff5b682bbd7"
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
