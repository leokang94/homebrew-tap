# release workflow 가 생성한다 (leokang94/soopgil scripts/formula.ts). 직접 고치지 말 것.
class Soopgil < Formula
  desc "Local, browser-based git graph + changes viewer with review-to-agent"
  homepage "https://github.com/leokang94/soopgil"
  version "0.1.2"
  license "MIT"

  # tarball 의 바이너리를 bin/ 에 넣기만 한 bottle 이다. bottle 을 pour 하면 source build 전 검사
  # (Xcode 버전 등)를 건너뛰고, any_skip_relocation 이라 pour 가 바이너리(와 그 서명)를 고치지 않는다.
  bottle do
    root_url "https://github.com/leokang94/soopgil/releases/download/v0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "d69c2e33a55ac5ae1a198fe5dac929265498e87b5d0bb9ebe9051095090d6c94"
    sha256 cellar: :any_skip_relocation, ventura:       "e68fc0953f664ec345dec7d1c65a98974b355a7477be7c67478a0fea248fe5bb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1f8dd29e4bd4690500f193b1425d0e0ea01ce1b29f06b5def7b1cbec928d5ae8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "afa56cca91ff12932071abeac8855ec09ff828c834436ae4ff042704e6778039"
  end

  on_macos do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.2/soopgil-v0.1.2-darwin-arm64.tar.gz"
      sha256 "c4477d77c308a78684929757b42e060f447c7c3dfa47b813d0e41a407022efc9"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.2/soopgil-v0.1.2-darwin-x64.tar.gz"
      sha256 "7d0b1e00472b19ff2be7804cf8e66b74f73287525b5d62da7697f0b962bc659c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.2/soopgil-v0.1.2-linux-arm64.tar.gz"
      sha256 "a5380a5ec55cd2e376941cbf6f32e7831fd5e8fc40a2a971526d1c5b1248e218"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.2/soopgil-v0.1.2-linux-x64.tar.gz"
      sha256 "61a633b3cbc848869e1c68102fffad3bda58be98ed278150f0efca673e6fcbe1"
    end
  end

  def install
    bin.install "soopgil"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/soopgil --version").strip
  end
end
