class Soto < Formula
  desc "Manage Git worktrees as workspaces"
  homepage "https://github.com/jcyamacho/soto"
  url "https://github.com/jcyamacho/soto/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "445668be0dbc5347efeb7907e55a931319679a6140fe3b6c70ad85f299053777"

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
