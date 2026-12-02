"""Resumable construction search against small, synthetic transfer calculi."""

from contextlib import contextmanager
from dataclasses import replace
from itertools import product
import json
import hashlib
from pathlib import Path
from random import Random

import pytest

from topology_by_example.construct import ConstructionSearch, parse_assignment
from topology_by_example.content import (
    Axiom, Case, Condition, SpaceCondition, evaluate, load_content, parse_expr,
)


FIXTURE = Path(__file__).parent / "fixtures" / "content"
PROPERTIES = ("alpha", "beta", "gamma")


@pytest.fixture
def toy():
    """Three rows, each missing a different property; intersection needs all three."""
    content = load_content(FIXTURE)
    content.spaces = {sid: content.spaces[sid] for sid in ("s001", "s011", "s110")}
    content.theorems = {tid: theorem for tid, theorem in content.theorems.items()
                        if theorem.kind == "transfer"}
    template = next(value for space in content.spaces.values() for value in space.values.values())
    rows = {"s001": (True, False, True), "s011": (False, True, True),
            "s110": (True, True, False)}
    for sid, values in rows.items():
        for prop, value in zip(PROPERTIES, values):
            content.spaces[sid].values[prop] = replace(
                template, space=sid, property=prop, value=str(value).lower(), status="lean")
    for theorem in content.theorems.values():
        theorem.status = "lean"
    assert not content.problems
    return content


@contextmanager
def searching(content, **kwargs):
    search = ConstructionSearch(content, **kwargs)
    try:
        yield search
    finally:
        search.close()


def saved(search, path):
    search.save(path)
    return json.loads(path.read_text())


def add_secondary(content):
    content.properties["hidden"] = replace(
        content.properties["alpha"], id="hidden", name="Hidden", role="secondary")


def add_implication(content, *, status="lean", axioms=(), conclusion=("beta", True)):
    source = load_content(FIXTURE).theorems["alpha-implies-beta"]
    content.theorems[source.id] = replace(source, status=status, axioms=axioms,
                                          conclusion=conclusion)


def add_axiom(content):
    content.axioms["choice"] = Axiom(
        "choice", "Toy choice", "TC", "cited", "Toy assumption.",
        content.root / "axioms" / "choice.md", lean="True")


def test_parse_assignment_preserves_signed_partial_query_and_contradiction(toy):
    assert parse_assignment(toy, " alpha, ~gamma, alpha ") == (
        ("alpha", True), ("gamma", False))
    assert parse_assignment(toy, "alpha,~alpha") == (("alpha", True), ("alpha", False))


@pytest.mark.parametrize("query", ["", "  ", "missing", "~~alpha", "alpha,", ",alpha"])
def test_parse_assignment_rejects_empty_or_unknown_literals(toy, query):
    with pytest.raises(ValueError):
        parse_assignment(toy, query)


def test_search_finds_and_replays_a_recipe_requiring_two_operations(toy):
    query = parse_assignment(toy, "~alpha,~beta,~gamma")
    with searching(toy) as search:
        assert search.answer(query)["status"] == "search_incomplete"
        assert search.advance(queries=[query]) == "queries_answered"
        answer = search.answer(query)
        assert answer["status"] == "witness"
        assert answer["recipe"].count("sum(") == 2
        assert all(sid in answer["recipe"] for sid in toy.spaces)
        assert len(answer["trace"]) == 5  # three leaves and both intermediate results
        assert answer["recipe"] in answer["trace"]
        row = evaluate(toy, parse_expr(answer["recipe"]))
        assert all(row.get(prop) is False for prop in PROPERTIES)
        assert set(answer["derivations"]) == set(PROPERTIES)
        assert all(d["status"] == "lean" for d in answer["derivations"].values())


def test_partial_negative_query_does_not_treat_unknown_as_false(toy):
    add_secondary(toy)
    with searching(toy, operators=[]) as search:
        answer = search.answer(parse_assignment(toy, "~gamma"))
        assert answer["status"] == "witness"
        assert answer["recipe"] == "s110"
        assert set(answer["derivations"]) == {"gamma"}
        unknown = search.answer(parse_assignment(toy, "~hidden"))
        assert unknown["status"] == "construction_exhausted"
        assert unknown["near_misses"]
        assert all(item["missing"] == ["~hidden"] for item in unknown["near_misses"])
        assert not unknown["conflicting_recipes"]


def test_satisfiable_nonmatch_is_distinct_from_a_theorem_refutation(toy):
    # Remove the only row violating alpha => beta before adding that rule.
    toy.spaces.pop("s001")
    add_implication(toy)
    with searching(toy) as search:
        refuted = search.answer(parse_assignment(toy, "alpha,~beta"))
        assert refuted["status"] == "refuted"
        assert {r["theorem"] for r in refuted["refutation"]["rules"]} == {
            "alpha-implies-beta"}
        assert {tuple(lit) for lit in refuted["refutation"]["query_core"]} == {
            ("alpha", True), ("beta", False)}
        assert search.advance(stop_when_found=False) == "exhausted"
        missing = search.answer(parse_assignment(toy, "alpha,beta,gamma"))
        assert missing["status"] == "construction_exhausted"
        assert "refutation" not in missing
        assert missing["conflicting_recipes"]


def test_contradictory_query_is_refuted_without_a_theorem(toy):
    with searching(toy) as search:
        answer = search.answer(parse_assignment(toy, "alpha,~alpha"))
        assert answer["status"] == "refuted"
        assert answer["refutation"]["rules"] == []


def test_unverified_rule_is_not_a_refutation_or_witness(toy):
    add_secondary(toy)
    add_implication(toy, status="proved", conclusion=("hidden", True))
    with searching(toy, operators=[]) as search:
        assert search.answer(parse_assignment(toy, "alpha,~hidden"))["status"] == (
            "construction_exhausted")
        assert search.answer(parse_assignment(toy, "hidden"))["status"] == (
            "construction_exhausted")


def test_lower_status_implication_cannot_create_a_spurious_contradiction(toy):
    add_implication(toy, status="proved")  # s001 has verified alpha and not beta
    with searching(toy) as search:
        query = parse_assignment(toy, "alpha,~beta")
        assert search.answer(query)["status"] == "witness"
        assert search.advance(stop_when_found=False) == "exhausted"
        assert search.answer(query)["status"] == "witness"
    assert toy.theorems["alpha-implies-beta"].status == "proved"


def test_lower_status_premise_cannot_feed_a_verified_rule(toy):
    add_secondary(toy)
    toy.spaces = {"s110": toy.spaces["s110"]}
    space = toy.spaces["s110"]
    space.values["hidden"] = replace(space.values["alpha"], property="hidden", status="proved")
    add_implication(toy, conclusion=("gamma", True))
    toy.theorems["alpha-implies-beta"].hypotheses = (("hidden", True),)
    with searching(toy, operators=[]) as search:
        assert search.answer(parse_assignment(toy, "~gamma"))["status"] == "witness"
        assert search.answer(parse_assignment(toy, "gamma"))["status"] == "construction_exhausted"
        assert search.answer(parse_assignment(toy, "hidden"))["status"] == "construction_exhausted"
    assert space.values["hidden"].status == "proved"


