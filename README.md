# chef-autotouch

Official Chef Infra cookbook for installing and configuring the [Autotouch AI](https://www.autotouch.ai) CLI (`autotouch`).

Autotouch is the AI-first sales engagement platform for growing sales teams. AI agents research accounts, find verified emails and mobiles, build sequences, and queue parallel-dialer calls. Reps approve every email and message before it goes out, and have the conversations.

## Features

- Zero external cookbook dependencies (Chef Infra Client `>= 16.0`).
- Downloads the official [`autotouch-go`](https://github.com/Autotouch-AI/autotouch-go) CLI release archive via `remote_file` with built-in SHA-256 `checksum` verification and extracts `/usr/local/bin/autotouch`.
- Manages `/etc/autotouch/config.json` with `sensitive true` so API keys are never written to Chef logs or diffs.

## Usage

Add `autotouch` to your run list:

```json
{
  "run_list": [
    "recipe[autotouch::default]"
  ]
}
```

Or include it from a wrapper cookbook:

```ruby
include_recipe 'autotouch::default'
```

## Attributes

| Attribute | Default | Description |
| --- | --- | --- |
| `node['autotouch']['version']` | `'0.2.0'` | Release version of `autotouch` CLI to install. |
| `node['autotouch']['install_dir']` | `'/usr/local/bin'` | Target directory for the `autotouch` binary. |
| `node['autotouch']['config_dir']` | `'/etc/autotouch'` | Directory for `config.json`. |
| `node['autotouch']['manage_config']` | `true` | Whether to manage `config.json`. |
| `node['autotouch']['api_base_url']` | `'https://app.autotouch.ai/api'` | Autotouch REST API base URL. |
| `node['autotouch']['api_key']` | `nil` | Optional Autotouch API key (written via `sensitive true`). |

## Publishing to Chef Supermarket

```bash
knife supermarket share autotouch "Utilities" -o ..
```

## Links

- Website: [https://www.autotouch.ai](https://www.autotouch.ai)
- API Quickstart: [https://www.autotouch.ai/docs/api/quickstart](https://www.autotouch.ai/docs/api/quickstart)
- Autotouch CLI & Go SDK: [https://github.com/Autotouch-AI/autotouch-go](https://github.com/Autotouch-AI/autotouch-go)

## License

MIT — see [LICENSE](LICENSE).
