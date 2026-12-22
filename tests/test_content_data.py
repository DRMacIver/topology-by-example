"""Data-integrity tests for the real canonical layer, content/.

The Lean job checks the corresponding original claims against the library.
"""

import pytest

from topology_by_example.content import (
    CONTENT_DIR,
    book_claims,
    grid,
    grid_problems,
    load_references,
    validate_content,
)
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.slices import (
    check_slice,
    compare_pinned,
    load_pinned,
    pibase_crosscheck,
    source_differences,
)

pytestmark = pytest.mark.integration


@pytest.fixture(scope="module")
def content(real_content):
    return real_content


@pytest.fixture(scope="module")
def refs():
    return load_references()


@pytest.fixture(scope="module")
def digest(content):
    """The hash of the content's mathematical records, which every sparse study's projection is
    checked to have been made from: the tests of this module do not change the content."""
    from topology_by_example.sparse_studies import input_digest

    return input_digest(content)


def test_explicit_pibase_coverage(content, refs):
    """Every assertion must have a proof or a documented opposite result."""
    from topology_by_example.pibase_coverage import coverage

    report = coverage(content, refs.pibase)
    assert not report["missing_spaces"]
    assert not report["missing_properties"]
    exceptions = {
        (row["space"], row["property"]): row["status"]
        for row in report["claims"]
        if row["status"] not in {"matches", "conditional"}
    }
    assert exceptions == {
        ("S000118", "P000014"): "disagrees",
        ("S000137", "P000015"): "disagrees",
    }


@pytest.fixture(scope="module")
def cells(content, refs):
    return grid(content, refs, book_claims())


def test_families_and_their_members(content):
    """Check provenance across all families without freezing the current deductive closure."""
    from topology_by_example.content import inherited_conditions, inherited_values, space_row, witness_only

    for fid in content.families:
        for sid in content.members(fid):
            row = space_row(content, sid)
            specific = witness_only(content, sid)
            general_conditions = inherited_conditions(content, sid)
            assert specific.isdisjoint(inherited_values(content, sid)), sid
            for pid, proof in row.derivations.items():
                if proof.asserted:
                    assert (pid in specific) == (pid in content.spaces[sid].values), (sid, pid)
                    continue
                # A theorem application depends on the witness exactly when a premise
                # or side condition on this member does.
                theorem = content.theorems.get(proof.theorem)
                conditions = theorem.conditions if theorem else ()
                uses_witness = any(s == sid and q in specific for s, q, _ in proof.premises)
                uses_witness |= any(role is None and cid not in general_conditions for role, cid in conditions)
                assert (pid in specific) == uses_witness, (sid, pid, proof)


def test_content_valid(content, refs):
    problems = validate_content(content, refs)
    assert problems == [], "\n".join(problems)


def test_grid_complete(cells):
    problems = grid_problems(cells)
    assert problems == [], "\n".join(problems)


def _check_one_slice(content, digest, theory, slice_id: str) -> str | None:
    """Run all assertions of ``test_slice_check`` for ``slice_id``; return None on success or an error string."""
    s = content.slices[slice_id]
    rep = check_slice(content, s, digest=digest)
    if rep.problems:
        return "\n".join(rep.problems)
    if s.sparse is not None:
        from topology_by_example.sparse_studies import enumerate_candidates

        got = enumerate_candidates(content, s.properties, ambient=s.ambient, theory=theory)
        if got != s.sparse.manifest["candidate_patterns"]:
            return f"{slice_id}: enumerate_candidates mismatch"
        if set(rep.results) != set(s.sparse.candidates):
            return f"{slice_id}: rep.results keys mismatch"
    else:
        if len(rep.results) != 2 ** len(s.properties):
            return f"{slice_id}: expected {2 ** len(s.properties)} results, got {len(rep.results)}"
    return None


