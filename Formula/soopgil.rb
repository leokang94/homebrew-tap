# release workflow 가 생성한다 (leokang94/soopgil scripts/formula.ts). 직접 고치지 말 것.
class Soopgil < Formula
  desc "Local, browser-based git graph + changes viewer with review-to-agent"
  homepage "https://github.com/leokang94/soopgil"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.0/soopgil-v0.1.0-darwin-arm64.tar.gz"
      sha256 "34867c8f4121963f63d9fd77d86a820ba79d65cc113e87fab9b151c9c291cb95"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.0/soopgil-v0.1.0-darwin-x64.tar.gz"
      sha256 "0a00138912d06b3496856be320493204d188d647cae5ffc1ea1cf30505fc64d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.0/soopgil-v0.1.0-linux-arm64.tar.gz"
      sha256 "3495446d9edd612058231848f0de39db451fbfbfd9ea84b89310f5fe843bba47"
    end
    on_intel do
      url "https://github.com/leokang94/soopgil/releases/download/v0.1.0/soopgil-v0.1.0-linux-x64.tar.gz"
      sha256 "9284365197e68dfdcd53117bd6db8cfb7a0572ee1154e434a452891e32f95590"
    end
  end

  def install
    bin.install "soopgil"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/soopgil --version").strip
  end
end
