"""Check persistent growth against small exhaustively enumerable theories."""

from itertools import combinations, product
from random import Random

import pytest

from topology_by_example.cube_growth import Growth, Sums, Witnesses, _blocking_face
from topology_by_example.finite_sums import EULER, HFPP
from topology_by_example.full_cubes import Frontier, Pool
from topology_by_example.profile_dag import TheoryCNF


def frontier(props, clauses=(), guards=()):
    t = TheoryCNF(tuple(props), {p: i for i, p in enumerate(props, 1)}, tuple(clauses), {})
    return Frontier(t, [((), t.zfc_clauses), *guards])


def assignments(props):
    return [dict(zip(props, bits)) for bits in product([False, True], repeat=len(props))]


def test_sparse_faces_in_large_gap_catalogue_keep_priority():
    a, b, c = 1, 1 << 127, 1 << 309
    cuts = dict.fromkeys(range(4, 127))
    assert _blocking_face(a | b | c, cuts) is None
    cuts[a | b] = None
    assert _blocking_face(a | b | c, cuts) == a | b
    cuts[b | c] = None
    assert _blocking_face(a | b | c, cuts) == a | b
    assert _blocking_face(b | c, cuts) == b | c
    assert _blocking_face((c << 1) - 1, cuts) == 4


def test_all_faces_required_and_no_sample_as_proof():
    class Checked(Growth):
        def _rows(self, mask):
            assert all(mask ^ self.bit[p] in self.valid for p in self.names(mask))
            return super()._rows(mask)

    with frontier("abcd") as f:
        w = Witnesses("abcd", enumerate(assignments("abcd")[:-1]))
        g = Checked(w, f)
        g.advance(100)
        r = g.report()
        assert (r["lower"], r["working_upper"], r["rigorous_upper"]) == (3, 4, 4)
        assert r["gaps"][0]["missing"] == [dict.fromkeys("abcd", True)]
        g = Checked(Witnesses("abcd", enumerate(assignments("abcd"))), f, samples=0, limit=2)
        assert g.require(15) == 15
        assert g.gaps[15] == {"missing": [], "sampled": 10, "exhaustive": False}


def test_demand_stops_at_first_missing_projection():
    with frontier("abcd") as f:
        w = Witnesses("abcd", [("all no", dict.fromkeys("abcd", False))],
                      seeds={"abc": "abc", "bd": "bd"})
        g = Growth(w, f)
        assert g.require(15) == g.mask("cd")
        assert 15 in g.waiting and set(g.gaps) == {12}
        assert not g.learned


def test_extend_validated_cubes_shares_faces_and_keeps_global_queue(tmp_path):
    with frontier("abcd") as f:
        w = Witnesses("abcd", enumerate(assignments("abc")[:-1]),
                      seeds={"ab": "ab", "bc": "bc"})
        g = Growth(w, f)
        with pytest.raises(ValueError, match="validated"):
            g.extend([g.mask("ac")])
        g.pairs()
        parents = [g.mask(s) for s in ("ab", "bc", "ab")]
        r = g.extend(parents)
        assert (r["parents"], r["children"], r["pending"]) == (2, 3, 3)
        assert r["pending_by_addition"] == {"a": 1, "c": 1, "d": 2}
        assert {tuple(gap["axes"]): gap["children"] for gap in r["gaps"]} == {
            ("a", "b", "c"): 1, ("d",): 2}
        assert all(g.mask(pair) in g.valid for pair in ("ab", "ac", "bc"))
        assert g.stack == [[0, g.universe]] and g.report()["rigorous_upper"] == 4
        path = tmp_path / "extend"
        g.save(path)
        h = Growth(w, f)
        assert h.resume(path) and h.extend(parents) == r


def test_witnessed_extension_checks_switches_independently_of_single_changes():
    # The obstruction needs the pattern +a +b +c -d, a negative fixed
    # point switch and a positive Euler switch. Neither bit is forced
    # if the switches are tied to the constant part of the row.
    parent = (*"abcd", HFPP, EULER)
    props = (*parent, "p")
    with frontier((*props, "hidden"), [(-1, -2, -3, 4, 5, -6, 8), (7, -8)]) as f:
        g = Growth(Witnesses(props, [], seeds={"full": parent}), f)
        report = g.extend([g.mask(parent)])
        assert report["excluded"] == 1 and not report["pending"]
        assert g.learned[g.mask(props)]["forbidden"] == {
            "a": True, "b": True, "c": True, "d": False, HFPP: False, EULER: True, "p": False}
        assert not g.gaps


