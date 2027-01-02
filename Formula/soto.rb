class Soto < Formula
  desc "Manage Git worktrees as workspaces"
  homepage "https://github.com/jcyamacho/soto"
  url "https://github.com/jcyamacho/soto/archive/refs/tags/v0.0.8.tar.gz"
  sha256 "beff9024d4cf63606a8d7b4af0d74d2e9c1353a77297ab15505deefa80226dc3"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/jcyamacho/soto/internal/cli.version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags)
  end

  test do
    assert_match "soto #{version}", shell_output("#{bin}/soto --version")
  end
end
