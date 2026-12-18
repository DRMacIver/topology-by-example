"""Tests of tools/row_transfers.py helpers (no content or Lean needed)."""

import importlib.util
import sys
from pathlib import Path

TOOLS = Path(__file__).parents[1] / "tools"
sys.path.insert(0, str(TOOLS))  # row_transfers imports solution_witness_search from tools/
_spec = importlib.util.spec_from_file_location("row_transfers", TOOLS / "row_transfers.py")
tool = importlib.util.module_from_spec(_spec)
sys.modules["row_transfers"] = tool
_spec.loader.exec_module(tool)


def test_resolution_of_single_and_multi_award_records():
    assert tool._resolution({"resolution": "proved"}) == "proved"
    assert tool._resolution({"resolution": "consistent", "awards": [{"resolution": "proved"}]}) == "consistent"
    # a list of awards: a full resolution wins over a half award, whatever the order
    assert tool._resolution({"awards": [{"resolution": "consistent"}, {"resolution": "disproved"}]}) == "disproved"
    assert tool._resolution({"awards": [{"resolution": "proved"}, {"resolution": "consistent"}]}) == "proved"
    assert tool._resolution({"awards": [{"resolution": "consistent"}]}) == "consistent"
    assert tool._resolution({"awards": []}) is None
    assert tool._resolution({}) is None