def test_extension_face_layers_find_independent_gaps_and_share_projections(tmp_path):
    # Neither parent can add p. Checking only the first missing deletion
    # would hide the gaps on acp or adp behind the shared one on abp.
    with frontier("abcdp") as f:
        rows = [r for r in assignments("abcdp") if not (
            r["p"] and r["a"] and (r["b"] or r["c"] or r["d"]))]
        w = Witnesses("abcdp", enumerate(rows), seeds={"one": "abc", "two": "abd"})
        g = Growth(w, f)
        parents = [g.mask(s) for s in ("abc", "abd")]
        with pytest.raises(ValueError, match="positive"):
            g.extend(parents, through=0)
        with pytest.raises(ValueError, match="axes"):
            g.extend(parents, through=3, additions=["other"])
        report = g.extend(parents, through=4, additions=["p"])
        assert list(report["faces"]) == ["p"]
        layers = report["faces"]["p"]
        assert [(r["size"], r["faces"], r["validated"], r["waiting"]) for r in layers] == [
            (1, 1, 1, 0), (2, 4, 4, 0), (3, 5, 2, 0), (4, 2, 0, 2)]
        assert [("".join(r["axes"]), r["children"]) for r in layers[2]["gaps"]] == [
            ("abp", 2), ("acp", 1), ("adp", 1)]
        assert not g.learned and g.stack == [[0, g.universe]]
        path = tmp_path / "faces"
        g.save(path)
        resumed = Growth(w, f)
        assert resumed.resume(path)
        assert resumed.extend(parents, through=4, additions=iter(["p", "p"])) == report


def test_extension_screen_learns_only_obstructions_and_accepts_mixed_rows():
    # abc forces a hidden variable and d forbids it in one certified regime.
    with frontier("abcdefg", guards=[(("ch",), [(-1, -2, -3, 7), (-4, -7)])]) as f:
        w = Witnesses("abcdef", enumerate(assignments("abce")), seeds={"one": "abc"})
        deferred = [{"row": {"f": True}, "reason": "unresolved"}]
        g = Growth(w, f, deferred=deferred)
        g.pairs()
        r = g.extend([g.mask("abc")])
        assert r["excluded"] == 1 and r["pending"] == 0
        assert r["deferred"] == [list("abcf")] and r["validated"] == [list("abce")]
        assert g.learned == {g.mask("abcd"): {
            "assumptions": ["ch"], "forbidden": dict.fromkeys("abcd", True)}}
        assert g.report()["lower"] == 4
        assert len(g.valid[g.mask("abce")]["rows"]) == 16


def test_witnessed_layer_keeps_every_old_change_and_uses_other_recipes(tmp_path):
    props = (*"abcd", EULER, HFPP)
    # The marker and the a and b suppliers all allow c to stay neutral.
    # The a supplier has unknown d, so only b can grow towards d here.
    sums = Sums(Pool("abcd", ["00001", "100?0", "01000"], marked=True),
                ("marker", "a", "b"), dict.fromkeys("abcd", False), euler=True)
    with frontier(props) as f:
        rows = [r for r in assignments(props) if r["c"] and not r["d"]]
        w = Witnesses(props, enumerate(rows), sums=[sums])
        g = Growth(w, f)
        g.pairs()
        with pytest.raises(ValueError, match="nonempty"):
            g.euler_layer(sums, 2)
        with pytest.raises(ValueError, match="two-sided"):
            g.euler_layer(Sums(sums.pool, sums.labels, sums.laws), 3)
        report = g.euler_layer(sums, 3)
        assert report["parents"] == 2 and report["children"] == 4
        assert report["pending_by_addition"] == {"d": 1}
        assert report["gaps"][0]["axes"] == ["d"]
        assert {tuple(axes[:2]) for axes in report["validated"]} == {
            ("a", "b"), ("a", "c"), ("b", "c")}
        assert len(g.valid[g.mask(("a", "c", EULER, HFPP))]["rows"]) == 16
        assert g.stack == [[0, g.universe]] and g.report()["rigorous_upper"] == 6
        assert not g.learned
        path = tmp_path / "layer"
        g.save(path)
        h = Growth(w, f)
        assert h.resume(path) and h.euler_layer(sums, 3) == report


