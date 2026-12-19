# release workflow 가 생성한다 (leokang94/soopgil scripts/formula.ts). 직접 고치지 말 것.
class Soopgil < Formula
  desc "Local, browser-based git graph + changes viewer with review-to-agent"
  homepage "https://github.com/leokang94/soopgil"
  version "0.1.1"
  license "MIT"

  # tarball 의 바이너리를 bin/ 에 넣기만 한 bottle 이다. bottle 을 pour 하면 source build 전 검사
  # (Xcode 버전 등)를 건너뛰고, any_skip_relocation 이라 pour 가 바이너리(와 그 서명)를 고치지 않는다.
  bottle do
    root_url "https://github.com/leokang94/soopgil/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "99989dcbc0d281484a648f87ee09157aa24d578c42515c7d70c7d74e0c943ab4"
    sha256 cellar: :any_skip_relocation, ventura:       "ff909c82ac8b13f08322440ca52800bfe2709a1d16f5ba743f1c3289ffb8fbda"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f9e5ccbaafc5039fc58e088e7478876f5ecca5ad45e8393161c4d5fe577dee68"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b6437377de6431180b3401252f658c4a7f83c0b7bc6f3eb690b82e7e7769a576"
  end

  on_macos do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.1/soopgil-v0.1.1-darwin-arm64.tar.gz"
      sha256 "a7541afe27e883515cabb431a414ddc09eff98d2c872f081a2ea8b5cb7fb38f0"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.1/soopgil-v0.1.1-darwin-x64.tar.gz"
      sha256 "e23748c3f0ac4371cb14138d4d15c22a4d69d8d91f1de05246bf2025e51f45ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.1/soopgil-v0.1.1-linux-arm64.tar.gz"
      sha256 "10110e38a58e473187eacecab6927f39f2e8ed9dae4b77cea2c505ec9b36ea24"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.1/soopgil-v0.1.1-linux-x64.tar.gz"
      sha256 "e17bee861bba788fa482125be268d564f51a3eba15cdc7bc007811b28a4f6844"
    end
  end

  def install
    bin.install "soopgil"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/soopgil --version").strip
  end
end
