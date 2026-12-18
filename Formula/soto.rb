class Soto < Formula
  desc "Manage Git worktrees as workspaces"
  homepage "https://github.com/jcyamacho/soto"
  url "https://github.com/jcyamacho/soto/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "8416e88375b6ea12418edd2fa02294a4e9dda88f6d034d38170309428b9bff76"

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
