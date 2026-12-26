"""Small statistics helpers: a deliberately simple first module to test."""

from __future__ import annotations

import numpy as np


def zscore(x: np.ndarray) -> np.ndarray:
    """Standardize to zero mean and unit variance."""
    x = np.asarray(x, dtype=float)
    std = x.std()
    if std == 0:
        raise ValueError("cannot standardize a constant array")
    return (x - x.mean()) / std