@pytest.mark.parametrize("budget,reason", [
    ({"max_evaluations": 0}, "evaluation_limit"),
    ({"max_states": 3}, "state_limit"),
    ({"seconds": 0}, "time_limit"),
])
def test_caps_leave_search_incomplete_and_can_resume(toy, budget, reason):
    query = parse_assignment(toy, "~alpha,~beta,~gamma")
    with searching(toy) as search:
        assert search.advance(**budget) == reason
        assert search.answer(query)["status"] == "search_incomplete"
        assert search.advance(queries=[query]) == "queries_answered"
        assert search.answer(query)["status"] == "witness"


def test_exhaustive_closure_has_exactly_the_seven_intersection_rows(toy, tmp_path):
    with searching(toy) as search:
        assert search.advance(stop_when_found=False) == "exhausted"
        data = saved(search, tmp_path / "closure.json")
        assert len(data["nodes"]) == 7
        for values in product((False, True), repeat=3):
            answer = search.answer(tuple(zip(PROPERTIES, values)))
            expected = "construction_exhausted" if all(values) else "witness"
            assert answer["status"] == expected, values
        assert search.advance(max_evaluations=0) == "exhausted"


def test_selected_operator_subset_defines_exhaustion_scope(toy):
    query = parse_assignment(toy, "~alpha,~beta,~gamma")
    with searching(toy, operators=[]) as search:
        assert search.advance() == "exhausted"
        assert search.answer(query)["status"] == "construction_exhausted"


def test_binary_agenda_includes_the_reverse_operand_order(toy):
    toy.spaces.pop("s110")
    for space in toy.spaces.values():
        space.values.pop("gamma")
    toy.operators["ordered"] = replace(toy.operators.pop("sum"), id="ordered")
    rule = next(iter(toy.theorems.values()))
    toy.theorems = {"ordered-target": replace(
        rule, id="ordered-target", operator="ordered", rule=None, rule_property=None,
        clauses=((("arg1", "alpha", False), ("arg2", "beta", False),
                  ("result", "gamma", True)),))}
    with searching(toy) as search:
        query = parse_assignment(toy, "gamma")
        assert search.advance(queries=[query]) == "queries_answered"
        assert search.answer(query)["recipe"] == "ordered(s001, s011)"


def test_secondary_information_is_retained_even_when_not_in_query(toy):
    add_secondary(toy)
    source = toy.spaces["s001"]
    toy.spaces = {}
    for sid, hidden in (("a-bad", False), ("z-good", True)):
        values = {p: replace(v, space=sid) for p, v in source.values.items() if p != "gamma"}
        values["hidden"] = replace(values["alpha"], property="hidden",
                                    value=str(hidden).lower())
        toy.spaces[sid] = replace(source, id=sid, values=values)
    toy.operators["lift"] = replace(toy.operators.pop("sum"), id="lift", arity=1)
    rule = next(iter(toy.theorems.values()))
    toy.theorems = {"lift-target": replace(
        rule, id="lift-target", operator="lift", rule=None, rule_property=None,
        clauses=((("arg1", "hidden", False), ("result", "gamma", True)),
                 (("arg1", "alpha", False), ("result", "alpha", True))))}
    with searching(toy) as search:
        query = parse_assignment(toy, "alpha,gamma")
        assert search.advance(queries=[query]) == "queries_answered"
        assert search.answer(query)["recipe"] == "lift(z-good)"


@pytest.mark.parametrize("status,expected", [("lean", "witness"), ("proved", "construction_exhausted")])
def test_hidden_side_conditions_are_retained_only_when_verified(toy, status, expected):
    toy.conditions["inhabited"] = Condition(
        "inhabited", toy.properties["alpha"].forms, "Nonempty X")
    source = toy.spaces["s001"]
    toy.spaces = {}
    for sid, conditions in (("a-bad", {}), ("z-good", {
            "inhabited": SpaceCondition("inhabited", status)})):
        values = {p: replace(v, space=sid) for p, v in source.values.items() if p != "gamma"}
        toy.spaces[sid] = replace(source, id=sid, values=values, conditions=conditions)
    toy.operators["lift"] = replace(toy.operators.pop("sum"), id="lift", arity=1)
    rule = next(iter(toy.theorems.values()))
    toy.theorems = {"lift-target": replace(
        rule, id="lift-target", operator="lift", rule=None, rule_property=None,
        clauses=((("result", "gamma", True),),), conditions=(("arg1", "inhabited"),))}
    with searching(toy) as search:
        assert search.advance(stop_when_found=False) == "exhausted"
        answer = search.answer(parse_assignment(toy, "gamma"))
        assert answer["status"] == expected
        if expected == "witness":
            assert answer["recipe"] == "lift(z-good)"


def test_cache_resume_matches_fresh_exhaustion(toy, tmp_path):
    cache = tmp_path / "nested" / "search.json"
    with searching(toy) as interrupted:
        assert interrupted.advance(max_evaluations=1) == "evaluation_limit"
        interrupted.save(cache)
    with searching(toy) as resumed, searching(toy) as fresh:
        assert resumed.restore(cache) == {"refreshed": False, "skipped": []}
        assert resumed.advance(stop_when_found=False) == "exhausted"
        assert fresh.advance(stop_when_found=False) == "exhausted"
        for values in product((False, True), repeat=3):
            query = tuple(zip(PROPERTIES, values))
            assert resumed.answer(query) == fresh.answer(query)
        resumed_data = saved(resumed, tmp_path / "resumed.json")
        fresh_data = saved(fresh, tmp_path / "fresh.json")
        # Restored scheduling cursors are replayed before declaring exhaustion.
        # The closure is identical even though that safety check consumes extra work.
        assert resumed_data["nodes"] == fresh_data["nodes"]
        assert resumed_data["agenda"] == fresh_data["agenda"]


def test_restored_exhaustion_is_rechecked_within_the_budget(toy, tmp_path):
    cache = tmp_path / "search.json"
    with searching(toy) as old:
        assert old.advance(stop_when_found=False) == "exhausted"
        old.save(cache)
    with searching(toy) as current:
        current.restore(cache)
        assert current.answer(parse_assignment(toy, "~alpha,~beta,~gamma"))["status"] == "witness"
        absent = parse_assignment(toy, "alpha,beta,gamma")
        assert current.answer(absent)["status"] == "search_incomplete"
        assert current.advance(max_evaluations=0) == "evaluation_limit"
        assert current.answer(absent)["status"] == "search_incomplete"
        assert current.advance(stop_when_found=False) == "exhausted"
        assert current.answer(absent)["status"] == "construction_exhausted"


def test_corrupted_cache_is_rejected_without_poisoning_search(toy, tmp_path):
    cache = tmp_path / "search.json"
    with searching(toy) as old:
        data = saved(old, cache)
    data["nodes"][0]["bits"] = "0"
    cache.write_text(json.dumps(data))
    with searching(toy) as current:
        with pytest.raises(ValueError, match="checksum"):
            current.restore(cache)
        query = parse_assignment(toy, "~alpha,~beta,~gamma")
        assert current.advance(queries=[query]) == "queries_answered"
        assert current.answer(query)["status"] == "witness"


