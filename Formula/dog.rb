class Dog < Formula
  desc "Tiny 3D spinning, barking, chonky mini dachshund for your terminal"
  homepage "https://github.com/nikitao13/dog"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d1971a2105b65fc508d7287ba122f1c83295295c10b610a4abb01820ee11137a"
    end

    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "405111bce45bc1ec761cb997887cdb69bcacb83ca35e989967a3c0484afac906"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a4b890589e136e8a6fa70b53e9e80203b8df0c2e6a647f78f1a62b35399faed"
    end
  end

  def install
    bin.install "dog"
  end

  test do
    assert_predicate bin/"dog", :exist?
  end
end
