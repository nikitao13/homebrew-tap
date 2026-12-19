class Dog < Formula
  desc "Tiny 3D spinning, barking, chonky mini dachshund for your terminal"
  homepage "https://github.com/nikitao13/dog"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "576721940587296b8b414abd1e4088844aca94ec8aeb7505d540fb0df252c234"
    end

    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "38f8642e8b262baedf013039057ac9e698f370ee9f0191dbf4c3d2088445bbcb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbe8147584d855e57f4e037607f1fcbb2293b2c59fb5223752caa2b60bb421bd"
    end
  end

  def install
    bin.install "dog"
  end

  test do
    assert_predicate bin/"dog", :exist?
  end
end