def test_completed_cursor_is_not_trusted_even_with_valid_checksum(toy, tmp_path):
    from topology_by_example.construction_agenda import FairAgenda

    cache = tmp_path / "search.json"
    with searching(toy) as old:
        data = saved(old, cache)
    # Forge a structurally valid exhausted agenda for just the saved seeds.
    # The loader must still verify that those states are closed under operators.
    agenda = FairAgenda((op, toy.operators[op].arity) for op in data["operators"])
    for entry in data["nodes"]:
        agenda.append(active=entry is not None)
    while agenda.peek() is not None:
        agenda.complete()
    data["agenda"] = agenda.snapshot()
    data.pop("checksum")
    data["checksum"] = hashlib.sha256(json.dumps(data, sort_keys=True).encode()).hexdigest()
    cache.write_text(json.dumps(data))
    with searching(toy) as current:
        current.restore(cache)
        query = parse_assignment(toy, "~alpha,~beta,~gamma")
        assert current.answer(query)["status"] == "search_incomplete"
        assert current.advance(queries=[query]) == "queries_answered"
        assert current.answer(query)["status"] == "witness"


def test_stale_cache_requires_refresh_and_replays_changed_proof_status(toy, tmp_path):
    cache = tmp_path / "search.json"
    query = parse_assignment(toy, "~alpha,~beta,~gamma")
    with searching(toy) as old:
        assert old.advance(stop_when_found=False) == "exhausted"
        assert old.answer(query)["status"] == "witness"
        old.save(cache)
    # Reconstruct the content object so ordinary evaluator caches cannot hide the change.
    changed = load_content(FIXTURE)
    changed.spaces = toy.spaces
    changed.theorems = {tid: replace(rule, status="claimed" if tid == "sum-gamma" else "lean")
                        for tid, rule in toy.theorems.items()}
    with searching(changed) as current:
        with pytest.raises(ValueError, match="stale"):
            current.restore(cache)
        assert current.restore(cache, refresh=True) == {"refreshed": True, "skipped": []}
        assert saved(current, tmp_path / "refreshed.json")["evaluations"] == 0
        assert current.advance(stop_when_found=False) == "exhausted"
        assert current.answer(query)["status"] == "construction_exhausted"


def test_refresh_reports_recipes_with_removed_dependencies(toy, tmp_path):
    cache = tmp_path / "search.json"
    with searching(toy) as old:
        old.advance(stop_when_found=False)
        old.save(cache)
    changed = load_content(FIXTURE)
    changed.spaces = {sid: space for sid, space in toy.spaces.items() if sid != "s001"}
    changed.theorems = toy.theorems
    with searching(changed) as current:
        report = current.restore(cache, refresh=True)
        assert report["refreshed"]
        assert {item["recipe"] for item in report["skipped"]} >= {"s001"}
        assert all(item["reason"] for item in report["skipped"])
        assert current.advance(stop_when_found=False) == "exhausted"
        assert current.answer(parse_assignment(changed, "~beta"))["status"] == (
            "construction_exhausted")


def test_axiom_contexts_isolate_seeds_aliases_and_refutations(toy, tmp_path):
    add_axiom(toy)
    add_secondary(toy)
    toy.spaces["s001"].requires = ("choice",)
    toy.spaces["alias"] = replace(toy.spaces["s001"], id="alias", operator="sum",
                                  args=("s001", "s110"), requires=(), values={})
    add_implication(toy, axioms=("choice",), conclusion=("hidden", True))
    with searching(toy) as plain, searching(toy, assume=("choice",)) as positive, searching(
            toy, assume=("~choice",)) as negative:
        for search in (plain, positive, negative):
            assert search.advance(stop_when_found=False) == "exhausted"
        query = parse_assignment(toy, "~beta")
        assert positive.answer(query)["status"] == "witness"
        assert plain.answer(query)["status"] == "construction_exhausted"
        assert negative.answer(query)["status"] == "construction_exhausted"
        incompatible = parse_assignment(toy, "alpha,~hidden")
        assert positive.answer(incompatible)["status"] == "refuted"
        assert plain.answer(incompatible)["status"] != "refuted"
        assert negative.answer(incompatible)["status"] != "refuted"
        assert all("alias" not in node["recipe"] and "s001" not in node["recipe"]
                   for node in saved(plain, tmp_path / "plain.json")["nodes"])
        positive.save(tmp_path / "positive.json")
        with pytest.raises(ValueError, match="assumptions/operators"):
            plain.restore(tmp_path / "positive.json", refresh=True)


def test_independent_value_branches_keep_guards_and_individual_proof_status(toy):
    add_axiom(toy)
    add_secondary(toy)
    space = toy.spaces["s001"]
    space.values["hidden"] = replace(
        space.values["alpha"], property="hidden", value="independent", status=None,
        cases=(Case(("choice",), True, status="lean"),
               Case(("~choice",), False, status="proved")))
    positive_query = parse_assignment(toy, "hidden")
    negative_query = parse_assignment(toy, "~hidden")
    with searching(toy, operators=[]) as plain, searching(
            toy, assume=("choice",), operators=[]) as positive, searching(
            toy, assume=("~choice",), operators=[]) as negative:
        assert positive.answer(positive_query)["status"] == "witness"
        assert plain.answer(positive_query)["status"] == "construction_exhausted"
        assert plain.answer(negative_query)["status"] == "construction_exhausted"
        assert negative.answer(negative_query)["status"] == "construction_exhausted"
    assert len(space.values["hidden"].cases) == 2


def test_cache_cannot_cross_operator_contexts(toy, tmp_path):
    cache = tmp_path / "search.json"
    with searching(toy) as full:
        full.save(cache)
    with searching(toy, operators=[]) as restricted:
        with pytest.raises(ValueError, match="assumptions/operators"):
            restricted.restore(cache, refresh=True)


def test_explicit_operator_refresh_replays_recipes_without_old_cursor(toy, tmp_path):
    cache = tmp_path / 'search.json'
    with searching(toy) as original:
        original.advance(stop_when_found=False)
        original.save(cache)
        old_states = original.states
    with searching(toy, operators=[]) as changed:
        with pytest.raises(ValueError, match='require recipe refresh'):
            changed.restore(cache, allow_operator_change=True)
        changed.restore(cache, refresh=True, allow_operator_change=True)
        assert changed.states == old_states
        assert changed.evaluations == 0
        assert not changed.restored_cursor
        assert changed.advance(stop_when_found=False) == 'exhausted'
    add_axiom(toy)
    with searching(toy, assume=['choice'], operators=[]) as other_context:
        with pytest.raises(ValueError, match='assumptions/operators'):
            other_context.restore(cache, refresh=True, allow_operator_change=True)


@pytest.mark.parametrize("assume", [("missing",), ("choice", "~choice")])
def test_invalid_axiom_context_is_rejected(toy, assume):
    add_axiom(toy)
    with pytest.raises(ValueError):
        ConstructionSearch(toy, assume=assume)


def test_assumptions_generator_is_materialized(toy):
    add_axiom(toy)
    with searching(toy, assume=(x for x in ['choice'])) as search:
        assert search.assume == ('choice',)


