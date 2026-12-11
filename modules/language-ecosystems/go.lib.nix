{ ... }: {
    modules.devshell.go =
        { ... }:
        {
            lib,
            config,
            pkgs,
            ...
        }:
        let
            lint = "${lib.getExe pkgs.golangci-lint} run --enable=gocritic";
            treefmtLint = pkgs.writeShellApplication {
                name = "golangci-lint-treefmt";
                runtimeInputs = [ (config.go).package ];
                text = ''
                    # treefmt passes files, but golangci-lint needs Go packages and a module context.
                    root=$(pwd -P)
                    declare -A modules=()
                    for file in "$@"; do
                        dir=.
                        if [[ "$file" == */* ]]; then
                            dir="''${file%/*}"
                        fi
                        dir=$(cd -- "''${dir:-/}" && pwd -P)
                        while [[ "$dir" == "$root" || "$dir" == "''${root%/}/"* ]]; do
                            if [[ -f "$dir/go.mod" ]]; then
                                modules["$dir"]=1
                                break
                            fi
                            if [[ "$dir" == "$root" ]]; then
                                break
                            fi
                            dir="''${dir%/*}"
                            dir="''${dir:-/}"
                        done
                    done

                    status=0
                    for dir in "''${!modules[@]}"; do
                        (cd -- "$dir" && ${lint} ./...) || status=1
                    done
                    exit "$status"
                '';
            };
        in
        {
            options.go = {
                enable = lib.mkEnableOption "Go tooling for this shell";

                package = lib.mkOption {
                    type = lib.types.package;
                    default = pkgs.go;
                    defaultText = lib.literalExpression "pkgs.go";
                    description = "The Go toolchain package to use.";
                };
            };

            config = lib.mkIf (config.go).enable {
                packages = [
                    (config.go).package
                    pkgs.gopls
                    pkgs.gofumpt
                    pkgs.golangci-lint
                ];

                commands = [
                    {
                        name = "go-lint";
                        help = "Run golangci-lint with Go Critic enabled.";
                        command = ''
                            exec ${lint} "$@"
                        '';
                    }
                ];

                formatting.treefmt = {
                    programs.gofumpt = {
                        enable = true;
                        priority = 1;
                    };
                    settings.formatter.golangci-lint = {
                        command = lib.getExe treefmtLint;
                        includes = [ "*.go" ];
                        excludes = [
                            "vendor/**"
                            "**/vendor/**"
                        ];
                        priority = 2;
                    };
                };
            };
        };
}