def test_layer_joins_use_joint_suppliers_and_wait_for_both_siblings():
    props = (*"abc", EULER, HFPP)
    laws = dict.fromkeys("abc", False)

    def run(suppliers, rows, f):
        pool = Pool("abc", ["0001", *suppliers], marked=True)
        sums = Sums(pool, tuple(range(1 + len(suppliers))), laws, euler=True)
        g = Growth(Witnesses(props, enumerate(rows), sums=[sums]), f)
        result = g.euler_layer(sums, 3, pairs=True)
        assert result["parents"] == 1 and result["children"] == 2
        return g, result["joins"]

    with frontier(props) as f:
        # Both siblings have old suppliers but no supplier for a can
        # preserve b and c simultaneously.
        g, pairs = run(["10?0", "1?00"], assignments(props), f)
        assert pairs["considered"] == 0 and g.universe not in g.valid
        g, pairs = run(["1000"], assignments(props)[:-1], f)
        assert pairs["pending"] == [{"axes": list(props), "additions": [["b", "c"]]}]
        assert g.universe in g.gaps and not g.learned
        g, pairs = run(["1000"], assignments("ab"), f)
        assert len(pairs["pending"]) == 1
        assert g.universe not in g.waiting and g.universe not in g.gaps
        g, pairs = run(["1000"], assignments(props), f)
        assert pairs["validated"] == [list(props)]
        assert len(g.valid[g.universe]["rows"]) == 32

    # A conflict provable only by combining two clauses can prune both
    # additions together even when neither child has a construction.
    with frontier((*props, "hidden"), [(1, -2, -4, 6), (-3, 5, -6)]) as f:
        g, pairs = run(["1000"], [], f)
        assert pairs["excluded"] == 1 and not pairs["pending"]
        assert g.learned[g.universe]["forbidden"] == {
            "a": False, "b": True, "c": True, EULER: True, HFPP: False}


def test_mixing_recipes_and_sums():
    sums = Sums(Pool("ab", ["00", "11"]), ("neutral", "both"), dict.fromkeys("ab", False))
    w = Witnesses("ab", [("left", {"a": True, "b": False}), ("right", {"a": False, "b": True})],
                  sums=[sums])
    assert not w.compressed("ab")
    assert w.catalogue_bound()["upper_dimension"] == 2
    with frontier("ab") as f:
        g = Growth(w, f)
        g.greedy(1)
        assert g.best.bit_count() == 1
        g.advance(10)
        assert g.report()["lower"] == 2
        rows = g.valid[3]["rows"]
        assert rows["1"] == "left" and rows["2"] == "right"
        assert set(rows["3"]["summands"]) == {"both"}
    no = Sums(Pool("a", ["11", "00"], marked=True), ("wrong", "plain"), {"a": False})
    assert not no.row({"a": True, HFPP: True})
    yes = Sums(Pool("a", ["01", "10"], marked=True), ("marker", "changed"), {"a": False})
    assert yes.row({"a": True, HFPP: False})["double"]


def test_catalogue_bound_counts_markers_seeds_and_direct_only_coordinates():
    s = Sums(Pool("ab", ["001", "100", "010"], marked=True),
             ("marker", "a", "b"), {"a": True, "b": False})
    w = Witnesses(("a", "b", HFPP), [], sums=[s])
    assert w.catalogue_bound()["upper_dimension"] == 3
    assert Witnesses("abcd", [], {"seed": "abcde"}, [s]).catalogue_bound()["upper_dimension"] == 4
    direct = Witnesses("abcd", enumerate(assignments("abcd")), sums=[s])
    assert direct.catalogue_bound()["upper_dimension"] == 4
    # Pool and direct witness can each supply just one of the two changes.
    partial = Sums(Pool("ab", ["01"]), ("b",), {"a": True, "b": False})
    mixed = Witnesses("ab", [("a", {"a": False, "b": False})], sums=[partial])
    assert mixed.catalogue_bound()["relaxed_dimension"] == 2
    with pytest.raises(ValueError, match="conventions"):
        partial.laws["b"] = True
        Witnesses("ab", [], sums=[s, partial]).catalogue_bound()


