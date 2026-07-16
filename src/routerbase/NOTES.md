# RouterBase

RouterBase has been configured in this dev container.

Environment defaults:

- `ROUTERBASE_BASE_URL`
- `ROUTERBASE_MODEL`
- `OPENAI_BASE_URL`, when `openaiCompatible` is true

Pass your API key through `remoteEnv`:

```jsonc
{
  "remoteEnv": {
    "ROUTERBASE_API_KEY": "${localEnv:ROUTERBASE_API_KEY}",
    "OPENAI_API_KEY": "${localEnv:ROUTERBASE_API_KEY}"
  }
}
```

Learn more: [RouterBase](https://routerbase.com)