@pytest.fixture(scope="module")
def _slice_check_results(content, digest, real_candidate_theory):
    """Run all slice checks in parallel across forked workers when running serially on POSIX."""
    import json
    import os
    from topology_by_example.content import prefetch_space_rows

    slice_ids = sorted(content.slices)
    n_workers = min(4, len(slice_ids), os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
    ):
        return None
    prefetch_space_rows(content, content.spaces)

    def _weight(sid: str) -> int:
        s = content.slices[sid]
        if s.sparse is not None:
            return len(s.sparse.candidates) * 4 + len(s.properties) * 100
        return (1 << len(s.properties)) + 10

    bins: list[list[str]] = [[] for _ in range(n_workers)]
    loads = [0] * n_workers
    for sid in sorted(slice_ids, key=_weight, reverse=True):
        j = min(range(n_workers), key=loads.__getitem__)
        bins[j].append(sid)
        loads[j] += _weight(sid)

    children: list[tuple[int, int]] = []
    for chunk in bins:
        if not chunk:
            continue
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            os.close(r_fd)
            try:
                res: dict[str, str | None] = {}
                for sid in chunk:
                    try:
                        res[sid] = _check_one_slice(content, digest, real_candidate_theory, sid)
                    except BaseException as exc:
                        res[sid] = f"{type(exc).__name__}: {exc}"
                os.write(w_fd, json.dumps(res).encode("utf-8"))
                os.close(w_fd)
                os._exit(0)
            except BaseException as exc:
                os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                os.close(w_fd)
                os._exit(1)
        os.close(w_fd)
        children.append((pid, r_fd))

    combined: dict[str, str | None] = {}
    for pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        raw = b"".join(parts).decode("utf-8", errors="replace")
        if status != 0 or raw.startswith("ERR:"):
            raise AssertionError(raw or f"slice worker exited with status {status}")
        combined.update(json.loads(raw))
    return combined


# Slice ids are their filenames; defer parsing canonical content until this test runs.
@pytest.mark.parametrize("slice_id", sorted(
    p.stem for p in (CONTENT_DIR / "slices").glob("*.md") if p.name != "README.md"
))
def test_slice_check(content, digest, real_candidate_theory, _slice_check_results, slice_id):
    if _slice_check_results is not None and slice_id in _slice_check_results:
        err = _slice_check_results[slice_id]
        assert err is None, err
        return
    s = content.slices[slice_id]
    rep = check_slice(content, s, digest=digest)
    assert rep.problems == [], "\n".join(rep.problems)
    if s.sparse is not None:
        from topology_by_example.sparse_studies import enumerate_candidates
        # Independently of the cached manifest, compare the complete SAT projection
        # with the table whose signed recipes check_slice just replayed.
        assert enumerate_candidates(content, s.properties, ambient=s.ambient, theory=real_candidate_theory) \
            == s.sparse.manifest["candidate_patterns"]
        assert set(rep.results) == set(s.sparse.candidates)
    else:
        assert len(rep.results) == 2 ** len(s.properties)


def test_differences_pinned(content, refs, cells):
    computed = []
    for s in content.slices.values():
        computed += pibase_crosscheck(content, s, refs)
    computed += source_differences(content, cells)
    problems = compare_pinned(computed, load_pinned())
    assert problems == [], "\n".join(problems)


def test_pointwise_functions_on_named_domains(content):
    """Exercise the operator rules and the named examples independently."""
    from topology_by_example.content import evaluate

    def cp(domain):
        return ("pointwise-function-space", (domain, "real-line"))

    for domain, expected in [
        ("rationals", {"metrizable": True, "second-category": False}),
        ("sorgenfrey-line", {"separable": True, "countable-tightness": False}),
        ("unit-interval", {"countable-network": True, "countable-tightness": True, "sequential": False}),
        ("omega-one", {"countable-tightness": False}),
        ("omega-one-plus-one", {"frechet-urysohn": True, "first-countable": False}),
        ("cp-omega-one-plus-one", {"countable-tightness": False}),
    ]:
        for expression in (cp(domain), "cp-" + domain):
            row = evaluate(content, expression)
            assert not row.contradictions
            assert expected.items() <= row.values.items(), expression
    assert evaluate(content, cp(cp("unit-interval"))).get("countable-network") is True


