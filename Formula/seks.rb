class Seks < Formula
  desc "Show the key bindings of an app in the terminal"
  homepage "https://github.com/DiscoLord/seks"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DiscoLord/seks/releases/download/v0.2.0/seks-macos-arm64.tar.gz"
      sha256 "e9ebd08801eeeca64b08661d690712877011a61e0a1d7bf3be8adf52d6bfd6dd"
    end
    on_intel do
      url "https://github.com/DiscoLord/seks/releases/download/v0.2.0/seks-macos-x86_64.tar.gz"
      sha256 "4a1e979aef81c10a17f34f3aa3dfaaf4d0124fff8bfd364ceeb4b198befbb133"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DiscoLord/seks/releases/download/v0.2.0/seks-linux-arm64.tar.gz"
      sha256 "6c49761ad0e11004123ce4273de136f5c9920ff3ac6e4b159ee0603dd7da4035"
    end
    on_intel do
      url "https://github.com/DiscoLord/seks/releases/download/v0.2.0/seks-linux-x86_64.tar.gz"
      sha256 "9076247fe216538f85aeb184ce6536098100c643a9039659334b2feeadd74bc2"
    end
  end

  def install
    bin.install "seks"
    bash_completion.install "completions/seks.bash" => "seks"
    zsh_completion.install "completions/_seks"
    fish_completion.install "completions/seks.fish"
  end

  test do
    assert_equal "seks #{version}\n", shell_output("#{bin}/seks --version")
  end
end
