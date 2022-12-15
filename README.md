[![Increment Version on Merge](https://github.com/im-open/get-keyvault-secret-value-action/actions/workflows/increment-version-on-merge.yml/badge.svg)](https://github.com/im-open/get-keyvault-secret-value-action/actions/workflows/increment-version-on-merge.yml)

# Get Azure KeyVault secret value

Output Azure KeyVault secret value if enabled

## Index

- [Inputs](#inputs)
- [Outputs](#outputs)
- [Example](#example)
- [Contributing](#contributing)
  - [Incrementing the Version](#incrementing-the-version)
- [Code of Conduct](#code-of-conduct)
- [License](#license)

---
### Pre-requisites

- Install `pre-commit`
- Run `pre-commit install` to setup the run `terraform format` on every commit
- This action requires that the `actions/checkout` action has run and a `fetch-depth: 0` has been set.  The action cannot examine the tags and branches of the repository unless they've been pulled down.

## Inputs

| Parameter | Is Required | Description           |
| --------- | ----------- | --------------------- |
| `vault-name` | true | Azure KeyVault resource name. |
| `secret-name` | true | Azure KeyVault Secret name. |
| `azure-credentials` | false | Azure credentials if you are not logging into Azure outside of this action. |

> Additional inputs can be found on the [action definition](https://github.com/im-enrollment/resolve-release-tag-action/blob/main/action.yml)

## Outputs

| Output | Description                                                                                                                             |
| ------ | ------------ |
| `result` | Masked secret value. |

> Additional outputs can be found on the [action definition](https://github.com/im-enrollment/resolve-release-tag-action/blob/main/action.yml)

## Example

```yml
jobs:
  job1:
    runs-on: ubuntu-latest
    steps:
      - name: Get 
        uses: im-enrollment/get-keyvault-secret-value-action@latest
        with:
          vault-name: BDAIM-S-NA26-KV
          secret-name: John-Hancock
          azure-credentials: ${{ secrets.AZURE_CREDENTIALS }}

```

## Contributing

When creating new PRs please ensure:

1. For major or minor changes, at least one of the commit messages contains the appropriate `+semver:` keywords listed under [Incrementing the Version](#incrementing-the-version).
1. The action code does not contain sensitive information.

When a pull request is created and there are changes to code-specific files and folders, the `auto-update-readme` workflow will run.  The workflow will update the action-examples in the README.md if they have not been updated manually by the PR author. The following files and folders contain action code and will trigger the automatic updates:

- `action.yml`
- `get-keyvault-secret-value.ps1`

There may be some instances where the bot does not have permission to push changes back to the branch though so this step should be done manually for those branches. See [Incrementing the Version](#incrementing-the-version) for more details.

### Incrementing the Version

The `auto-update-readme` and PR merge workflows will use the strategies below to determine what the next version will be.  If the `auto-update-readme` workflow was not able to automatically update the README.md action-examples with the next version, the README.md should be updated manually as part of the PR using that calculated version.

This action uses [git-version-lite] to examine commit messages to determine whether to perform a major, minor or patch increment on merge.  The following table provides the fragment that should be included in a commit message to active different increment strategies.
| Increment Type | Commit Message Fragment                     |
| -------------- | ------------------------------------------- |
| major          | +semver:breaking                            |
| major          | +semver:major                               |
| minor          | +semver:feature                             |
| minor          | +semver:minor                               |
| patch          | *default increment type, no comment needed* |

## Code of Conduct

This project has adopted the [im-open's Code of Conduct](https://github.com/im-open/.github/blob/main/CODE_OF_CONDUCT.md).

## License

Copyright &copy; 2022, Extend Health, LLC. Code released under the [MIT license](LICENSE).

[git-version-lite]: https://github.com/im-open/git-version-lite
