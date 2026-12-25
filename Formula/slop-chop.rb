class SlopChop < Formula
  desc "Strip AI writing tells so text reads like a human wrote it"
  homepage "https://github.com/dcadolph/slop-chop"
  version "0.58.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.58.0/slop-chop_0.58.0_Darwin_arm64.tar.gz"
      sha256 "fbc6de81e05bdac5a52b7c1c55bbabc6a45d122d916e81e656de5d8e4ac93ec2"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.58.0/slop-chop_0.58.0_Darwin_x86_64.tar.gz"
      sha256 "5fcc2428b23df480ae472fa3d5821a0cea7a860da4900a741750bd03f74bc030"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.58.0/slop-chop_0.58.0_Linux_arm64.tar.gz"
      sha256 "ff253fd5347579cafec15456dfa8456c4ea2ada52f51f160f592d64011054649"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.58.0/slop-chop_0.58.0_Linux_x86_64.tar.gz"
      sha256 "321707059667bcd34af019b3b6de77bf061f8d3e8ecdd0c6a830e486460273c0"
    end
  end

  def install
    bin.install "slop-chop"
  end

  test do
    system "#{bin}/slop-chop", "--version"
  end
end
