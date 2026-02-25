class TerminalSnake < Formula
  desc "Retro cross-platform terminal Snake game"
  homepage "https://github.com/tfmalt/terminal-snake"
  version "0.6.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tfmalt/terminal-snake/releases/download/v0.6.26/terminal-snake-v0.6.26-aarch64-apple-darwin.tar.gz"
      sha256 "2b93ed8d78580f1581a76d72a5a271b36085059c8f9b01f4ef47604b81d96e44"
    else
      url "https://github.com/tfmalt/terminal-snake/releases/download/v0.6.26/terminal-snake-v0.6.26-x86_64-apple-darwin.tar.gz"
      sha256 "f6818eb9fe3764e715d12757c406fc6a5b269f05e77278bd33456d9931167332"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tfmalt/terminal-snake/releases/download/v0.6.26/terminal-snake-v0.6.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79da576919a342562008bf27cd98d7e3af861d74aecf6cc514c4c265fd3b85ee"
    else
      url "https://github.com/tfmalt/terminal-snake/releases/download/v0.6.26/terminal-snake-v0.6.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "094974573d924cd0be4afd20d59765a033a60307d96b31f022c1997085c597ab"
    end
  end

  def install
    binary = Dir["**/terminal-snake"].first
    odie "terminal-snake binary not found in release archive" if binary.nil?

    bin.install binary => "terminal-snake"
  end

  test do
    system "#{bin}/terminal-snake", "--help"
  end
end