def test_fingerprint_preserves_property_bit_order(toy, tmp_path):
    from topology_by_example.construct import fingerprint
    old = fingerprint(toy)
    toy.properties = dict(reversed(list(toy.properties.items())))
    assert fingerprint(toy) != old


def test_lean_view_does_not_reuse_runtime_caches(toy):
    from topology_by_example.construction_knowledge import lean_only_content
    toy._rows['bogus'] = object()
    toy._induced = ['bogus']
    toy._derived_case_cache = {'bogus': True}
    view = lean_only_content(toy)
    assert view._rows == {} and view._induced is None
    assert '_derived_case_cache' not in view.__dict__
    view.spaces['s001'].values.clear()
    assert toy.spaces['s001'].values


def test_cli_batch_output_and_resume(toy, tmp_path, monkeypatch):
    from topology_by_example import construct
    monkeypatch.setattr(construct, 'load_content', lambda _: toy)
    batch, output, cache = (tmp_path / p for p in ('queries.json', 'results.json', 'cache.json'))
    batch.write_text(json.dumps(['~alpha,~beta,~gamma', 'alpha,~alpha']))
    args = ['--queries', str(batch), '--output', str(output), '--cache', str(cache)]
    construct.main(args + ['--max-evaluations', '0'])
    initial = json.loads(output.read_text())
    assert [r['status'] for r in initial['results']] == ['search_incomplete', 'refuted']
    assert initial['results'][0]['conflicting_recipes']
    assert not initial['missing_fact_opportunities']
    construct.main(args)
    final = json.loads(output.read_text())
    assert [r['status'] for r in final['results']] == ['witness', 'refuted']
    assert final['cache'] == {'refreshed': False, 'skipped': []}
    assert cache.exists()


def test_cli_rejects_invalid_batch_and_query(toy, tmp_path, monkeypatch):
    from topology_by_example import construct
    monkeypatch.setattr(construct, 'load_content', lambda _: toy)
    batch = tmp_path / 'invalid.json'
    batch.write_text('{"not": "a query list"}')
    with pytest.raises(SystemExit) as exc:
        construct.main(['--queries', str(batch)])
    assert exc.value.code == 2
    with pytest.raises(SystemExit) as exc:
        construct.main(['--query', 'invented'])
    assert exc.value.code == 2


def test_cli_opportunities_only_count_compatible_partial_recipes(toy, tmp_path, monkeypatch):
    from topology_by_example import construct
    add_secondary(toy)
    monkeypatch.setattr(construct, 'load_content', lambda _: toy)
    output = tmp_path / 'result.json'
    construct.main(['--query', 'alpha,hidden', '--max-evaluations', '0', '--output', str(output)])
    report = json.loads(output.read_text())
    assert report['missing_fact_opportunities'] == [
        {'operator': 'named-space', 'missing_literal': 'hidden', 'query_indices': [0], 'recipe_count': 2}]


@pytest.mark.parametrize('refresh', [False, True])
def test_interrupted_restore_rolls_back(toy, tmp_path, monkeypatch, refresh):
    cache = tmp_path / 'cache.json'
    with searching(toy) as original:
        original.advance(stop_when_found=False)
        original.save(cache)
    before = cache.read_bytes()
    with searching(toy) as resumed:
        old = [n.text for n in resumed.nodes]
        add = resumed.add_seed
        calls = 0
        def interrupt(recipe):
            nonlocal calls
            calls += 1
            if calls == 2:
                raise KeyboardInterrupt
            return add(recipe)
        monkeypatch.setattr(resumed, 'add_seed', interrupt)
        with pytest.raises(KeyboardInterrupt):
            resumed.restore(cache, refresh=refresh)
        assert [n.text for n in resumed.nodes] == old
        assert resumed.states == {n.bits for n in resumed.active_nodes()}
    assert cache.read_bytes() == before


def test_cli_interrupt_during_restore_preserves_checkpoint(toy, tmp_path, monkeypatch):
    from topology_by_example import construct
    cache = tmp_path / 'cache.json'
    with searching(toy) as search:
        search.save(cache)
    before = cache.read_bytes()
    monkeypatch.setattr(construct, 'load_content', lambda _: toy)
    def interrupted(self, path, **kwargs):
        self.nodes.clear()
        raise KeyboardInterrupt
    monkeypatch.setattr(ConstructionSearch, 'restore', interrupted)
    with pytest.raises(SystemExit) as exc:
        construct.main(['--query', 'alpha', '--cache', str(cache)])
    assert exc.value.code == 130
    assert cache.read_bytes() == before


CALCULUS_PROPERTIES = (*PROPERTIES, "hidden")


def small_calculus(case):
    """Monotone signed rules with partial, overlapping and dominated seed states.

    Each operator has a fixed polarity for each output property, so its outputs
    are consistent. Different operators can produce opposite polarities. This
    leaves plenty of incomparable states, rather than testing only positive bits.
    """
    rng = Random(case)
    seeds = [frozenset(), frozenset({("alpha", True)}),
             frozenset({("alpha", True), ("hidden", False)})]
    for _ in range(4):
        values = [rng.choice((None, False, True)) for _ in CALCULUS_PROPERTIES]
        seeds.append(frozenset((p, v) for p, v in zip(CALCULUS_PROPERTIES, values)
                               if v is not None))
    operators = {}
    for index, arity in enumerate((1, 2, 1, 2)):
        inputs = [(arg, p) for arg in range(arity) for p in CALCULUS_PROPERTIES]
        rules = []
        for prop in CALCULUS_PROPERTIES:
            output_value = rng.choice((False, True))
            for _ in range(2):
                selected = rng.sample(inputs, rng.randrange(1, 4))
                premises = tuple((arg, p, rng.choice((False, True))) for arg, p in selected)
                rules.append((premises, (prop, output_value)))
        operators[f"op{index}"] = (arity, rules)
    return seeds, operators


def exhaustive_literal_closure(seeds, operators):
    """Independent reference: literal sets, no bit masks, pruning or search code."""
    closure = set(seeds)
    while True:
        added = set()
        for arity, rules in operators.values():
            for args in product(tuple(closure), repeat=arity):
                result = frozenset(conclusion for premises, conclusion in rules
                                   if all((p, v) in args[arg] for arg, p, v in premises))
                added.add(result)
        if added <= closure:
            return closure
        closure.update(added)


def calculus_content(toy, seeds, operators):
    """Translate the independent calculus to ordinary content records."""
    add_secondary(toy)
    source_space = toy.spaces["s001"]
    source_value = source_space.values["alpha"]
    source_operator = toy.operators["sum"]
    source_theorem = next(iter(toy.theorems.values()))
    toy.spaces = {}
    for index, state in enumerate(seeds):
        sid = f"seed{index}"
        values = {p: replace(source_value, space=sid, property=p, value=str(v).lower())
                  for p, v in sorted(state)}
        toy.spaces[sid] = replace(source_space, id=sid, values=values, conditions={})
    toy.operators = {name: replace(source_operator, id=name, arity=arity)
                     for name, (arity, _) in operators.items()}
    toy.theorems = {}
    for name, (_, rules) in operators.items():
        clauses = tuple(tuple((f"arg{arg + 1}", p, not v) for arg, p, v in premises)
                        + (("result", *conclusion),) for premises, conclusion in rules)
        toy.theorems[name] = replace(source_theorem, id=name, operator=name,
                                     rule=None, rule_property=None, clauses=clauses)
    return toy


