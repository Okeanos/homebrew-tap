cask "prek" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.6.2"
  sha256 arm:          "81e19d8896b08786084373f37a85181df9972c7f0cc8ed4efd1f7034e3f64bc5",
         intel:        "b1bcbbd6266271e8054e0675ad66d7065a218b2a8aa27e3d47196c16afdda264",
         arm64_linux:  "1e26cae7fefd0055291923dd0b2492dad502696a7acc29d64bc9110218f61712",
         x86_64_linux: "fb79ab5581e7aec52bb13c5e00903c71f8e2e7502af9d4b0a5428229cd735e00"

  url "https://github.com/j178/prek/releases/download/v#{version}/prek-#{arch}-#{os}.tar.gz"
  name "prek"
  desc "Prek is a fast Git hook manager designed as a drop-in alternative to pre-commit"
  homepage "https://github.com/j178/prek"

  livecheck do
    url :stable
    strategy :github_latest
  end

  binary "prek-#{arch}-#{os}/prek", target: "prek"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/prek-{{arch}}-apple-darwin/prek"]
    end
  end
end
