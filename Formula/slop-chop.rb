class SlopChop < Formula
  desc "Strip AI writing tells so text reads like a human wrote it"
  homepage "https://github.com/dcadolph/slop-chop"
  version "0.56.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.56.0/slop-chop_0.56.0_Darwin_arm64.tar.gz"
      sha256 "3bf11d9122700dc2ddf16fbcf8d58c7c037690ce17ba6350b9b95f312fad8a70"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.56.0/slop-chop_0.56.0_Darwin_x86_64.tar.gz"
      sha256 "51873379a49037700daa5b4819f0e5a8963e9cec259ed1add4305836f46cba61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.56.0/slop-chop_0.56.0_Linux_arm64.tar.gz"
      sha256 "1de0261144f9a134b58b21286eca98b7ceb13a29b77b4061ef09f6d4e1e7b427"
    end
    on_intel do
      url "https://github.com/dcadolph/slop-chop/releases/download/v0.56.0/slop-chop_0.56.0_Linux_x86_64.tar.gz"
      sha256 "c0dedf104ce3909114cea4c66c1d1ec14382a192e9490856f2ee48d650281f9d"
    end
  end

  def install
    bin.install "slop-chop"
  end

  test do
    system "#{bin}/slop-chop", "--version"
  end
end
