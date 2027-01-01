class Soto < Formula
  desc "Manage Git worktrees as workspaces"
  homepage "https://github.com/jcyamacho/soto"
  url "https://github.com/jcyamacho/soto/archive/refs/tags/v0.0.5.tar.gz"
  sha256 "3bb4162979263d97f9b65dac1b167600d8f294a98c6d596d34a32165ec34ffdb"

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