def all_partial_queries():
    for values in product((None, False, True), repeat=len(CALCULUS_PROPERTIES)):
        query = tuple((p, v) for p, v in zip(CALCULUS_PROPERTIES, values) if v is not None)
        if query:
            yield query


def assert_matches_literal_oracle(search, closure):
    for query in all_partial_queries():
        expected = any(set(query) <= state for state in closure)
        answer = search.answer(query)
        assert answer["status"] == ("witness" if expected else "construction_exhausted"), query
        if expected:
            row = evaluate(search.content, parse_expr(answer["recipe"]), search.assume)
            assert all(row.get(p) is v and row.derivations[p].status == "lean" for p, v in query)


@pytest.mark.parametrize("case", [2, 7, 19, 43, 101])
def test_pruned_search_matches_unpruned_literal_oracle_for_every_partial_query(toy, case):
    seeds, operators = small_calculus(case)
    closure = exhaustive_literal_closure(seeds, operators)
    content = calculus_content(toy, seeds, operators)
    with searching(content) as search:
        assert search.advance(stop_when_found=False, max_states=1000) == "exhausted"
        assert_matches_literal_oracle(search, closure)


def test_repeated_single_step_checkpoint_resume_matches_literal_oracle(toy, tmp_path):
    seeds, operators = small_calculus(19)
    closure = exhaustive_literal_closure(seeds, operators)
    content = calculus_content(toy, seeds, operators)
    cache = tmp_path / "step.json"
    # Checkpoints through the initial dynamic expansion exercise jobs for states
    # which supersede earlier seeds, and jobs involving newly discovered states.
    for step in range(12):
        with searching(content) as search:
            if step:
                search.restore(cache)
            reason = search.advance(max_evaluations=1, stop_when_found=False)
            assert reason in {"evaluation_limit", "exhausted"}
            search.save(cache)
    with searching(content) as search:
        search.restore(cache)
        assert search.advance(stop_when_found=False, max_states=1000) == "exhausted"
        assert_matches_literal_oracle(search, closure)


def inventory_file(tmp_path, **changes):
    data = {"properties": ["alpha", "beta"], "rows": []}
    data.update(changes)
    path = tmp_path / "inventory.json"
    path.write_text(json.dumps(data))
    return path


@pytest.mark.parametrize("invalid", [
    [],
    {"properties": ["alpha"], "rows": "00"},
    {"properties": [], "rows": []},
    {"properties": ["alpha", "alpha"], "rows": []},
    {"properties": ["absent"], "rows": []},
    {"properties": ["alpha"], "rows": ["0"]},
    {"properties": ["alpha"], "rows": [{"pattern": "01"}]},
    {"properties": ["alpha"], "rows": [{"pattern": "?"}]},
    {"properties": ["alpha"], "rows": [{"pattern": "0", "verified_witnesses": "s001"}]},
    {"properties": ["alpha"], "rows": [], "source_refuted_rows": ["2"]},
    {"properties": ["alpha"], "rows": [], "witness_recipes": [None]},
    {"properties": ["alpha"], "rows": [], "incomplete_witnesses": []},
    {"properties": ["alpha"], "rows": [], "incomplete_witnesses": {"s001": "alpha"}},
])
def test_study_inventory_rejects_malformed_schema(toy, tmp_path, invalid):
    from topology_by_example.construction_queries import load_study_inventory

    path = tmp_path / "invalid.json"
    path.write_text(json.dumps(invalid))
    with pytest.raises(ValueError):
        load_study_inventory(toy, path)


def test_inventory_merges_duplicates_and_rechecks_claims_and_source_refutations(toy, tmp_path):
    from topology_by_example.construction_queries import load_study_inventory

    path = inventory_file(tmp_path, rows=[
        {"pattern": "10", "verified_witnesses": ["sum(s001, s001)", "s001"],
         "source_supported_witnesses": ["S999"]},
        {"pattern": "10", "verified_witnesses": ["s011"]},
        {"pattern": "11", "verified_witnesses": ["s011"]},
        {"pattern": "01", "source_supported_witnesses": ["s011"]},
    ], source_refuted_rows=["10", "11", "00", "00"],
        witness_recipes=[" sum( s001,s011 ) "])
    result = load_study_inventory(toy, path)
    assert result.properties == ("alpha", "beta")
    assert result.patterns == ("11",)
    assert result.queries == ("alpha,beta",)
    assert result.witnesses == {"10": "s001", "01": "s011", "00": "sum(s001, s011)"}
    assert set(result.recipes) == {"s001", "s011", "sum(s001, s001)", "sum(s001, s011)"}
    assert result.counts["candidate_patterns"] == 4
    assert result.counts["duplicate_patterns_merged"] == 4
    assert result.counts["verified_rows"] == 3
    assert result.counts["query_rows"] == 1
    assert {(item["pattern"], item["recipe"]) for item in result.stale_witnesses} == {
        ("10", "s011"), ("11", "s011")}
    assert [(item["recipe"], item["origins"]) for item in result.skipped_recipes] == [
        ("S999", ["source_supported_witnesses"])]


def test_inventory_ignores_lower_status_hidden_premises_and_original_runtime_caches(toy, tmp_path):
    from topology_by_example.construction_queries import load_study_inventory

    add_secondary(toy)
    space = toy.spaces["s001"]
    space.values["hidden"] = replace(space.values["alpha"], property="hidden", status="proved")
    add_implication(toy, conclusion=("beta", False))
    toy.theorems["alpha-implies-beta"].hypotheses = (("hidden", True),)
    space.values.pop("beta")
    # The ordinary evaluator accepts this lower-status premise; its cached row
    # must not enter the independently filtered inventory evaluation.
    assert evaluate(toy, "s001").get("beta") is False
    rows_before = dict(toy._rows)
    path = inventory_file(tmp_path, rows=[{"pattern": "10", "verified_witnesses": ["s001"]}])
    before = path.read_bytes()
    result = load_study_inventory(toy, path)
    assert result.patterns == ("10",)
    assert result.queries == ("alpha,~beta",)
    assert result.witnesses == {}
    assert result.recipes == ("s001",)  # a useful partial seed, not a witness
    assert result.stale_witnesses == ({"pattern": "10", "recipe": "s001",
                                      "missing": ["beta"], "conflicts": []},)
    assert toy._rows == rows_before
    assert space.values["hidden"].status == "proved"
    assert path.read_bytes() == before


