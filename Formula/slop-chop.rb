class SlopChop < Formula
  desc "Strip AI writing tells so text reads like a human wrote it"
  homepage "https://github.com/dcadolph/slop-chop"
  version "0.57.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.1/slop-chop_0.57.1_Darwin_arm64.tar.gz"
      sha256 "9d5b72fecbe47cba213eceb1a73473f84882a51f86cd41cc5416d23a4415d261"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.1/slop-chop_0.57.1_Darwin_x86_64.tar.gz"
      sha256 "969c382fecb30b5aea3f9388a58ddd22899f6e17325da566d478413d6ef6bd15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.1/slop-chop_0.57.1_Linux_arm64.tar.gz"
      sha256 "9bbccce3457678343013238375a88e1294e717a59b1a50749b8cfcb141b12d2f"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.1/slop-chop_0.57.1_Linux_x86_64.tar.gz"
      sha256 "ba8d0db2cc90a16b8b5b9cce258b2456192c8c63e92692d1d9e1cd7b474c9e2b"
    end
  end

  def install
    bin.install "slop-chop"
  end

  test do
    system "#{bin}/slop-chop", "--version"
  end
end
