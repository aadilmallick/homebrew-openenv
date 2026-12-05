class Openenv < Formula
  desc "Safe CRUD for local .env files, built for agents"
  homepage "https://github.com/aadilmallick/openenv-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aadilmallick/openenv-cli/releases/download/v0.1.0/openenv-macos-aarch64"
      sha256 "511514bb88189d07e9b2221238bc90a489db1ec9f86f10ed7e43e5ca3ff38cba"
    else
      url "https://github.com/aadilmallick/openenv-cli/releases/download/v0.1.0/openenv-macos-x86_64"
      sha256 "e5f5d445eb28a4da149cdabc8557c82e004721a6ca8afb1f4ac4bee0cdfaa767"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aadilmallick/openenv-cli/releases/download/v0.1.0/openenv-linux-aarch64"
      sha256 "8195f57ded0c7481936a53bd0a0b63622c40f63dd09874f1ce004c5433804c2f"
    else
      url "https://github.com/aadilmallick/openenv-cli/releases/download/v0.1.0/openenv-linux-x86_64"
      sha256 "f07f7525632bd0c5e581df438ca25a7da9b202a016886c4a071de8c0b2518259"
    end
  end

  def install
    asset = if OS.mac?
      Hardware::CPU.arm? ? "openenv-macos-aarch64" : "openenv-macos-x86_64"
    else
      Hardware::CPU.arm? ? "openenv-linux-aarch64" : "openenv-linux-x86_64"
    end
    bin.install asset => "openenv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openenv --version")
  end
end
