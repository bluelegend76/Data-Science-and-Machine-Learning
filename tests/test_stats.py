import numpy as np
import pytest

from datalab.stats import zscore


def test_zscore_has_zero_mean_and_unit_variance():
    z = zscore(np.array([1.0, 2.0, 3.0, 4.0, 10.0]))
    assert z.mean() == pytest.approx(0.0)
    assert z.std() == pytest.approx(1.0)


def test_zscore_rejects_constant_input():
    with pytest.raises(ValueError):
        zscore(np.ones(5))
