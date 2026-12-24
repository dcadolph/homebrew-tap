class SlopChop < Formula
  desc "Strip AI writing tells so text reads like a human wrote it"
  homepage "https://github.com/dcadolph/slop-chop"
  version "0.57.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.0/slop-chop_0.57.0_Darwin_arm64.tar.gz"
      sha256 "37c08fb0c03dabd22fa15adc6e122fd8eca3e9697206cd02a7a586370b3b8780"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.0/slop-chop_0.57.0_Darwin_x86_64.tar.gz"
      sha256 "d260f6b6cb7ff3d1c6ef998ae94353b98c14b763918e2bfbe600fa2f65279df6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.0/slop-chop_0.57.0_Linux_arm64.tar.gz"
      sha256 "cf111b2b402c48dfac2e9b424faf49857a08285527a24cacb5c1c44d7a23d842"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.57.0/slop-chop_0.57.0_Linux_x86_64.tar.gz"
      sha256 "8f40ef6e4cd27177682b551f754235907322ac54f976406d8bb86655a6c40fcb"
    end
  end

  def install
    bin.install "slop-chop"
  end

  test do
    system "#{bin}/slop-chop", "--version"
  end
end
