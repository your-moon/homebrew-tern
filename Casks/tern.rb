cask "tern" do
  version "0.3.0"
  sha256 "0a6ae0036b0c5b3ede9b4144c2f09be98040e55cda8b24a30bead33898bb25eb"

  url "https://github.com/your-moon/tern/releases/download/v#{version}/tern-#{version}-macos-arm64.zip"
  name "tern"
  desc "Fast, low-memory SSH terminal"
  homepage "https://github.com/your-moon/tern"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "tern.app"

  zap trash: [
    "~/Library/Application Support/tern",
    "~/Library/Logs/tern",
  ]
end
