cask "terraform-backend-git" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.12"
  sha256 arm:          "c91880b5786242fc8f721ecdc5b523f80af2ca2e165555337452e223f8d24997",
         intel:        "93206112b44c10646d7652e2071716ab0dc1b8c34c986d9af1a9f0934a1d5af8", # editorconfig-checker-disable-line
         arm64_linux:  "ba23ad84f3ee75d29ad1b3acd14c84fb0a934d52138d021369e7b65d61489fd3", # editorconfig-checker-disable-line
         x86_64_linux: "2ee998622d2bc85ed669a1ae67a93e0cd8b9eb8867fc839d6bd6f0f622eb0d80"  # editorconfig-checker-disable-line

  url "https://github.com/plumber-cd/terraform-backend-git/releases/download/v#{version}/terraform-backend-git-#{os}-#{arch}"
  name "Terraform Backend Git"
  desc "Terraform HTTP Backend implementation that uses Git repository as storage"
  homepage "https://github.com/plumber-cd/terraform-backend-git"

  livecheck do
    url :stable
    strategy :github_latest
  end

  binary "terraform-backend-git-#{os}-#{arch}", target: "terraform-backend-git"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/terraform-backend-git"]
    end
  end
end