def test_inventory_respects_conditional_context_and_canonical_source_looking_ids(toy, tmp_path):
    from topology_by_example.construction_queries import load_study_inventory

    add_axiom(toy)
    conditional = toy.spaces.pop("s001")
    toy.spaces["S123"] = replace(conditional, id="S123", requires=("choice",))
    path = inventory_file(tmp_path, rows=[{"pattern": "10", "verified_witnesses": ["S123"]}],
                          incomplete_witnesses={"S999": ["beta"], "s011": ["alpha"]})
    plain = load_study_inventory(toy, path)
    assumed = load_study_inventory(toy, path, assume=(a for a in ["choice"]))
    negative = load_study_inventory(toy, path, assume=("~choice",))
    assert plain.patterns == negative.patterns == ("10",)
    assert {item["recipe"] for item in plain.skipped_recipes} == {"S123", "S999"}
    assert assumed.patterns == () and assumed.witnesses == {"10": "S123"}
    assert set(assumed.recipes) == {"S123", "s011"}
    assert {item["recipe"] for item in assumed.skipped_recipes} == {"S999"}


def test_inventory_keeps_partial_seeds_and_reports_malformed_recipes(toy, tmp_path):
    from topology_by_example.construction_queries import load_study_inventory

    toy.spaces["s001"].values.pop("beta")
    path = inventory_file(tmp_path, rows=[{
        "pattern": "10", "source_supported_witnesses": ["s001", "sum(s001)", "sum(s001,"]}],
        incomplete_witnesses={"s011": []})
    result = load_study_inventory(toy, path)
    assert result.patterns == ("10",)
    assert set(result.recipes) == {"s001", "s011"}
    assert {item["recipe"] for item in result.skipped_recipes} == {"sum(s001)", "sum(s001,"}
    assert all(item["reason"] for item in result.skipped_recipes)


def test_recipe_file_normalizes_deduplicates_and_leaves_existence_to_search(tmp_path):
    from topology_by_example.construction_queries import load_recipe_file

    path = tmp_path / "recipes.txt"
    path.write_text("# Saved recipes\n\n s001 \n sum(s001,s011)\n"
                    "sum( s001, s011 )\n  # indented comment\nS123\n sum( S123,s011 )\n")
    assert load_recipe_file(path) == ("s001", "sum(s001, s011)", "S123", "sum(S123, s011)")


@pytest.mark.parametrize("bad", ["sum(s001,", "sum(s001,s011))", "s001!", "s001 s011"])
def test_recipe_file_syntax_errors_report_path_and_line(tmp_path, bad):
    from topology_by_example.construction_queries import load_recipe_file

    path = tmp_path / "recipes.txt"
    path.write_text(f"# header\ns001\n{bad}\n")
    with pytest.raises(ValueError, match=rf"{path}:3:"):
        load_recipe_file(path)


@pytest.mark.parametrize("bad", ["s001!", "sum(s001,", "sum(s001,s011))", "sum(s001)"])
def test_search_seed_validation_rejects_malformed_expressions_without_mutation(toy, bad):
    with searching(toy) as search:
        before = [(n.text, n.bits) for n in search.active_nodes()]
        with pytest.raises(ValueError):
            search.add_seed(bad)
        assert [(n.text, n.bits) for n in search.active_nodes()] == before
        assert search.advance(queries=[parse_assignment(toy, "~alpha,~beta,~gamma")]) == (
            "queries_answered")


def test_search_accepts_a_real_canonical_id_that_resembles_a_source_id(toy):
    source = toy.spaces.pop("s001")
    toy.spaces["S123"] = replace(source, id="S123")
    with searching(toy, operators=[]) as search:
        answer = search.answer(parse_assignment(toy, "alpha,~beta"))
        assert answer["status"] == "witness" and answer["recipe"] == "S123"
    with searching(toy, operators=[], recipes=["sum(S123, s011)"]) as search:
        answer = search.answer(parse_assignment(toy, "~alpha,~beta"))
        assert answer["status"] == "witness" and answer["recipe"] == "sum(S123, s011)"


def test_inventory_validates_source_looking_ids_inside_nested_recipes(toy, tmp_path):
    from topology_by_example.construction_queries import load_study_inventory

    source = toy.spaces.pop("s001")
    toy.spaces["S123"] = replace(source, id="S123")
    valid = "sum(sum(S123, s011), s110)"
    invalid = "sum(S999, s011)"
    path = inventory_file(tmp_path, rows=[{"pattern": "00", "verified_witnesses": [valid]}],
                          witness_recipes=[invalid])
    result = load_study_inventory(toy, path)
    assert result.patterns == () and result.witnesses == {"00": valid}
    assert result.recipes == (valid,)
    assert result.skipped_recipes[0]["recipe"] == invalid
    assert result.skipped_recipes[0]["reason"] == "unknown space: S999"


def test_cli_combines_inventory_queries_and_seed_file_with_budgeted_resume(toy, tmp_path, monkeypatch):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    inventory = inventory_file(tmp_path, rows=[{"pattern": "000"}, {"pattern": "111"}],
                               properties=list(PROPERTIES))
    batch = tmp_path / "queries.json"
    batch.write_text(json.dumps(["alpha,~alpha"]))
    recipes = tmp_path / "recipes.txt"
    recipes.write_text("sum(sum(s001, s011), s110)\n")
    cache, output = tmp_path / "search.json", tmp_path / "report.json"
    args = ["--query", "~beta", "--queries", str(batch), "--study-inventory", str(inventory),
            "--recipes-file", str(recipes), "--cache", str(cache), "--output", str(output)]
    construct.main([*args, "--max-evaluations", "0"])
    initial = json.loads(output.read_text())
    assert initial["stopped"] == "evaluation_limit"
    assert [item["status"] for item in initial["results"]] == [
        "witness", "refuted", "witness", "search_incomplete"]
    assert initial["inventory"]["counts"]["query_rows"] == 2
    construct.main(args)
    final = json.loads(output.read_text())
    assert final["stopped"] == "exhausted"
    assert [item["status"] for item in final["results"]] == [
        "witness", "refuted", "witness", "construction_exhausted"]
    assert final["cache"] == {"refreshed": False, "skipped": []}
    assert final["generated_state_expansions"] > 0


def test_cli_fully_covered_inventory_is_a_successful_empty_batch(toy, tmp_path, monkeypatch):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    inventory = inventory_file(tmp_path, rows=[{"pattern": "10", "verified_witnesses": ["s001"]}])
    output = tmp_path / "report.json"
    construct.main(["--study-inventory", str(inventory), "--output", str(output)])
    report = json.loads(output.read_text())
    assert report["results"] == []
    assert report["stopped"] == "queries_answered" and report["evaluations"] == 0
    assert report["inventory"]["counts"]["verified_rows"] == 1


def test_cli_progress_is_json_on_stderr_without_polluting_report(toy, monkeypatch, capsys):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    construct.main(["--query", "~alpha,~beta,~gamma", "--progress"])
    output = capsys.readouterr()
    report = json.loads(output.out)
    assert report["results"][0]["status"] == "witness"
    progress = [json.loads(line) for line in output.err.splitlines()]
    assert [event["phase"] for event in progress] == ["loading", "searching", "reporting"]
    assert progress[-1]["evaluations"] == report["evaluations"]
    assert progress[-1]["states"] == report["states"]


