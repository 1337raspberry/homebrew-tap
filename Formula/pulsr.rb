# Written by scripts/update-formula.sh; changes made here by hand are lost
# at the next release.
class Pulsr < Formula
  desc "Ridge visualiser in the terminal for whatever the computer is playing"
  homepage "https://github.com/1337raspberry/pulsr"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/1337raspberry/pulsr/releases/download/v0.1.4/pulsr-0.1.4-macos-apple-silicon.tar.gz"
      sha256 "bc27d75a6109b1860e7ddce1f4acda950d22cd9b0f85061aaa34d94007a870d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1337raspberry/pulsr/releases/download/v0.1.4/pulsr-0.1.4-linux-x86_64.tar.gz"
      sha256 "11ff6c1629684a3226b3d49524f04789615ddebeab604248f105c2c71b70dbfd"
    end
    on_arm do
      url "https://github.com/1337raspberry/pulsr/releases/download/v0.1.4/pulsr-0.1.4-linux-arm64.tar.gz"
      sha256 "0fc49c7a73bea124e77cd2ff7527866381abcfe8187aefcfbed845db921a2168"
    end
  end

  def install
    bin.install "pulsr"
  end

  test do
    assert_match "pulsr [options]", shell_output("#{bin}/pulsr -help 2>&1")
  end
end
