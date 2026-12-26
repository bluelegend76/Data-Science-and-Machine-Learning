# Notebooks

Exploration lives here. Reusable code does not: when a function is worth
keeping, move it into `src/datalab/` and import it.

- Number notebooks in order: `01_...`, `02_...`.
- Outputs are stripped automatically on commit (pre-commit + nbstripout), so
  diffs stay readable. Run `make setup` once to install the hooks.
- Start JupyterLab with `make lab`.
