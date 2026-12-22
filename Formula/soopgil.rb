# release workflow 가 생성한다 (leokang94/soopgil scripts/formula.ts). 직접 고치지 말 것.
class Soopgil < Formula
  desc "Local, browser-based git graph + changes viewer with review-to-agent"
  homepage "https://github.com/leokang94/soopgil"
  version "0.1.3"
  license "MIT"

  # tarball 의 바이너리를 bin/ 에 넣기만 한 bottle 이다. bottle 을 pour 하면 source build 전 검사
  # (Xcode 버전 등)를 건너뛰고, any_skip_relocation 이라 pour 가 바이너리(와 그 서명)를 고치지 않는다.
  bottle do
    root_url "https://github.com/leokang94/soopgil/releases/download/v0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "2914c44f662477f63212c1155ed5f40d9c2b6183a8792cfdf786a9a56e53ccaf"
    sha256 cellar: :any_skip_relocation, ventura:       "a398730fac704b105b80f34df5d07de7d5839963a44e9bc4e293507cfcbd335d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "adb57c1f64fa4bd40df4bf703735f8cd21e49459041a97ea504becff1a369905"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3ac6bcb20ff5890c5eeea825b08b2412f17dd31b1792c77d1fcf5a8889e05d3c"
  end

  on_macos do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.3/soopgil-v0.1.3-darwin-arm64.tar.gz"
      sha256 "5cdf740dc6c1d36a2c6d1e4d8d805b32025c8e27ba39a1635a7bd49c3725c02a"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.3/soopgil-v0.1.3-darwin-x64.tar.gz"
      sha256 "b92b5eb5c6dbca3a8b26ca5400d9ba845332e9bbdba05bc99fb3f400f4180412"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.3/soopgil-v0.1.3-linux-arm64.tar.gz"
      sha256 "a8f102108e1c1a6521b285659333911a06fccc5ed543cde4ee38e23492a8d5c7"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.3/soopgil-v0.1.3-linux-x64.tar.gz"
      sha256 "442a270e417304b94fc6bd5280f422c73636cb1a218261908a3e398c74b01269"
    end
  end

  def install
    bin.install "soopgil"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/soopgil --version").strip
  end
end