def test_catalogue_has_no_generated_modules():
    root = LEAN_DIR / "TopologyByExample"
    for path in (root / "Generated", root / "OpenProblems/Solutions/LinkCheck"):
        assert not list(path.rglob("*.lean"))
    assert not (root / "Crosswalk/MathlibCheck.lean").exists()
    assert not list((root / "Slices").glob("*/AllWitnessRows.lean"))


def test_catalogue_inputs_include_all_theorems_and_cases(content):
    from topology_by_example.catalogue import facts, laws

    checked = {r["label"]: r for r in laws(content)}
    for t in content.theorems.values():
        if t.status == "lean":
            if t.axiom_implication:
                # Check the signed implication itself, including negative assumptions.
                def literal(a):
                    expr = content.axioms[a.lstrip("~")].lean
                    return ["not", expr] if a.startswith("~") else expr

                record = checked[t.id]
                assert record["proof"] == t.lean
                assert record["target"] == ["implies", *map(literal, t.axiom_implication)]
            else:
                assert (t.lean if t.kind == "general" else t.id) in checked
    space_checks = {r["label"] for r in facts(content)}
    for sid, space in content.spaces.items():
        for pid, value in space.values.items():
            if value.value == "independent":
                for i, case in enumerate(value.cases, 1):
                    if case.status == "lean":
                        assert f"{sid}/{pid}/{i}" in space_checks
            elif value.status == "lean":
                assert f"{sid}/{pid}" in space_checks


def test_projection_inputs_replay_without_enumerating_unions(content):
    from topology_by_example.catalogue import profile_families
    from topology_by_example.profile_dag import family_witness

    family = content.profile_families["independent-projection"]
    proofs = {record["proof"] for record in profile_families(content)}
    terms = {g.lean: set(g.changes) for g in family.generators}
    assert len(set(map(frozenset, terms.values()))) >= 51
    assert terms.keys() <= proofs and family.realise_lean in proofs
    for g in family.generators:
        request = {p: sign != (i in g.changes) for i, (p, sign) in enumerate(family.initial, 1)}
        witness = family_witness(family, request, g.axiom)
        assert witness and set().union(*(terms[proof] for proof in witness)) == set(g.changes)


def test_dispersion_profiles(content):
    """Every combination counted in the nine disjoint families has a replayable witness."""
    from topology_by_example.profile_dag import count_profile_family, family_witness

    seen: set[int] = set()
    props = tuple(dict(content.profile_families["dispersion-bridges"].initial))
    assert len(props) == 16
    disp_bit = 1 << props.index("has-countable-dispersion-set")
    families = {
        "undispersed": 30720, "bridges": 3968, "local": 84, "global": 40, "sums": 108,
        "open": 32, "closed": 2, "countable": 2, "tiny": 3,
    }
    for name, size in families.items():
        family = content.profile_families[f"dispersion-{name}"]
        assert tuple(dict(family.initial)) == props
        changes = {g.lean: sum(1 << (i - 1) for i in g.changes) for g in family.active(None)}
        unions = {0}
        for term in changes.values():
            unions |= {u | term for u in unions}
        assert len(unions) == count_profile_family(family, props) == size
        init_mask = sum((1 << idx) for idx, (_, sign) in enumerate(family.initial) if sign)
        init_items = [(p, 1 << idx, sign) for idx, (p, sign) in enumerate(family.initial)]
        request = {p: sign for p, _, sign in init_items}
        for u in unions:
            pos_mask = init_mask ^ u
            for p, bit, _ in init_items:
                request[p] = bool(pos_mask & bit)
            witness = family_witness(family, request)
            assert witness is not None
            got = 0
            for term in witness:
                got |= changes[term]
            assert got == u
            assert pos_mask not in seen
            seen.add(pos_mask)
    assert len(seen) == 34959
    assert sum(1 for row in seen if row & disp_bit) == 4239


