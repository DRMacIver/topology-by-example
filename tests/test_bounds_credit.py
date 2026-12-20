"""A shared ledger entry consumes one interval and pays only its marginal gains."""

import math
import runpy
import subprocess
from copy import deepcopy
from dataclasses import replace
from pathlib import Path

import pytest
import yaml

from topology_by_example.bounds_credit import apportion, measurement, ordered_prs, parse_shared_award
from topology_by_example.scoring import (
    BoundsSnapshot,
    ScopeBounds,
    compute_unified_leaderboard,
    compute_unified_model_leaderboard,
    unclaimed_bounds_steps,
)


def snap(name, upper, lower=1):
    scope = ScopeBounds(10, upper, upper, lower, backend="pyganak")
    return BoundsSnapshot(name, "2026-12-19", name, name, scope, all_props=scope)


def pr(n, who, *, second=None, deps=()):
    return dict(number=n, contributor=who, model=f"Model {who}", depends_on=list(deps),
                createdAt=f"2026-12-19T02:00:{second if second is not None else n:02}Z")


def test_priority_is_earliest_ready_then_number():
    prs = [pr(2, "A", second=1, deps=(3,)), pr(4, "C", second=2),
           pr(3, "B", second=2), pr(1, "D", second=3)]
    assert [p["number"] for p in ordered_prs(prs)] == [3, 2, 4, 1]
    for invalid in ([pr(1, "A", deps=(2,))], [pr(1, "A", deps=(2,)), pr(2, "B", deps=(1,))],
                    [pr(1, "A"), pr(1, "B")]):
        with pytest.raises(ValueError):
            ordered_prs(invalid)


def test_pay_only_new_records_and_cap_at_published_gain():
    history = [snap("previous", 128), snap("base", 256), snap("head", 32)]
    steps = [dict(pr(i, who), after=measurement(snap(str(i), count)))
             for i, (who, count) in enumerate(zip("ABCD", [128, 64, 128, 16]), 1)]
    steps.append(pr(5, "A"))
    report, shares = apportion(history, "base", "head", steps)
    assert [s[-1] for s in shares] == [0, 3000, 0, 3000, 0]
    assert sum(s[-2] for s in shares) == report.effective_delta_bits == 2


def test_cumulative_rounding_and_conditional_credit():
    history = [snap("base", 100), snap("head", 50)]
    counts = measurement(snap("middle", 100))
    counts["u_cons"] = 61
    first = dict(pr(1, "A"), after=counts)
    _, shares = apportion(history, "base", "head", [first, pr(2, "B")])
    assert shares[0][-1] == math.floor(1500 * math.log2(100 / 61))
    assert shares[1][-1] == 3000 - shares[0][-1]


def test_shared_admission_credits_only_progress_on_the_original_set():
    def expanded(name, upper):
        old = snap(name, upper)
        new = replace(old.all_props, n_props=11, u_zfc=2 * upper, u_cons=2 * upper)
        return replace(old, all_props=new, admitted=("extra",), before_admission=old.all_props)

    history = [snap("base", 128), expanded("head", 32)]
    first = dict(pr(1, "A"), after=measurement(expanded("middle", 64)))
    _, shares = apportion(history, "base", "head", [first, pr(2, "B")])
    assert [s[-1] for s in shares] == [3000, 3000]


def test_shared_credit_and_invalid_measurements():
    history = [snap("base", 128), snap("head", 32)]
    raw = dict(id="shared", date="2026-12-19", scope="all", base_snapshot="base", head_snapshot="head",
               points=6000, delta_bits_mature=2,
               steps=[pr(1, "A"), dict(pr(2, "A"), after=measurement(snap("middle", 64)), points=3000),
                      dict(pr(3, "B"), points=3000)])

    def parse(data):
        return parse_shared_award(data, history, expected_id="shared", source="test")

    award = parse(raw)
    assert award.shares[0].prs == (1, 2)
    assert all(s.id == "shared" for s in award.shares)
    assert unclaimed_bounds_steps(history, [award]) == []
    people = compute_unified_leaderboard(None, [award])
    assert {r.contributor: r.row_points for r in people} == {"A": 3000, "B": 3000}
    models = compute_unified_model_leaderboard(None, [award])
    assert {r.model: r.row_points for r in models} == {"Model A": 3000, "Model B": 3000}
    bad = deepcopy(raw)
    del bad["steps"][1]["after"]
    with pytest.raises(ValueError, match="missing"):
        parse(bad)
    for change in ({"n_props": 12}, {"u_zfc": 32}, {"l_cons": 200}, {"u_cons": False}):
        bad = deepcopy(raw)
        bad["steps"][1]["after"].update(change)
        with pytest.raises(ValueError):
            parse(bad)
    for change in ({"points": 6001}, {"steps": raw["steps"][::-1]}, {"waived": True}):
        with pytest.raises(ValueError):
            parse({**raw, **change})


def test_planner_combines_fetched_ancestry_and_manual_dependencies(monkeypatch):
    cli = runpy.run_path(str(Path(__file__).parents[1] / "tools" / "attribute_bounds.py"))
    a, b, c, parent = [letter * 40 for letter in "abcd"]
    graph = f"{a} {parent}\n{parent} {b}\n{b}\n{c}\n"
    monkeypatch.setattr(subprocess, "run", lambda *args, **kwargs:
                        subprocess.CompletedProcess(args, 0, stdout=graph))
    records = [dict(pr(1, "A"), headRefOid=a), dict(pr(2, "B", deps=(3,)), headRefOid=b),
               dict(pr(3, "B"), headRefOid=c)]
    steps = cli["plan"](records)
    assert [p["number"] for p in steps] == [3, 2, 1]
    assert steps[-1]["depends_on"] == [2]
    history = [snap("base", 128), snap("head", 32)]
    raw = cli["build_award"](history, steps, base="base", head="head", award_id="shared",
                             measurements={2: snap("middle", 64)}, notes="test")
    award = parse_shared_award(yaml.safe_load(yaml.safe_dump(raw)), history,
                               expected_id="shared", source="test")
    assert [(s.prs, s.points) for s in award.shares] == [((3, 2), 3000), ((1,), 3000)]
