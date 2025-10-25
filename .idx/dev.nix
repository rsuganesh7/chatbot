# To learn more about how to use Nix to configure your environment
# see: https://developers.google.com/idx/guides/customize-idx-env
{ pkgs, ... }: {
  # Which nixpkgs channel to use.
  channel = "stable-24.05"; # or "unstable"

  # Use https://search.nixos.org/packages to find packages
  packages = [
    pkgs.nodejs_20
  ];

  # Sets environment variables in the workspace
  env = {};

  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      "dbaeumer.vscode-eslint"
    ];

    # Workspace lifecycle hooks
    workspace = {
      # Runs when a workspace is first created
      onCreate = {
        npm-install = "cd ai-chat-bot && npm install";
      };
    };

    # Web preview configuration
    previews = {
      enable = true;
      previews = {
        web = {
          # Command to start the web server
          command = ["sh" "-c" "cd ai-chat-bot && npm install && npm run dev -- --port $PORT"];
          # The web manager will open a web view when the port is ready
          manager = "web";
        };
      };
    };
  };
}