def test_one_sided_euler_rows_and_direct_face_bound():
    props = ("a", "b", HFPP, EULER)
    partial = Sums(Pool("ab", ["001", "100", "010"], marked=True),
                   ("m", "x", "y"), {"a": True, "b": False}, euler=True,
                   must_change=frozenset("b"))
    assert partial.row({"a": False, "b": True, EULER: True}) == {
        "summands": ["m", "x", "y"], "marked": True, "double": False, "euler_zero": True}
    assert partial.row({"b": False, EULER: True}) is None
    assert partial.cube(("a", "b", EULER)) is None
    # Even if corrections are allowed to change b, an actual supplier
    # is required. The correction might leave it unchanged.
    missing = Sums(Pool("ab", ["001", "100"], marked=True),
                   ("m", "x"), partial.laws, True, partial.must_change)
    assert missing.row({"b": True, EULER: True}) is None
    assert Witnesses(props, [], sums=[partial]).catalogue_bound()["upper_dimension"] == 3
    # Exactly half of the Euler-zero face needs direct witnesses.
    rows = [{"b": False, **r} for r in assignments(("a", HFPP, EULER))]
    w = Witnesses(props, enumerate(rows), sums=[partial])
    assert w.catalogue_bound()["upper_dimension"] == 4
    assert not w.compressed(props)
    with frontier(props) as sat:
        g = Growth(w, sat)
        assert g.require(g.mask(props)) is None
    with pytest.raises(ValueError, match="one-sided"):
        Sums(partial.pool, partial.labels, partial.laws, must_change=frozenset("b"))


def test_euler_and_marker_switches_require_correction_suppliers():
    props = ("a", "b", HFPP, EULER)
    corrected = Sums(Pool("a", ["01", "10"], marked=True), ("m", "x"), {"a": True}, euler=True)
    ordinary = Sums(Pool("ab", ["001", "100", "010"], marked=True),
                    ("m", "x", "y"), {"a": True, "b": False})
    w = Witnesses(props, [], sums=[ordinary, corrected])
    assert w.compressed(("a", HFPP, EULER)) == {
        "sum": {"marker": "m", "changes": {"a": "x"}, "euler": True}}
    for f, e in product([False, True], repeat=2):
        recipe = w.row({"a": False, HFPP: f, EULER: e})
        assert recipe == {"marked": True, "summands": ["m", "x"],
                          "euler_zero": e, "double": not f}
    assert not w.row({"b": False, EULER: True})
    assert w.catalogue_bound()["upper_dimension"] == 3
    with frontier(props) as sat:
        face = w.catalogue_bound(extensions=sat)["euler_zero_face"]
        assert face["relaxed_maxima"] == [("a",)] and face["verified_with_switches"] == 1
        # The only neutral supplier lacks permission to serve as a marker.
        invalid = Sums(Pool("a", ["00", "11"], marked=True), ("x", "m"), {"a": True}, euler=True)
        bad = Witnesses(props, [], sums=[invalid])
        face = bad.catalogue_bound(extensions=sat)["euler_zero_face"]
        assert face["relaxed_maxima"] == [("a",)] and face["verified_with_switches"] == 0
        search = Growth(w, sat)
        search.pairs()
        search.advance(100)
        assert search.report()["lower"] == 3
    # All eight direct witnesses on the positive face suffice for four
    # dimensions if only the opposite face is covered by a different method.
    rows = [{**row, EULER: True} for row in assignments(props[:-1])]
    assert Witnesses(props, enumerate(rows), sums=[corrected]).catalogue_bound()["upper_dimension"] == 4
    with pytest.raises(ValueError, match="marked"):
        Sums(Pool("a", ["0"]), ("x",), {"a": True}, euler=True)


def test_resume_reopen_and_defer(tmp_path):
    w = Witnesses("abc", enumerate(assignments("abc")[:-1]))
    path = tmp_path / "checkpoint.json"
    with frontier("abc") as f:
        deferred = [{"row": dict.fromkeys("abc", True), "reason": "test"}]
        g = Growth(w, f, deferred=deferred)
        g.advance(2)
        g.save(path)
        h = Growth(w, f, deferred=deferred)
        assert h.resume(path)
        h.advance(20)
        g.advance(20)
        assert g.report() == h.report()
        r = h.report()
        assert (r["lower"], r["working_upper"], r["rigorous_upper"]) == (2, 2, 3)
        assert not r["gaps"]
        assert not Growth(w, f).resume(path)
        full = Witnesses("abc", enumerate(assignments("abc")))
        assert not Growth(full, f, deferred=deferred).resume(path)
        h = Growth(full, f)
        h.advance(20)
        assert h.report()["lower"] == 3
        with pytest.raises(ValueError, match="deferred"):
            Growth(Witnesses("abc", [], {"all": "abc"}), f, deferred=deferred)


