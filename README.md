# Telegram MTProto Proxy on Railway

## Files
- `Dockerfile`: uses the pinned MTG image `nineseconds/mtg:2.1.7`.
- `railway.json`: configures the MTG startup command and automatic restarts.

## Railway setup
1. Upload these files to a new GitHub repository, or upload the folder using your preferred deployment workflow.
2. In Railway, create a service from that repository.
3. Add a Railway **secret** environment variable named `SECRET`.
4. Set the service's internal TCP listening port to `443` and enable a public TCP proxy for port `443`.
5. Copy Railway's generated public TCP hostname and port to construct the Telegram proxy link.

Do not put the secret value in GitHub, Dockerfile, or this README.

## Important
This project template does not prove that the proxy is reachable from Telegram. After deployment, check runtime logs for MTG startup errors and test the proxy in Telegram.
