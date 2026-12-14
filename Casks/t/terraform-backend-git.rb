cask "terraform-backend-git" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.12"
  sha256 arm:   "c91880b5786242fc8f721ecdc5b523f80af2ca2e165555337452e223f8d24997",
         intel: "93206112b44c10646d7652e2071716ab0dc1b8c34c986d9af1a9f0934a1d5af8" # editorconfig-checker-disable-line

  url "https://github.com/plumber-cd/terraform-backend-git/releases/download/v#{version}/terraform-backend-git-darwin-#{arch}"
  name "Terraform Backend Git"
  desc "Terraform HTTP Backend implementation that uses Git repository as storage"
  homepage "https://github.com/plumber-cd/terraform-backend-git"

  livecheck do
    url :stable
    strategy :github_latest
  end

  binary "terraform-backend-git-darwin-#{arch}",
         target: "terraform-backend-git" # editorconfig-checker-disable-line

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{bin}}/terraform-backend-git"]
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraform-backend-git version 2>&1")
  end
end
