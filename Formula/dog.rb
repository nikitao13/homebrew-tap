class Dog < Formula
  desc "Tiny 3D spinning, barking, chonky mini dachshund for your terminal"
  homepage "https://github.com/nikitao13/dog"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b24941625a6391cd452a2c979226aa14cba0ea2c15cd6d5a41ab4926e9ac3787"
    end

    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d076d77b6e45dcbd7133f5c181339f8f385b3db374d7318159f90f12d8567b4a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikitao13/dog/releases/download/v#{version}/dog-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd59590c173a7d94115842aec392b6e62b3def352766bbbd1f8edbdff1fee531"
    end
  end

  def install
    bin.install "dog"
  end

  test do
    assert_predicate bin/"dog", :exist?
  end
end
