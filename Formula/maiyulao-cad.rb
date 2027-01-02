class MaiyulaoCad < Formula
  desc "卖鱼佬看图王 (Maiyulao CAD) — Pure-Rust standalone CAD (.dwg/.dxf) viewer, renderer, vector PDF, Scene-IR & MCP CLI"
  homepage "https://github.com/daugf2527/maiyulao-cad"
  version "14.1.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daugf2527/maiyulao-cad/releases/download/v14.1.0/maiyulao-cad-v14.1.0-darwin-arm64.tar.gz"
      sha256 "68634862e47b90dbe1db205dcf1865ee24412ed0155aa7cc1cbe26c5bd4062b7"
    else
      url "https://github.com/daugf2527/maiyulao-cad/releases/download/v14.1.0/maiyulao-cad-v14.1.0-darwin-x86_64.tar.gz"
      sha256 "088b69a352151ca5c8b83c9b1ef0810b29722c4178688578b1eb7e74bd65367f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daugf2527/maiyulao-cad/releases/download/v14.1.0/maiyulao-cad-v14.1.0-linux-aarch64.tar.gz"
      sha256 "acb193eef7a1800fd64cdaa7bfa5a79609a2e6535ec3436b02b265d72f92ec19"
    else
      url "https://github.com/daugf2527/maiyulao-cad/releases/download/v14.1.0/maiyulao-cad-v14.1.0-linux-x86_64.tar.gz"
      sha256 "58c2445cf6e39df10b2b5a87b824fcae8ab29e6bf493bf4d02d9eca7d273aa16"
    end
  end

  def install
    bin.install "maiyulao-cad"
    bin.install_symlink "maiyulao-cad" => "cadpeek-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maiyulao-cad --version")
  end
end
