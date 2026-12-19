class Dog < Formula
  desc "Tiny 3D spinning, barking, chonky mini dachshund for your terminal"
  homepage "https://github.com/nikitao13/dog"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8c7b8c34a7191df4f7fcc8583cc9cdcf170be74fce0810c4aa4d2a38172dad01"
    end

    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "acfd3c051af31a20953272e4df5bfd0ee342e11c6a9d6b083508436d123fb03f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10257a319f271f660863cd647b9e4a6362afc52f8d2c3e81209a85f0c56ce320"
    end
  end

  def install
    bin.install "dog"
  end

  test do
    assert_predicate bin/"dog", :exist?
  end
end
