"""Independent finite-set and ordered-product checks for construction scheduling."""

from itertools import permutations, product
import json
from random import Random

import pytest

from topology_by_example.construction_agenda import FairAgenda, StateAntichain


def drain(agenda, limit=10000):
    jobs = []
    for _ in range(limit):
        job = agenda.peek()
        if job is None:
            return jobs
        assert agenda.peek() == job
        jobs.append((job.operator, job.args))
        agenda.complete()
    pytest.fail("finite agenda did not exhaust")


def expected_jobs(operators, active):
    return {(op, args) for op, arity in operators
            for args in product(active, repeat=arity)}


def test_dominance_retains_negative_secondary_and_condition_information():
    # Distinct bit positions stand for alpha, not-alpha, a secondary property
    # and a side condition. Neither latter field may be projected away.
    antichain = StateAntichain()
    assert antichain.insert(0, 0).accepted
    assert antichain.dominator(0) == 0  # zero is a valid state and node ID
    assert not antichain.insert(1, 0).accepted
    assert antichain.insert(2, 1 | 16).retired == (0,)
    assert antichain.insert(3, 1 | 64).accepted
    assert antichain.insert(4, 2).accepted
    assert set(antichain.active) == {2, 3, 4}
    result = antichain.insert(5, 1 | 16 | 64)
    assert result.accepted and set(result.retired) == {2, 3}
    assert dict(antichain.active) == {4: 2, 5: 1 | 16 | 64}
    rejected = antichain.insert(9, 1 | 16)
    assert not rejected.accepted and rejected.dominator == 5
    assert not rejected.retired


@pytest.mark.parametrize("order", list(permutations((1, 4, 8, 5, 13))))
def test_antichain_matches_literal_set_maxima_in_every_insertion_order(order):
    antichain = StateAntichain()
    seen = []
    for index, bits in enumerate(order):
        # The oracle uses sets of positions, not the implementation's bit test.
        literals = frozenset(i for i in range(4) if bits & (1 << i))
        expected_accept = not any(literals <= state for state in seen)
        result = antichain.insert(3 * index + 2, bits)
        assert result.accepted is expected_accept
        seen.append(literals)
        maxima = {state for state in seen if not any(state < other for other in seen)}
        actual = {frozenset(i for i in range(4) if value & (1 << i))
                  for value in antichain.active.values()}
        assert actual == maxima


def test_dominator_queries_match_unpruned_superset_oracle():
    rng = Random(79)
    inputs = [rng.randrange(1 << 10) for _ in range(100)]
    antichain = StateAntichain()
    for index, state in enumerate(inputs):
        antichain.insert(7 * index, state)
    for query in range(1 << 10):
        wanted = {i for i in range(10) if query & (1 << i)}
        expected = any(wanted <= {i for i in range(10) if state & (1 << i)}
                       for state in inputs)
        found = antichain.dominator(query)
        assert (found is not None) is expected
        if found is not None:
            assert wanted <= {i for i in range(10) if antichain.active[found] & (1 << i)}


@pytest.mark.parametrize("count", [0, 1, 2, 7])
def test_finite_agenda_enumerates_each_ordered_application_once(count):
    operators = (("unary", 1), ("left", 2), ("right", 2))
    agenda = FairAgenda(operators)
    assert [agenda.append() for _ in range(count)] == list(range(count))
    actual = drain(agenda)
    assert len(actual) == len(set(actual))
    assert set(actual) == expected_jobs(operators, range(count))
    assert agenda.peek() is None


def test_empty_operator_agenda_and_inactive_holes_have_no_phantom_jobs():
    empty = FairAgenda(())
    for _ in range(3):
        empty.append()
    assert drain(empty) == []
    operators = (("unary", 1), ("binary", 2))
    agenda = FairAgenda(operators)
    for index in range(9):
        assert agenda.append(active=index in {0, 3, 8}) == index
    jobs = drain(agenda)
    assert len(jobs) == len(set(jobs))
    assert set(jobs) == expected_jobs(operators, (0, 3, 8))


