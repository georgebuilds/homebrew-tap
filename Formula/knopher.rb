class Knopher < Formula
  desc "Zero-dependency local CLI for OKF v0.3 Markdown knowledge bundles"
  homepage "https://github.com/georgebuilds/knopher"
  url "https://github.com/georgebuilds/knopher/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "6c01b8c0fd2a6b6550a6b14c167dcc963e584b3096ca18663b56063a8f922756"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = "-s -w -X github.com/georgebuilds/knopher/internal/cli.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/knopher"
    bin.install_symlink "knopher" => "knp"
  end

  test do
    (testpath/"index.md").write <<~MD
      ---
      okf_version: "0.3"
      title: Test Bundle
      ---
    MD
    (testpath/"orders.md").write <<~MD
      ---
      type: Metric
      title: Customer Orders
      tags: [sales]
      status: stable
      ---

      # Overview

      Recognized customer orders.
    MD

    system bin/"knopher", "--root", testpath, "validate", "--strict"
    assert_match "orders.md", shell_output("#{bin}/knp --root #{testpath} search orders")
    assert_match "knp #{version}", shell_output("#{bin}/knp --version")
  end
end