def test_references_render(content):
    from topology_by_example.content_references import all_record_references, load_reference_context

    ctx = load_reference_context()
    rendered = dict((r.path, refs) for r, refs in all_record_references(content, ctx))
    for refs in rendered.values():
        for r in refs:
            assert r.title, f"{r.source} has no bibliography entry"


def test_pibase_theory(content, refs):
    from topology_by_example.pibase_theory import Replay, check_support, deduce, replays

    rules = replays(content, refs.pibase)
    by_id = {r.uid: r for r in rules}
    assert by_id.keys() == refs.pibase.theorems.keys()
    assert not [rule.uid for rule in rules if not rule.support]
    assert content.properties["empty-space-property"].lean == "IsEmpty X"
    assert content.conditions["nonempty"].lean == "Nonempty X"
    for rule in rules:
        assert check_support(content, rule), rule.uid
        facts, conflicts = deduce([rule], dict(rule.hypotheses))
        prop, sign = rule.conclusion
        assert not conflicts and facts[prop].value == sign, rule.uid
        assert facts[prop].theorem == rule.uid
    facts, conflicts = deduce(
        [by_id["T000685"]], {"topological-manifold": True, "compact": True, "subsingleton": False}
    )
    assert not conflicts and not facts["contractible"].value
    assert facts["contractible"].theorem == "T000685"
    facts, conflicts = deduce([by_id["T000771"]], {"ultrametrizable": True})
    assert not conflicts and facts["ultraparacompact"].theorem == "T000771"
    facts, conflicts = deduce(rules, {"ultraparacompact": True, "metrizable": True})
    assert not conflicts and facts["ultrametrizable"].value
    # A consequence of the chart and path rules, without a separate canonical theorem.
    facts, conflicts = deduce([by_id["T000082"]], {"locally-euclidean-half-space": True})
    assert not conflicts
    assert facts["locally-arc-connected"].theorem == "T000082"
    facts, conflicts = deduce(rules, {"locally-euclidean-half-space": True, "homogeneous": True})
    assert not conflicts and facts["locally-n-euclidean"].value
    assert by_id["T000134"].conclusion == ("second-category", True)
    assert by_id["T000315"].conclusion == ("second-category", False)
    assert by_id["T000630"].hypotheses == (("t1", True), ("empty-space-property", False))
    facts, conflicts = deduce(rules, {"locally-countable": True})
    assert not conflicts
    assert facts["countable-tightness"].value
    assert facts["countable-tightness"].theorem == "T000186"
    facts, conflicts = deduce([by_id["T000630"]], {"t1": True})
    assert not conflicts and "has-closed-point" not in facts
    facts, conflicts = deduce([by_id["T000630"]], {"t1": True, "has-closed-point": False})
    assert not conflicts and facts["empty-space-property"].value
    # A new, unsupported source claim must never become a usable rule.
    unproved = Replay("synthetic", (("compact", True),), ("finite", True), ())
    with pytest.raises(ValueError, match="no proof"):
        unproved.clause("X")
    facts, conflicts = deduce([unproved], {"compact": True})
    assert not conflicts and "finite" not in facts