def test_learned_cores_exclude_all_supersets():
    # The hidden property z is forced both ways in just one consistent regime.
    w = Witnesses("abc", enumerate([r for r in assignments("abc") if not r["a"] or not r["b"]]))
    with frontier("abcz", guards=[(("ch",), [(-1, 4), (-2, -4)])]) as f:
        g = Growth(w, f)
        g.advance(100)
        assert g.learned == {3: {"assumptions": ["ch"], "forbidden": {"a": True, "b": True}}}
        assert g.candidates(1, 6) == 4 and g.candidates(5, 2) == 0
        assert g.report()["lower"] == g.report()["rigorous_upper"] == 2


def test_full_and_incomplete_catalogues_against_brute_force():
    rng = Random(194)
    axes = "abcdef"
    for _ in range(60):
        clauses = [tuple(i * rng.choice([-1, 1]) for i in rng.sample(range(1, 7), 3))
                   for _ in range(7)]
        rows = [r for r in assignments(axes) if all(
            any(r[axes[abs(i)-1]] == (i > 0) for i in c) for c in clauses)]
        expected = max(k for k in range(7) for s in combinations(axes, k)
                       if len({tuple(r[p] for p in s) for r in rows}) == 1 << k)
        with frontier(axes, clauses) as f:
            for inputs in (rows[::3], rows):
                g = Growth(Witnesses(axes, enumerate(inputs)), f)
                for budget in (3, 5, 80):
                    g.advance(budget)
                    r = g.report()
                    assert r["lower"] <= expected <= r["rigorous_upper"]
                if inputs is rows:
                    assert r["lower"] == r["rigorous_upper"]
                g = Growth(Witnesses(axes, enumerate(inputs)), f)
                g.pairs()
                g.strengthen(1000)
                g.strengthen(1000, rows=8)
                g.advance(80)
                r = g.report()
                assert r["lower"] <= expected <= r["rigorous_upper"]
                if inputs is rows:
                    assert r["lower"] == r["rigorous_upper"]


def test_one_more_signature_requires_neutral_old_witnesses_and_both_switches():
    props = (*"abcde", HFPP, EULER)
    pool = Pool("abcde", ["000001", "100?00", "010000"], marked=True)
    sums = Sums(pool, ("m", "x", "y"), dict.fromkeys("abcde", True), euler=True)
    w = Witnesses(props, [], sums=[sums])
    # d lacks a neutral a-supplier. Changing e is impossible only with
    # Euler zero, HFPP false and the additional assumption.
    with frontier(props, guards=[(("H",), [(5, 6, -7)])]) as sat:
        face = w.catalogue_bound(extensions=sat)["euler_zero_face"]
    assert face["relaxed_maxima"] == [("a", "b")]
    assert face["one_signature"] == {
        "pending": [{"maximum_index": 0, "change": "c",
                     "required": {"a": True, "b": True, "c": False, EULER: True}}],
        "excluded": [{"maximum_index": 0, "change": "e", "assumptions": ["H"],
                      "forbidden": {"e": False, HFPP: False, EULER: True}}],
    }


def test_greedy_witnessed_prefixes_without_seeds(tmp_path):
    axes = ("a", "b", HFPP, EULER)
    sums = Sums(Pool("ab", ["001", "100", "010"], marked=True),
                ("marker", "a", "b"), dict.fromkeys("ab", True), euler=True)
    w = Witnesses(axes, [], sums=[sums])
    with frontier(axes) as f:
        g = Growth(w, f)
        g.pairs()
        with pytest.raises(ValueError):
            g.greedy(0)
        g.greedy(1)
        assert g.steps == 0 and g.best == 15
        assert all(mask in g.valid for mask in (3, 7, 15))
        assert g.valid[15]["sum"] == {"marker": "marker", "changes": {"a": "a", "b": "b"},
                                      "euler": True}
        path = tmp_path / "state"
        g.save(path)
        other = Growth(w, f)
        assert other.resume(path)
        other.advance(1)
        assert other.report()["lower"] == other.report()["rigorous_upper"] == 4


def test_complete_pair_layer_and_checkpoint(tmp_path):
    w = Witnesses("abcd", enumerate([r for r in assignments("abcd")
                                    if r["a"] and not (r["b"] and r["c"])]))
    # b,c is unresolved. The other three pairs involving a are impossible.
    with frontier("abcd", [(1,), (1, 2)]) as f:
        g = Growth(w, f)
        g.pairs()
        assert g.report()["pairs"] == {"validated": 2, "excluded": 3, "gaps": 1}
        assert g.names(g.candidates(0, 15)) == list("bcd")
        g.advance(1)
        path = tmp_path / "state"
        g.save(path)
        other = Growth(w, f)
        assert other.resume(path)
        other.advance(50)
        g.advance(50)
        assert g.report() == other.report()
        assert (g.report()["lower"], g.report()["rigorous_upper"]) == (2, 3)
    with frontier("abcd", [(1,), (-2, -3)]) as f:
        g = Growth(w, f)
        assert not g.resume(path)
        g.pairs()
        g.advance(50)
        assert g.report()["lower"] == g.report()["rigorous_upper"] == 2
        assert not g.report()["gaps"]


