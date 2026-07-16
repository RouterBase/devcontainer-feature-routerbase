# RouterBase Dev Container Feature

[RouterBase](https://routerbase.com) provides an OpenAI-compatible API gateway at `https://routerbase.com/v1`.

This Dev Container Feature adds RouterBase/OpenAI-compatible environment defaults to a development container.

## Usage

```jsonc
{
  "features": {
    "ghcr.io/routerbase/devcontainer-feature-routerbase/routerbase:0.1.1": {
      "model": "google/gemini-2.5-flash"
    }
  },
  "remoteEnv": {
    "ROUTERBASE_API_KEY": "${localEnv:ROUTERBASE_API_KEY}",
    "OPENAI_API_KEY": "${localEnv:ROUTERBASE_API_KEY}"
  }
}
```

The feature writes `/usr/local/share/routerbase/routerbase.env` and appends environment defaults to `/etc/profile.d/routerbase.sh`.

## Links

- [RouterBase](https://routerbase.com)
- [RouterBase docs](https://docs.routerbase.com/)
- [Dev Container Features](https://containers.dev/features)

## License

MIT
