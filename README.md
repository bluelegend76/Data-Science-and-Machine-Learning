# Data-Science-and-Machine-Learning

[![CI](https://github.com/bluelegend76/Data-Science-and-Machine-Learning/actions/workflows/ci.yml/badge.svg)](https://github.com/bluelegend76/Data-Science-and-Machine-Learning/actions/workflows/ci.yml)

A collaborative learning project in data science and machine learning.
Reusable code lives in a tested, installable Python package (`datalab`);
exploration lives in notebooks.

> **Status:** early setup. Project descriptions and results will be added here
> as the first projects take shape.

## Quick start

You need [uv](https://docs.astral.sh/uv/getting-started/installation/) and `make`.

```sh
git clone https://github.com/bluelegend76/Data-Science-and-Machine-Learning.git
cd Data-Science-and-Machine-Learning
make setup     # virtualenv, pinned dependencies, git hooks
make check     # lint, format check, tests (what CI runs)
make lab       # JupyterLab
```

`make help` lists every command.

## Layout

| Path | What it is |
|---|---|
| `src/datalab/` | Reusable code (the importable package) |
| `tests/` | Tests for the package |
| `notebooks/` | Exploration, numbered in order |
| `scripts/` | Thin runnable entry points |
| `configs/` | Experiment settings (YAML) |
| `data/` | Local data, not committed. See its README |
| `docs/notes/` | Learning notes |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Apache License 2.0. See [LICENSE](LICENSE).