def test_longer_search_reports_real_progress_without_waiting_in_test(toy, monkeypatch):
    from itertools import count
    from topology_by_example import construct

    ticks = count()
    monkeypatch.setattr(construct.time, "monotonic", lambda: next(ticks))
    reports = []
    with searching(toy) as search:
        assert search.advance(stop_when_found=False, seconds=10000, progress=reports.append) == "exhausted"
        assert reports
        evaluations = [report["evaluations"] for report in reports]
        assert evaluations == sorted(evaluations)
        assert evaluations[-1] > 0
        assert all(report["elapsed"] > 0 and report["agenda"] for report in reports)


def test_cli_cache_lock_fails_promptly_and_preserves_existing_files(toy, tmp_path, monkeypatch, capsys):
    import fcntl
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    cache, output = tmp_path / "search.json", tmp_path / "report.json"
    with searching(toy) as search:
        search.save(cache)
    output.write_text("existing report")
    before = cache.read_bytes()
    lock_path = cache.with_suffix(".json.lock")
    with lock_path.open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        with pytest.raises(SystemExit) as exc:
            construct.main(["--query", "alpha", "--cache", str(cache), "--output", str(output)])
        assert exc.value.code == 2
        assert "in use" in capsys.readouterr().err
    assert cache.read_bytes() == before and output.read_text() == "existing report"
    # Closing the competing lock makes the same invocation usable immediately.
    construct.main(["--query", "alpha", "--cache", str(cache), "--output", str(output)])
    assert json.loads(output.read_text())["results"][0]["status"] == "witness"


def test_cli_refuses_to_overwrite_cache_with_report(toy, tmp_path, monkeypatch):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    cache = tmp_path / "cache.json"
    with searching(toy) as search:
        search.save(cache)
    before = cache.read_bytes()
    with pytest.raises(SystemExit) as exc:
        construct.main(["--query", "alpha", "--cache", str(cache), "--output", str(cache)])
    assert exc.value.code == 2
    assert cache.read_bytes() == before


@pytest.mark.parametrize("flag,value", [("--seconds", "nan"), ("--seconds", "inf"),
                                         ("--seconds", "-1"), ("--max-states", "0"),
                                         ("--max-evaluations", "-1"), ("--near", "-1")])
def test_cli_rejects_invalid_budgets(toy, monkeypatch, flag, value):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    with pytest.raises(SystemExit) as exc:
        construct.main(["--query", "~alpha,~beta,~gamma", flag, value])
    assert exc.value.code == 2


def test_failed_atomic_cache_replacement_preserves_previous_checkpoint(toy, tmp_path, monkeypatch):
    cache = tmp_path / "cache.json"
    with searching(toy) as search:
        search.save(cache)
        before = cache.read_bytes()
        search.advance(stop_when_found=False)
        def fail_replace(self, destination):
            raise OSError("simulated replace failure")
        monkeypatch.setattr(Path, "replace", fail_replace)
        with pytest.raises(OSError, match="simulated"):
            search.save(cache)
        assert cache.read_bytes() == before
        assert list(tmp_path.iterdir()) == [cache]


def test_inventory_keeps_same_visible_pattern_recipes_with_different_hidden_facts(toy, tmp_path):
    from topology_by_example.construction_queries import load_study_inventory

    seeds = [frozenset({("alpha", True), ("hidden", value)}) for value in (False, True)]
    rules = [(((0, prop, value),), (prop, value))
             for prop in ("alpha", "hidden") for value in (False, True)]
    content = calculus_content(toy, seeds, {"keep": (1, rules)})
    path = inventory_file(tmp_path, properties=["alpha"], rows=[{
        "pattern": "1", "verified_witnesses": ["keep(seed0)", "keep(seed1)"]}])
    result = load_study_inventory(content, path)
    assert result.patterns == () and result.witnesses == {"1": "keep(seed0)"}
    assert set(result.recipes) == {"keep(seed0)", "keep(seed1)"}
    assert {evaluate(content, parse_expr(recipe)).get("hidden") for recipe in result.recipes} == {
        False, True}


@pytest.mark.parametrize("location", ["insert", "complete"])
@pytest.mark.parametrize("retires", [False, True])
def test_sigint_finishes_state_transaction_and_live_and_saved_search_remain_usable(
        toy, tmp_path, monkeypatch, location, retires):
    import signal

    seeds = [frozenset({("alpha", True)})]
    rules = [(((0, "alpha", True),), ("beta", True))]
    if retires:
        rules.append((((0, "alpha", True),), ("alpha", True)))
    operators = {"lift": (1, rules)}
    closure = exhaustive_literal_closure(seeds, operators)
    content = calculus_content(toy, seeds, operators)
    cache = tmp_path / "interrupted.json"
    with searching(content) as search:
        target = search.antichain if location == "insert" else search.agenda
        method = target.insert if location == "insert" else target.complete
        signalled = False
        def interrupted(*args, **kwargs):
            nonlocal signalled
            result = method(*args, **kwargs)
            if not signalled:
                signalled = True
                signal.raise_signal(signal.SIGINT)
            return result
        with monkeypatch.context() as patch:
            patch.setattr(target, location, interrupted)
            with pytest.raises(KeyboardInterrupt):
                search.advance(stop_when_found=False)
        assert signalled
        stats = search.statistics()
        assert stats["evaluations"] == stats["agenda"]["completed_jobs"] == 1
        assert stats["states"] == (1 if retires else 2)
        assert stats["retired"] == (1 if retires else 0)
        search.save(cache)
        assert search.advance(stop_when_found=False) == "exhausted"
        assert_matches_literal_oracle(search, closure)
    with searching(content) as resumed:
        resumed.restore(cache)
        assert resumed.advance(stop_when_found=False) == "exhausted"
        assert_matches_literal_oracle(resumed, closure)


@pytest.mark.parametrize("bad", [None, [], "cache", 7])
def test_malformed_cache_top_level_is_rejected_without_mutation(toy, tmp_path, bad):
    path = tmp_path / "bad.json"
    path.write_text(json.dumps(bad))
    with searching(toy) as search:
        before = search.statistics()
        with pytest.raises(ValueError):
            search.restore(path)
        assert search.statistics() == before
        assert search.advance(queries=[parse_assignment(toy, "~alpha,~beta,~gamma")]) == (
            "queries_answered")


@pytest.mark.parametrize("corruption", ["nodes-dict", "node-list", "missing-recipe", "bad-bits",
                                         "bool-depth", "list-assume", "operator-scalar"])
def test_malformed_cached_records_with_valid_checksums_are_rejected_safely(toy, tmp_path, corruption):
    path = tmp_path / "bad.json"
    with searching(toy) as original:
        data = saved(original, path)
    if corruption == "nodes-dict":
        data["nodes"] = {"0": data["nodes"][0]}
    elif corruption == "node-list":
        data["nodes"][0] = []
    elif corruption == "missing-recipe":
        data["nodes"][0].pop("recipe")
    elif corruption == "bad-bits":
        data["nodes"][0]["bits"] = []
    elif corruption == "bool-depth":
        data["nodes"][0]["depth"] = True
    elif corruption == "list-assume":
        data["assume"] = [[]]
    else:
        data["operators"] = 3
    data.pop("checksum")
    data["checksum"] = hashlib.sha256(json.dumps(data, sort_keys=True).encode()).hexdigest()
    path.write_text(json.dumps(data))
    with searching(toy) as search:
        before = search.statistics()
        with pytest.raises(ValueError):
            search.restore(path)
        assert search.statistics() == before
        assert search.advance(stop_when_found=False) == "exhausted"


