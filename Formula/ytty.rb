class Ytty < Formula
  desc "Browse and watch YouTube in the terminal"
  homepage "https://github.com/landonpoch/ytty"
  url "https://static.crates.io/crates/ytty/ytty-0.1.0.crate"
  sha256 "dfddea78ca8b5c4f00eda36a8f5474e0904429e64ade21b07c21720c20527bf8"
  license "MIT"

  bottle do
    root_url "https://github.com/landonpoch/homebrew-tap/releases/download/ytty-0.1.0"
    sha256 cellar: :any, arm64_tahoe:  "6b69487156c3ae0e269078dcfdffdeca22b4549ea37695f14fbc57db1c222aec"
    sha256 cellar: :any, x86_64_linux: "bb2c3d28ab612afedb28e20740be1866c280f494eb53f39293a84e11af581aea"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  # The built-in player decodes and plays with FFmpeg's libraries.
  depends_on "ffmpeg"
  depends_on "yt-dlp"

  # FFmpeg's Rust bindings are generated with libclang, which macOS has built in.
  uses_from_macos "llvm" => :build

  on_linux do
    depends_on "alsa-lib"
    # tplay fetches over the system's TLS, which is OpenSSL on Linux.
    depends_on "openssl@4"
  end

  def install
    ENV["LIBCLANG_PATH"] = formula_opt_lib("llvm").to_s if OS.linux?
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Videos play inside ytty. To open them in a separate window instead,
      press p to switch to mpv (brew install mpv) or VLC (brew install --cask vlc).

      To use your YouTube login (subscriptions, history), start ytty with
      your browser's cookies:
        ytty --browser chrome
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ytty --version")
  end
end
