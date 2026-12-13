"""Exercise both the batched search and its subprocess wall-clock limit."""

import importlib
import json
from pathlib import Path

import pytest


@pytest.fixture
def batch(monkeypatch):
    pytest.importorskip("z3")
    monkeypatch.syspath_prepend(str(Path(__file__).parents[1] / "tools"))
    return importlib.import_module("finite_poset_z3_batch")


def settings(**overrides):
    return {
        "sizes": [3, 4, 5], "timeout_seconds": 5, "model_limit": 100, "height": None,
        "random_seed": 0, "known": None, "all_sizes": False, **overrides,
    }


@pytest.mark.parametrize("backend", ({}, {"solver": "bitblast"}))
def test_batch_searches_multiple_sizes_and_resumes(batch, tmp_path, backend):
    gaps = tmp_path / "gaps.json"
    gaps.write_text(json.dumps({"minimal_unwitnessed_assignments": [
        ["connected", "euler-characteristic-zero"], ["empty"],
    ]}))
    out = tmp_path / "progress.json"
    targets = batch.load_targets(gaps)
    report = batch.run_batch(targets, settings(**backend), out, jobs=2)
    first, second = report["targets"]
    assert [(a["n"], a["status"]) for a in first["attempts"]] == [(3, "exhausted"), (4, "witnessed")]
    assert first["attempts"][1]["witnesses"][0]["values"]["euler-characteristic-zero"]
    assert first["attempts"][1]["solver_checks"] >= 1
    assert [(a["n"], a["status"]) for a in second["attempts"]] == [
        (3, "exhausted"), (4, "exhausted"), (5, "exhausted"),
    ]
    assert json.loads(out.read_text()) == report
    assert batch.run_batch(targets, settings(**backend), out, resume=True) == report
    with pytest.raises(ValueError, match="different targets or settings"):
        batch.run_batch(targets, settings(timeout_seconds=3, **backend), out, resume=True)


def test_hard_timeout_kills_worker(batch, tmp_path):
    slow = tmp_path / "slow.py"
    slow.write_text("from time import sleep\nsleep(30)\n")
    result = batch.attempt(["connected"], 8, settings(timeout_seconds=0.1), script=slow)
    assert result["n"] == 8
    assert result["status"] == "hard-timeout"