def test_new_state_is_scheduled_before_older_binary_streams_finish():
    operators = (("unary", 1), ("binary", 2))
    agenda = FairAgenda(operators)
    for _ in range(80):
        agenda.append()
    held = agenda.peek()
    assert held is not None
    newest = agenda.append()
    agenda.complete()
    next_jobs = []
    for _ in range(81):
        job = agenda.peek()
        assert job is not None
        next_jobs.append((job.operator, job.args))
        agenda.complete()
        if ("unary", (newest,)) in next_jobs:
            break
    assert ("unary", (newest,)) in next_jobs
    # There remain thousands of old ordered pairs, so this detects draining
    # whole per-node binary blocks before considering newly discovered states.
    assert len(next_jobs) <= 81
    assert agenda.peek() is not None


def test_older_stream_is_not_starved_when_every_job_appends_a_state():
    agenda = FairAgenda((("binary", 2), ("unary", 1)))
    agenda.append()
    seen = set()
    for _ in range(300):
        job = agenda.peek()
        assert job is not None
        seen.add((job.operator, job.args))
        agenda.append()
        agenda.complete()
        if all(("unary", (index,)) in seen for index in range(3)):
            break
    assert all(("unary", (index,)) in seen for index in range(3))


@pytest.mark.parametrize("binary_names", [("product", "sum"), ("product", "sum", "tensor")])
def test_high_id_owner_interleaves_binary_operators_before_advancing_pairs(binary_names):
    owner = 127
    operators = tuple((name, 2) for name in reversed(binary_names)) + (
        ("square", 1), ("compactify", 1))
    agenda = FairAgenda(operators)
    for _ in range(owner + 1):
        agenda.append()
    expected = [("compactify", (owner,)), ("square", (owner,))]
    expected += [(name, args) for args in ((owner, 0), (0, owner)) for name in binary_names]
    expected += [(binary_names[0], (owner, 1))]
    actual = []
    for _ in range((owner + 1) * len(expected)):
        job = agenda.peek()
        assert job is not None
        if max(job.args) == owner:
            actual.append((job.operator, job.args))
        agenda.complete()
        if len(actual) == len(expected):
            break
    assert actual == expected


def test_checkpoint_between_binary_operators_preserves_pair_then_skips_retired_partner():
    operators = (("product", 2), ("sum", 2), ("unary", 1))
    agenda = FairAgenda(operators)
    owner = 80
    for index in range(owner + 1):
        agenda.append(active=index in {0, 1, owner})
    for _ in range(20):
        job = agenda.peek()
        assert job is not None
        agenda.complete()
        if (job.operator, job.args) == ("product", (owner, 0)):
            break
    else:
        pytest.fail("new owner's first binary pair was not scheduled promptly")
    snapshot = json.loads(json.dumps(agenda.snapshot()))
    restored = FairAgenda.restore(snapshot, operators=operators, node_count=owner + 1,
                                  active_ids=(0, 1, owner))
    owner_jobs = [(op, args) for op, args in drain(restored) if max(args) == owner]
    assert owner_jobs[:3] == [("sum", (owner, 0)), ("product", (0, owner)), ("sum", (0, owner))]
    # Retiring a partner in the middle of the interleaved group must skip the
    # rest of both orientations, without skipping the next live partner.
    agenda.deactivate((0,))
    remaining = [(op, args) for op, args in drain(agenda) if max(args) == owner]
    assert remaining[:4] == [(op, args) for args in ((owner, 1), (1, owner))
                            for op in ("product", "sum")]
    assert not any(0 in args for _, args in remaining)
    assert len(remaining) == len(set(remaining))


