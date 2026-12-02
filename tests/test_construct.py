"""Resumable construction search against small, synthetic transfer calculi."""

from contextlib import contextmanager
from dataclasses import replace
from itertools import product
import json
import hashlib
from pathlib import Path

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
        assert (resumed_data["pivot"], resumed_data["offset"]) == (
            fresh_data["pivot"], fresh_data["offset"])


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
    cache = tmp_path / "search.json"
    with searching(toy) as old:
        data = saved(old, cache)
    data["pivot"] = len(data["nodes"])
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
        assert resumed.states == {n.bits for n in resumed.nodes}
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
