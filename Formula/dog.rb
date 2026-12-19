class Dog < Formula
  desc "Tiny 3D spinning, barking, chonky mini dachshund for your terminal"
  homepage "https://github.com/nikitao13/dog"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1a265c5fdf3d658a3e34c65ea69d489900be32ac147c5efbbc0e2b515bb62b67"
    end

    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "5528378d3ee2b21869f82d226b7b5c91c31db1c92606b9f0af08aad89311d9dc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d5df831e730c8219e39717004ab356d7d6d083613dd2ef2863ace5ea6257ed5"
    end
  end

  def install
    bin.install "dog"
  end

  test do
    assert_predicate bin/"dog", :exist?
  end
end
