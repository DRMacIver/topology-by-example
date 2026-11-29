import shutil
from pathlib import Path

import pytest

FIXTURES = Path(__file__).parent / "fixtures"


@pytest.fixture
def toy(tmp_path) -> Path:
    """A writable copy of the valid synthetic toy source (plus its bibliography)."""
    shutil.copy(FIXTURES / "index.yaml", tmp_path / "index.yaml")
    dest = tmp_path / "toy"
    shutil.copytree(FIXTURES / "toy", dest)
    return dest