def test_retiring_states_skips_future_jobs_but_preserves_a_leased_job():
    operators = (("binary", 2), ("unary", 1))
    agenda = FairAgenda(operators)
    for _ in range(5):
        agenda.append()
    held = agenda.peek()
    assert held is not None
    agenda.deactivate((0, 2))
    assert agenda.peek() == held
    agenda.complete()
    future = drain(agenda)
    assert all(not ({0, 2} & set(args)) for _, args in future)
    assert len(future) == len(set(future))
    assert set(future) == expected_jobs(operators, (1, 3, 4))


def test_appending_after_exhaustion_schedules_both_old_new_orders():
    operators = (("unary", 1), ("binary", 2))
    agenda = FairAgenda(operators)
    agenda.append()
    before = drain(agenda)
    agenda.append()
    after = drain(agenda)
    assert set(after) == expected_jobs(operators, (0, 1)) - set(before)
    assert ("binary", (0, 1)) in after and ("binary", (1, 0)) in after
    assert len(after) == len(set(after))


@pytest.mark.parametrize("leased", [False, True])
def test_snapshot_roundtrip_preserves_remaining_jobs_with_retired_holes(leased):
    operators = (("left", 2), ("unary", 1), ("right", 2))
    agenda = FairAgenda(operators)
    for _ in range(6):
        agenda.append()
    for _ in range(13):
        assert agenda.peek() is not None
        agenda.complete()
    agenda.deactivate((1, 3))
    agenda.append()
    if leased:
        assert agenda.peek() is not None
    snapshot = json.loads(json.dumps(agenda.snapshot()))
    restored = FairAgenda.restore(snapshot, operators=operators, node_count=7,
                                  active_ids=(0, 2, 4, 5, 6))
    assert drain(restored) == drain(agenda)
    assert restored.peek() is None


def test_snapshot_cannot_be_restored_under_a_different_operator_or_node_context():
    operators = (("unary", 1), ("binary", 2))
    agenda = FairAgenda(operators)
    agenda.append()
    agenda.append(active=False)
    snapshot = agenda.snapshot()
    for changed in ({"operators": (("unary", 1),), "node_count": 2, "active_ids": (0,)},
                    {"operators": operators, "node_count": 3, "active_ids": (0,)},
                    {"operators": operators, "node_count": 2, "active_ids": (0, 1)}):
        with pytest.raises(ValueError):
            FairAgenda.restore(snapshot, **changed)


def test_checkpoint_between_retirement_and_completion_replays_only_uncovered_work():
    operators = (("unary", 1), ("binary", 2))
    agenda = FairAgenda(operators)
    agenda.append()
    held = agenda.peek()
    assert held is not None
    agenda.append()
    agenda.deactivate((0,))
    restored = FairAgenda.restore(json.loads(json.dumps(agenda.snapshot())),
                                  operators=operators, node_count=2, active_ids=(1,))
    assert agenda.peek() == held
    agenda.complete()
    expected = drain(agenda)
    assert drain(restored) == expected
    assert set(expected) == expected_jobs(operators, (1,))
    for schedule in (agenda, restored):
        assert schedule.progress()["remaining_upper_bound"] == 0


@pytest.mark.parametrize("corruption", ["missing-stream", "duplicate-stream", "bad-cursor", "negative-count"])
def test_restore_rejects_inconsistent_scheduler_snapshots(corruption):
    operators = (("unary", 1), ("binary", 2))
    agenda = FairAgenda(operators)
    for _ in range(3):
        agenda.append()
    data = json.loads(json.dumps(agenda.snapshot()))
    if corruption == "missing-stream":
        data["queue"].pop()
    elif corruption == "duplicate-stream":
        data["queue"].append(data["queue"][0])
    elif corruption == "bad-cursor":
        data["cursors"][1] = 999
    else:
        data["completed_jobs"] = -1
    with pytest.raises(ValueError):
        FairAgenda.restore(data, operators=operators, node_count=3, active_ids=(0, 1, 2))
