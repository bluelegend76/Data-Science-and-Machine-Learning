# Contributing

## Workflow

1. Branch from `main`: `feat/short-name`, `fix/...`, `docs/...`, `chore/...`.
2. Commit as often as you like. Messy branch history is fine.
3. Open a pull request. CI must pass, and the other person reviews.
4. **Squash-merge.** `main` keeps one meaningful commit per change.

`main` is protected: nothing is pushed to it directly. Every change goes through
a pull request, and the `check` CI job must pass before the squash button works.

The squash commit message follows
[Conventional Commits](https://www.conventionalcommits.org/):
`feat:`, `fix:`, `docs:`, `build:`, `ci:`, `test:`, `refactor:`, `chore:`.

## Setup

```sh
make setup
```

This installs pinned dependencies and the pre-commit hooks. The hooks run
Ruff and strip notebook outputs on every commit; if one modifies a file, stage
it again and recommit.

### With Nix (optional)

`flake.nix` provides Python 3.13, uv, make and git, pinned by `flake.lock`. Python
packages still come from `uv.lock`. With direnv: run `direnv allow` once in the
clone. Without it: `nix develop`. Then `make setup` as above. Personal additions
go in `.envrc.local` (untracked). Not using Nix? Ignore `flake.nix` and `.envrc`.

## Day to day

```sh
make test       # tests
make format     # auto-format
make check      # everything CI runs
uv add <pkg>    # add a dependency (commit pyproject.toml and uv.lock)
uv add --dev <pkg>
```

## Conventions

- Reusable code goes in `src/datalab/` with tests in `tests/`; notebooks
  import from the package instead of copying code.
- Never commit data or model files; document how to get them instead.
- Set random seeds and keep hyperparameters in `configs/`.