def test_skipped_branches_decide_nothing_new(content):
    """``derived_cases`` does not derive a space's row under an axiom literal when it is plain that
    the literal decides nothing new for the space (``_branch_adds_nothing``): for every branch it
    skipped on the real content, and on the content without its unverified results (where more is
    undecided), the row under the literal has exactly the values of the row in ZFC."""
    from topology_by_example.content import (
        _axiom_cache,
        _branch_adds_nothing,
        _case_axioms,
        no_collection,
        prefetch_axiom_rows,
        prefetch_space_rows,
        space_row,
    )
    from topology_by_example.site.publish import lean_only

    def _row_values(row):
        state = row.__dict__
        if "derivations" not in state and "_native" in state:
            given, result, _, _ = state["_native"]
            out = result.status_values(-1)
            for p, d in given.items():
                out[p] = d.value
            return out
        return {p: d.value for p, d in row.derivations.items()}

    verified = lean_only(content)
    same_verified = (
        len(verified.theorems) == len(content.theorems)
        and all(t.status == "lean" for t in content.theorems.values())
        and all(v.status == "lean" or v.value == "unknown" for sp in content.spaces.values() for v in sp.values.values())
        and all(sc.status == "lean" for sp in content.spaces.values() for sc in sp.conditions.values())
        and all(v.status == "lean" for f in content.families.values() for v in f.values.values())
    )
    targets = (content,) if same_verified else (content, verified)
    with no_collection():  # (the rows under every axiom of every space are made and kept)
        for c in targets:
            prefetch_space_rows(c, c.spaces)
            for sid in c.spaces:
                row = space_row(c, sid)
                for aid in _case_axioms(c, sid, row)[1]:
                    _branch_adds_nothing(c, sid, aid)
                    _branch_adds_nothing(c, sid, "~" + aid)
            skipped = [k for k, (_, plain) in _axiom_cache(c).get("adds_nothing", {}).items() if plain]
            assert skipped
            by_ax: dict[str, list[str]] = {}
            for sid, literal in skipped:
                by_ax.setdefault(literal, []).append(sid)
            prefetch_axiom_rows(c, by_ax)
            base_vals_cache: dict[str, dict[str, bool]] = {}
            for sid, literal in skipped:
                base, branch = space_row(c, sid), space_row(c, sid, (literal,))
                assert not branch.contradictions, (sid, literal)
                b_nat = base.__dict__.get("_native")
                br_nat = branch.__dict__.get("_native")
                if (
                    b_nat is not None
                    and br_nat is not None
                    and b_nat[0] == br_nat[0]
                    and hasattr(br_nat[1], "same_values")
                ):
                    if br_nat[1].same_values(b_nat[1]):
                        continue
                b_vals = base_vals_cache.get(sid)
                if b_vals is None:
                    b_vals = base_vals_cache[sid] = _row_values(base)
                assert _row_values(branch) == b_vals, (sid, literal)


def test_native_kernels_of_the_loader_agree_with_their_references(content, digest, monkeypatch):
    """The candidates of every sparse study and the digest of the mathematical records, by the
    Rust kernels (as the content was loaded) and by the SAT solver and ``json``."""
    import os
    from topology_by_example import sparse_studies

    if sparse_studies._NATIVE_PROJECTOR is None or sparse_studies._NATIVE_JSON is None:
        pytest.skip("the extension is not built")
    studies = [s for s in content.slices.values() if s.sparse is not None]
    assert studies and all(s.sparse.manifest["input_sha256"] == digest for s in studies)
    monkeypatch.setattr(sparse_studies, "_NATIVE_PROJECTOR", None)
    monkeypatch.setattr(sparse_studies, "_NATIVE_JSON", None)
    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers > 1 and len(studies) >= n_workers and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
        theory = sparse_studies.candidate_theory(content)
        # Overlap reference input_digest (parent) with parallel enumerate_candidates across children.
        children = []
        for k in range(n_workers):
            chunk = studies[k::n_workers]
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                os.close(r_fd)
                try:
                    for s in chunk:
                        assert sparse_studies.enumerate_candidates(
                            content, s.properties, ambient=s.ambient, theory=theory
                        ) == s.sparse.manifest["candidate_patterns"], s.id
                    os.write(w_fd, b"OK")
                    os.close(w_fd)
                    os._exit(0)
                except BaseException as exc:
                    os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                    os.close(w_fd)
                    os._exit(1)
            os.close(w_fd)
            children.append((pid, r_fd))
        assert sparse_studies.input_digest(content) == digest
        errors = []
        for pid, r_fd in children:
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            msg = b"".join(parts).decode("utf-8", errors="replace")
            if status != 0 or msg != "OK":
                errors.append(msg or f"worker exited with status {status}")
        if errors:
            raise AssertionError("; ".join(errors))
        return
    assert sparse_studies.input_digest(content) == digest
    theory = sparse_studies.candidate_theory(content)
    for s in studies:
        assert sparse_studies.enumerate_candidates(content, s.properties, ambient=s.ambient, theory=theory) \
            == s.sparse.manifest["candidate_patterns"], s.id