def test_guarded_pair_exclusions_survive_resume(tmp_path):
    w = Witnesses("ab", enumerate(assignments("ab")[:-1]))
    with frontier("abz", guards=[(("ch",), [(-1, 3), (-2, -3)])]) as f:
        g = Growth(w, f)
        g.pairs()
        assert g.report()["pairs"] == {"excluded": 1}
        path = tmp_path / "two"
        g.save(path)
        h = Growth(w, f)
        assert h.resume(path)
        assert h.candidates(1, 2) == 0
        assert h.report()["rigorous_upper"] == 1


def test_root_bound_propagates_only_constructed_pairs(tmp_path):
    # ab forces the hidden variable d, which in turn rules out c.
    rows = assignments("abc")[:-1]
    w = Witnesses("abc", enumerate(rows))
    with frontier("abcd", [(-1, -2, 4), (-4, -3)]) as f:
        g = Growth(w, f)
        g.pairs()
        assert g.report()["rigorous_upper"] == 3
        with pytest.raises(ValueError, match="budget"):
            g.strengthen(0)
        g.strengthen(100)
        assert g.report()["propagated_triples"] == 1
        assert g.implications == [[1, 2, g.mask("c"), 0]]
        assert g.report()["rigorous_upper"] == 2
        assert g.require(7) == 7 and not g.gaps
        for pair in combinations("abc", 2):
            assert g.candidates(g.mask(pair), 7) == 0
        path = tmp_path / "triples"
        g.save(path)
        h = Growth(w, f)
        assert h.resume(path)
        h.strengthen(100)
        assert h.report() == g.report() and h.thirds == g.thirds
        h.advance(100)
        assert h.report()["steps"] == 0
        # Remove every witness for a and c together. Skip the triple
        # until the missing pair is constructed.
        partial = Witnesses("abc", enumerate([r for r in rows if not (r["a"] and r["c"])]))
        k = Growth(partial, f)
        k.pairs()
        k.strengthen(100)
        assert not k.implications and k.report()["rigorous_upper"] == 3


def test_pair_bound_tracks_polarities_and_noncontiguous_axes():
    with frontier("abcde", [(2, -3, 4), (-4, 5)]) as f:
        rows = [r for r in assignments("ecb") if r["b"] or not r["c"] or r["e"]]
        g = Growth(Witnesses("ecb", enumerate(rows)), f)
        g.pairs()
        g.strengthen(100)
        assert g.implications == [[-2, 3, 0, g.mask("e")]]
        assert g.report()["rigorous_upper"] == 2


def test_bound_rows_combine_disjoint_pairs_without_growing_them(tmp_path):
    # a,b true requires x. c,d true requires its negation. Each triple works.
    with frontier("axbcd", [(-1, -3, 2), (-4, -5, -2)]) as f:
        w = Witnesses("abcd", enumerate(assignments("abcd")[:-1]))
        g = Growth(w, f)
        g.pairs()
        g.strengthen(500)
        assert g.cap == 4
        with pytest.raises(ValueError, match="row count"):
            g.strengthen(500, rows=-1)
        g.strengthen(500, rows=2)
        assert g.cap == 3 and g.report()["bound_rows"] == 2
        assert g.best.bit_count() == 2 and not g.gaps
        g.save(tmp_path / "rows")
        resumed = Growth(w, f)
        assert resumed.resume(tmp_path / "rows")
        resumed.strengthen(100)
        assert resumed.report() == g.report()
        resumed.advance(100)
        assert resumed.best.bit_count() == 3


def test_bound_rows_keep_completions_independent_and_gaps_live():
    # The hidden variable x must follow a. The two constant rows need
    # different values, even though x is outside the search vocabulary.
    with frontier("abxc", [(-1, 3), (1, -3)]) as f:
        w = Witnesses("cba", enumerate(assignments("cba")[:-1]))
        g = Growth(w, f)
        g.pairs()
        g.strengthen(500, rows=16)
        g.advance(100)
        assert g.cap == 3 and g.best.bit_count() == 2
        assert g.report()["gaps"][0]["missing"] == [dict.fromkeys("abc", True)]