def test_cli_passes_exact_signed_assignments_for_only_witnesses_to_lean_export(
        toy, tmp_path, monkeypatch):
    from topology_by_example import construct

    add_axiom(toy)
    add_secondary(toy)
    calls = []
    source = "-- synthetic exporter output\n"
    manifest = {"status": "generated-unchecked", "witnesses": [{"query_index": 0}, {"query_index": 2}]}
    def render(content, witnesses, *, assume=()):
        calls.append((content, witnesses, tuple(assume)))
        return source, manifest
    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    monkeypatch.setattr(construct, "render_witnesses", render)
    output, lean, mapping = (tmp_path / name for name in ("report.json", "proof.lean", "manifest.json"))
    construct.main(["--query", "~gamma", "--query", "alpha,~alpha", "--query", "alpha,~beta",
                    "--query", "hidden", "--operators", "", "--assume", "choice",
                    "--output", str(output), "--lean-output", str(lean), "--lean-manifest", str(mapping)])
    assert len(calls) == 1
    content, witnesses, assumptions = calls[0]
    assert content is toy and assumptions == ("choice",)
    assert witnesses == [
        {"query_index": 0, "recipe": "s110", "assignment": (("gamma", False),)},
        {"query_index": 2, "recipe": "s001", "assignment": (("alpha", True), ("beta", False))},
    ]
    assert lean.read_text() == source and json.loads(mapping.read_text()) == manifest
    report = json.loads(output.read_text())
    assert [item["status"] for item in report["results"]] == [
        "witness", "refuted", "witness", "construction_exhausted"]
    assert report["lean_proof"] == {
        "status": "generated-unchecked", "source": str(lean),
        "source_sha256": hashlib.sha256(source.encode()).hexdigest(), "manifest": manifest}


@pytest.mark.parametrize("left,right", [
    ("--lean-output", "--output"), ("--lean-output", "--cache"),
    ("--lean-output", "--lean-manifest"), ("--lean-output", "--queries"),
    ("--lean-output", "--study-inventory"), ("--lean-output", "--recipes-file"),
    ("--lean-manifest", "--cache"), ("--lean-manifest", "--output"),
])
def test_cli_rejects_colliding_proof_report_cache_and_input_paths(
        toy, tmp_path, monkeypatch, left, right):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    common = tmp_path / "preserve.txt"
    common.write_text("must remain unchanged")
    args = ["--query", "alpha", left, str(common), right, str(common)]
    if left != "--lean-output" and right != "--lean-output":
        args += ["--lean-output", str(tmp_path / "distinct.lean")]
    with pytest.raises(SystemExit) as exc:
        construct.main(args)
    assert exc.value.code == 2
    assert common.read_text() == "must remain unchanged"


def test_cli_rejects_proof_output_colliding_with_cache_lock(toy, tmp_path, monkeypatch):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    cache = tmp_path / "cache.json"
    proof = tmp_path / "cache.json.lock"
    proof.write_text("existing proof")
    with pytest.raises(SystemExit) as exc:
        construct.main(["--query", "alpha", "--cache", str(cache), "--lean-output", str(proof)])
    assert exc.value.code == 2
    assert proof.read_text() == "existing proof" and not cache.exists()


def test_cli_lean_manifest_requires_proof_output(toy, tmp_path, monkeypatch):
    from topology_by_example import construct

    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    manifest = tmp_path / "manifest.json"
    with pytest.raises(SystemExit) as exc:
        construct.main(["--query", "alpha", "--lean-manifest", str(manifest)])
    assert exc.value.code == 2 and not manifest.exists()


def test_legacy_cache_requires_refresh_and_restarts_closure_verification(toy, tmp_path):
    path = tmp_path / "legacy.json"
    with searching(toy) as previous:
        assert previous.advance(stop_when_found=False) == "exhausted"
        current = saved(previous, path)
    # Version 1 stored an append-only node table and a pivot/offset cursor.
    legacy = {key: current[key] for key in ("assume", "operators", "nodes", "evaluations")}
    legacy.update(version=1, fingerprint="previous-search-implementation",
                  pivot=len(legacy["nodes"]), offset=0)
    legacy["checksum"] = hashlib.sha256(json.dumps(legacy, sort_keys=True).encode()).hexdigest()
    path.write_text(json.dumps(legacy))
    with searching(toy) as search:
        with pytest.raises(ValueError, match="refresh"):
            search.restore(path)
        assert search.restore(path, refresh=True) == {"refreshed": True, "skipped": []}
        assert search.answer(parse_assignment(toy, "~alpha,~beta,~gamma"))["status"] == "witness"
        impossible_in_calculus = parse_assignment(toy, "alpha,beta,gamma")
        assert search.answer(impossible_in_calculus)["status"] == "search_incomplete"
        assert search.advance(max_evaluations=0) == "evaluation_limit"
        assert search.advance(stop_when_found=False) == "exhausted"
        assert search.answer(impossible_in_calculus)["status"] == "construction_exhausted"


@pytest.mark.parametrize("resume", [False, True])
def test_cli_inventory_seed_and_restore_reuse_each_normalized_recipe_evaluation(
        toy, tmp_path, monkeypatch, resume):
    from collections import Counter
    from topology_by_example import construct
    from topology_by_example import content as content_module

    recipe = "sum(sum(s001, s011), s110)"
    inner = "sum(s001, s011)"
    inventory = inventory_file(tmp_path, properties=list(PROPERTIES), rows=[{
        "pattern": "000", "verified_witnesses": [recipe, "sum( sum(s001,s011),s110 )"]}],
        witness_recipes=[recipe])
    cache, output = tmp_path / "cache.json", tmp_path / "report.json"
    if resume:
        with searching(toy, recipes=[recipe]) as previous:
            previous.save(cache)
    recomputations = Counter()
    views = []
    combine = content_module._combine
    def counted_combine(subject, own, args, operator, content, *rest, **kwargs):
        if subject in (recipe, inner):
            recomputations[subject] += 1
            views.append(content)
        return combine(subject, own, args, operator, content, *rest, **kwargs)
    monkeypatch.setattr(content_module, "_combine", counted_combine)
    monkeypatch.setattr(construct, "load_content", lambda _: toy)
    construct.main(["--query", "~alpha,~beta,~gamma", "--study-inventory", str(inventory),
                    "--cache", str(cache), "--output", str(output), "--max-evaluations", "0"])
    report = json.loads(output.read_text())
    assert report["results"][0]["status"] == "witness"
    assert report["inventory"]["counts"]["verified_rows"] == 1
    # Count actual deduction work, not calls that merely return a cached row.
    # Inventory replay, seed admission, checkpoint replay and witness tracing
    # must share one isolated evaluator cache throughout this CLI invocation.
    assert recomputations == {inner: 1, recipe: 1}
    assert views and all(view is views[0] and view is not toy for view in views)
    assert toy._rows == {}
