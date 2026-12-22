"""Data-integrity tests for the real canonical layer, content/.

The Lean job checks the corresponding original claims against the library.
"""

import os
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


def _check_content_valid(content, refs):
    problems = validate_content(content, refs)
    assert problems == [], "\n".join(problems)


def _check_families_and_members(content):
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
                theorem = content.theorems.get(proof.theorem)
                conditions = theorem.conditions if theorem else ()
                uses_witness = any(s == sid and q in specific for s, q, _ in proof.premises)
                uses_witness |= any(role is None and cid not in general_conditions for role, cid in conditions)
                assert (pid in specific) == uses_witness, (sid, pid, proof)


def _check_catalogue_inputs(content):
    from topology_by_example.catalogue import facts, laws

    checked = {r["label"]: r for r in laws(content)}
    for t in content.theorems.values():
        if t.status == "lean":
            if t.axiom_implication:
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


def _check_dispersion_profiles(content):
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


def _check_references_render(content):
    from topology_by_example.content_references import all_record_references, load_reference_context

    ctx = load_reference_context()
    rendered = dict((r.path, refs) for r, refs in all_record_references(content, ctx))
    for refs in rendered.values():
        for r in refs:
            assert r.title, f"{r.source} has no bibliography entry"


def _check_pibase_theory(content, refs):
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
    unproved = Replay("synthetic", (("compact", True),), ("finite", True), ())
    with pytest.raises(ValueError, match="no proof"):
        unproved.clause("X")
    facts, conflicts = deduce([unproved], {"compact": True})
    assert not conflicts and "finite" not in facts


def _check_skipped_branches(content):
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


def _check_native_kernels(content, digest, *, allow_fork=True):
    from topology_by_example import sparse_studies

    if sparse_studies._NATIVE_PROJECTOR is None or sparse_studies._NATIVE_JSON is None:
        pytest.skip("the extension is not built")
    studies = [s for s in content.slices.values() if s.sparse is not None]
    assert studies and all(s.sparse.manifest["input_sha256"] == digest for s in studies)
    with pytest.MonkeyPatch.context() as mp:
        mp.setattr(sparse_studies, "_NATIVE_PROJECTOR", None)
        mp.setattr(sparse_studies, "_NATIVE_JSON", None)
        n_workers = min(4, os.process_cpu_count() or 1)
        if allow_fork and n_workers > 1 and len(studies) >= n_workers and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
            theory = sparse_studies.candidate_theory(content)
            children = []
            for k in range(n_workers):
                chunk = studies[k::n_workers]
                r_fd, w_fd = os.pipe()
                pid = os.fork()
                if pid == 0:
                    import gc
                    gc.disable()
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


class _BgContentChecks:
    """Run independent read-only content checks in 3 forked children while the main thread
    runs `cells` and `test_slice_check` (keeping `real_content._rows` warm for later modules)."""

    def __init__(self, children):
        self._children = children  # list of (pid, r_fd, names)
        self._results: dict[str, tuple[bool, str]] = {}

    def get(self, name: str) -> tuple[bool, str] | None:
        if name not in self._results:
            self._collect_for(name)
        return self._results.get(name)

    def _collect_for(self, target: str | None) -> None:
        import json as _json

        remaining = []
        for pid, r_fd, names in self._children:
            if target is not None and target not in names:
                remaining.append((pid, r_fd, names))
                continue
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            raw = b"".join(parts).decode("utf-8", errors="replace")
            try:
                res = _json.loads(raw)
                for k, v in res.items():
                    self._results[k] = (v[0], v[1])
            except Exception:
                for k in names:
                    self._results[k] = (False, raw or f"worker exited with status {status}")
        self._children = remaining

    def close(self) -> None:
        self._collect_for(None)


def _check_native_kernels_part(content, digest, *, parity: int, check_digest: bool) -> None:
    from topology_by_example import sparse_studies

    if sparse_studies._NATIVE_PROJECTOR is None or sparse_studies._NATIVE_JSON is None:
        pytest.skip("the extension is not built")
    studies = [s for s in content.slices.values() if s.sparse is not None]
    assert studies and all(s.sparse.manifest["input_sha256"] == digest for s in studies)
    with pytest.MonkeyPatch.context() as mp:
        mp.setattr(sparse_studies, "_NATIVE_PROJECTOR", None)
        mp.setattr(sparse_studies, "_NATIVE_JSON", None)
        if check_digest:
            assert sparse_studies.input_digest(content) == digest
        theory = sparse_studies.candidate_theory(content)
        for s in studies[parity::2]:
            assert sparse_studies.enumerate_candidates(
                content, s.properties, ambient=s.ambient, theory=theory
            ) == s.sparse.manifest["candidate_patterns"], s.id


@pytest.fixture(scope="module")
def _bg_content_checks(request, content, refs, digest):
    if (
        len(request.session.items) < 8
        or os.environ.get("PYTEST_XDIST_WORKER")
        or not hasattr(os, "fork")
        or (os.process_cpu_count() or 1) < 2
    ):
        yield None
        return

    import gc
    import json as _json
    import traceback as _tb
    from topology_by_example import sparse_studies
    from topology_by_example.content import _theory_table, prefetch_space_rows

    # Warm ZFC space rows and TheoryTable once before forking so `cells` (main thread),
    # `content_valid`, `skipped_branches`, and `families_and_members` share them COW.
    prefetch_space_rows(content, content.spaces)
    _theory_table(content, True)

    has_native = sparse_studies._NATIVE_PROJECTOR is not None and sparse_studies._NATIVE_JSON is not None
    # Keep `cells` and `test_slice_check` on the main thread so `real_content._rows` stays warm.
    # Balance the independent read-only checks evenly across 3 forked workers (~0.62s each instead
    # of a 0.91s straggler that would contend with `_parallel_slice_checks`).
    buckets = [
        [
            ("content_valid", lambda: _check_content_valid(content, refs)),
            ("references_render", lambda: _check_references_render(content)),
        ],
        [
            ("skipped_branches", lambda: _check_skipped_branches(content)),
            *(
                [("native_kernels_0", lambda: _check_native_kernels_part(content, digest, parity=0, check_digest=False))]
                if has_native
                else []
            ),
            ("families_and_members", lambda: _check_families_and_members(content)),
        ],
        [
            *(
                [("native_kernels_1", lambda: _check_native_kernels_part(content, digest, parity=1, check_digest=True))]
                if has_native
                else []
            ),
            ("pibase_theory", lambda: _check_pibase_theory(content, refs)),
            ("dispersion_profiles", lambda: _check_dispersion_profiles(content)),
            ("catalogue_inputs", lambda: _check_catalogue_inputs(content)),
        ],
    ]
    children = []
    gc.freeze()
    try:
        for bucket in buckets:
            if not bucket:
                continue
            names = {name for name, _ in bucket}
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                gc.disable()
                os.close(r_fd)
                out = {}
                for name, fn in bucket:
                    try:
                        fn()
                        out[name] = [True, ""]
                    except BaseException:
                        out[name] = [False, _tb.format_exc()]
                payload = _json.dumps(out).encode("utf-8")
                view = memoryview(payload)
                while view:
                    n = os.write(w_fd, view)
                    view = view[n:]
                os.close(w_fd)
                os._exit(0)
            os.close(w_fd)
            children.append((pid, r_fd, names))
    finally:
        gc.unfreeze()
    bg = _BgContentChecks(children)
    try:
        yield bg
    finally:
        bg.close()


def _assert_bg(bg, name: str) -> bool:
    if bg is None:
        return False
    res = bg.get(name)
    if res is None:
        return False
    ok, err = res
    if not ok:
        raise AssertionError(err)
    return True


def test_explicit_pibase_coverage(content, refs, _bg_content_checks):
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
def cells(content, refs, _bg_content_checks):
    return grid(content, refs, book_claims())


def test_grid_complete(cells):
    problems = grid_problems(cells)
    assert problems == [], "\n".join(problems)


def _run_slice_check_one(
    content,
    digest,
    theory,
    slice_id: str,
    *,
    check_enum: bool = True,
    prefetched: dict | None = None,
    base_catalogue=None,
) -> None:
    s = content.slices[slice_id]
    sol_cat = None
    if s.sparse is not None and base_catalogue is not None:
        from topology_by_example.sparse_studies import _SolutionBatch, solution_catalogue

        sol_cat = (
            base_catalogue
            if isinstance(base_catalogue, _SolutionBatch)
            else solution_catalogue(content, s.sparse.witnesses.values(), base_catalogue=base_catalogue)
        )
    rep = check_slice(content, s, digest=digest, prefetched=prefetched, catalogue=sol_cat)
    assert rep.problems == [], "\n".join(rep.problems)
    if s.sparse is not None:
        if check_enum:
            from topology_by_example.sparse_studies import enumerate_candidates
            # Independently of the cached manifest, compare the complete SAT projection
            # with the table whose signed recipes check_slice just replayed.
            assert enumerate_candidates(content, s.properties, ambient=s.ambient, theory=theory) \
                == s.sparse.manifest["candidate_patterns"]
        assert set(rep.results) == set(s.sparse.candidates)
    else:
        assert len(rep.results) == 2 ** len(s.properties)


def _check_slice_enum_only(content, theory, slice_id: str) -> None:
    from topology_by_example.sparse_studies import enumerate_candidates

    s = content.slices[slice_id]
    assert enumerate_candidates(content, s.properties, ambient=s.ambient, theory=theory) \
        == s.sparse.manifest["candidate_patterns"]


def _check_differences_pinned(content, refs, cells) -> None:
    computed = []
    for s in content.slices.values():
        computed += pibase_crosscheck(content, s, refs)
    computed += source_differences(content, cells)
    problems = compare_pinned(computed, load_pinned())
    assert problems == [], "\n".join(problems)


@pytest.fixture(scope="module")
def _parallel_slice_checks(request, content, refs, digest, real_candidate_theory, cells):
    """Check all selected slices (and `test_differences_pinned` when selected) concurrently
    across 4 forked workers after `cells` warms `real_content._rows` on the main process."""
    selected = [
        item.callspec.params["slice_id"]
        for item in request.session.items
        if item.originalname == "test_slice_check"
        and hasattr(item, "callspec")
        and "slice_id" in item.callspec.params
    ]
    include_diffs = any(item.originalname == "test_differences_pinned" for item in request.session.items)
    n_workers = min(4, os.process_cpu_count() or 1)
    if (
        len(selected) < 4
        or n_workers <= 1
        or os.environ.get("PYTEST_XDIST_WORKER")
        or not hasattr(os, "fork")
    ):
        return None
    import json as _json
    import threading
    import traceback as _tb
    from topology_by_example import content as _cmod
    from topology_by_example import sparse_studies
    from topology_by_example.catalogue_recipes import solution_ids
    from topology_by_example.content import _theory_table
    from topology_by_example.reconstruction import catalogue_rows

    # Warm shared caches/projectors and run ONE shared multi-threaded Rust batch for both
    # sparse SAT enumerations and sparse recipe derivations (sharing subexpressions across all
    # sparse studies and avoiding 4x4=16-thread contention inside forked workers).
    _theory_table(content, True)
    laws = sparse_studies.laws_of(content, digest)
    sparse_studies._laws_projector(laws, len(content.properties))
    cand_proj = sparse_studies.candidate_projector(real_candidate_theory)

    sparse_selected = [content.slices[sid] for sid in selected if content.slices[sid].sparse is not None]
    enum_results: dict[str, tuple[bool, str]] = {}

    def _run_batch_enums() -> None:
        try:
            got = sparse_studies.enumerate_candidates_batch(
                content, sparse_selected, theory=real_candidate_theory, projector=cand_proj
            )
            for st in sparse_selected:
                if got[st.id] == st.sparse.manifest["candidate_patterns"]:
                    enum_results[st.id] = (True, "")
                else:
                    enum_results[st.id] = (False, f"AssertionError: {st.id}: candidate_patterns mismatch")
        except BaseException:
            tb = _tb.format_exc()
            for st in sparse_selected:
                enum_results.setdefault(st.id, (False, tb))

    base_cat_box: list = [None]
    cat_err_box: list = [None]

    def _run_base_cat() -> None:
        try:
            cat = catalogue_rows(content)
            all_sol_witnesses = [
                w for st in sparse_selected for w in st.sparse.witnesses.values()
                if solution_ids(w["recipe"])
            ]
            base_cat_box[0] = (
                sparse_studies.solution_catalogue(content, all_sol_witnesses, base_catalogue=cat)
                if all_sol_witnesses
                else cat
            )
        except BaseException as exc:
            cat_err_box[0] = exc

    enum_t = threading.Thread(target=_run_batch_enums, name="slice-enums") if sparse_selected else None
    cat_t = threading.Thread(target=_run_base_cat, name="slice-cat") if sparse_selected else None
    if enum_t is not None:
        enum_t.start()
    if cat_t is not None:
        cat_t.start()
    try:
        all_recipes: list[tuple[str, tuple[str, ...]]] = []
        for st in sparse_selected:
            for w in st.sparse.witnesses.values():
                if not solution_ids(w["recipe"]):
                    all_recipes.append((w["recipe"], ()))
            for entry in st.sparse.conditional_recipes:
                all_recipes.append((entry.recipe, entry.axioms))
        shared_checked = sparse_studies.prefetch_recipes(content, all_recipes) if all_recipes else None
    finally:
        if enum_t is not None:
            enum_t.join()
        if cat_t is not None:
            cat_t.join()
    if cat_err_box[0] is not None:
        raise cat_err_box[0]
    base_cat = base_cat_box[0]

    # Build weighted work items for slice checks and differences_pinned.
    items: list[tuple[int, str, str]] = []
    for sid in selected:
        sl = content.slices[sid]
        if sl.sparse is not None:
            w = len(sl.sparse.candidates) * 4 + len(sl.properties) * 10
            items.append((w, "slice", sid))
        else:
            items.append((1 << min(len(sl.properties), 16), "slice", sid))
    if include_diffs:
        items.append((4000, "diffs", "__differences_pinned__"))

    bins: list[list[tuple[str, str]]] = [[] for _ in range(n_workers)]
    loads = [0] * n_workers
    for weight, kind, sid in sorted(items, key=lambda x: x[0], reverse=True):
        j = min(range(n_workers), key=loads.__getitem__)
        bins[j].append((kind, sid))
        loads[j] += weight

    import gc

    children = []
    gc.freeze()
    try:
        for bucket in bins:
            if not bucket:
                continue
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                gc.disable()
                os.close(r_fd)
                _cmod.ROW_THREADS = 1
                out = {}
                for kind, sid in bucket:
                    key = f"{kind}:{sid}"
                    try:
                        if kind == "diffs":
                            _check_differences_pinned(content, refs, cells)
                        else:
                            _run_slice_check_one(
                                content,
                                digest,
                                real_candidate_theory,
                                sid,
                                check_enum=content.slices[sid].sparse is None,
                                prefetched=shared_checked,
                                base_catalogue=base_cat,
                            )
                        out[key] = [True, ""]
                    except BaseException:
                        out[key] = [False, _tb.format_exc()]
                payload = _json.dumps(out).encode("utf-8")
                view = memoryview(payload)
                while view:
                    n = os.write(w_fd, view)
                    view = view[n:]
                os.close(w_fd)
                os._exit(0)
            os.close(w_fd)
            children.append((pid, r_fd, bucket))
    finally:
        gc.unfreeze()

    raw_results: dict[str, tuple[bool, str]] = {}
    for pid, r_fd, bucket in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        raw = b"".join(parts).decode("utf-8", errors="replace")
        try:
            res = _json.loads(raw)
            for k, v in res.items():
                raw_results[k] = (v[0], v[1])
        except Exception:
            for kind, sid in bucket:
                raw_results[f"{kind}:{sid}"] = (False, raw or f"worker exited with status {status}")

    results: dict[str, tuple[bool, str]] = {}
    for sid in selected:
        ok1, err1 = raw_results.get(f"slice:{sid}", (False, "missing slice result"))
        if content.slices[sid].sparse is not None:
            ok2, err2 = enum_results.get(sid, (False, "missing enum result"))
            results[sid] = (ok1 and ok2, "\n".join(e for e in (err1, err2) if e))
        else:
            results[sid] = (ok1, err1)
    if include_diffs:
        results["__differences_pinned__"] = raw_results.get(
            "diffs:__differences_pinned__", (False, "missing differences result")
        )
    return results


# Slice ids are their filenames; defer parsing canonical content until this test runs.
@pytest.mark.parametrize("slice_id", sorted(
    p.stem for p in (CONTENT_DIR / "slices").glob("*.md") if p.name != "README.md"
))
def test_slice_check(content, digest, real_candidate_theory, _parallel_slice_checks, slice_id):
    if _parallel_slice_checks is not None and slice_id in _parallel_slice_checks:
        ok, err = _parallel_slice_checks[slice_id]
        if not ok:
            raise AssertionError(err)
        return
    _run_slice_check_one(content, digest, real_candidate_theory, slice_id)


def test_differences_pinned(content, refs, cells, _parallel_slice_checks):
    if _parallel_slice_checks is not None and "__differences_pinned__" in _parallel_slice_checks:
        ok, err = _parallel_slice_checks["__differences_pinned__"]
        if not ok:
            raise AssertionError(err)
        return
    _check_differences_pinned(content, refs, cells)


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


def test_families_and_their_members(content, _bg_content_checks):
    """Check provenance across all families without freezing the current deductive closure."""
    if _assert_bg(_bg_content_checks, "families_and_members"):
        return
    _check_families_and_members(content)


def test_content_valid(content, refs, _bg_content_checks):
    if _assert_bg(_bg_content_checks, "content_valid"):
        return
    _check_content_valid(content, refs)


def test_catalogue_inputs_include_all_theorems_and_cases(content, _bg_content_checks):
    if _assert_bg(_bg_content_checks, "catalogue_inputs"):
        return
    _check_catalogue_inputs(content)


def test_dispersion_profiles(content, _bg_content_checks):
    """Every combination counted in the nine disjoint families has a replayable witness."""
    if _assert_bg(_bg_content_checks, "dispersion_profiles"):
        return
    _check_dispersion_profiles(content)


def test_references_render(content, _bg_content_checks):
    if _assert_bg(_bg_content_checks, "references_render"):
        return
    _check_references_render(content)


def test_pibase_theory(content, refs, _bg_content_checks):
    if _assert_bg(_bg_content_checks, "pibase_theory"):
        return
    _check_pibase_theory(content, refs)


def test_skipped_branches_decide_nothing_new(content, _bg_content_checks):
    """``derived_cases`` does not derive a space's row under an axiom literal when it is plain that
    the literal decides nothing new for the space (``_branch_adds_nothing``): for every branch it
    skipped on the real content, and on the content without its unverified results (where more is
    undecided), the row under the literal has exactly the values of the row in ZFC."""
    if _assert_bg(_bg_content_checks, "skipped_branches"):
        return
    _check_skipped_branches(content)


def test_native_kernels_of_the_loader_agree_with_their_references(content, digest, _bg_content_checks):
    """The candidates of every sparse study and the digest of the mathematical records, by the
    Rust kernels (as the content was loaded) and by the SAT solver and ``json``."""
    if _assert_bg(_bg_content_checks, "native_kernels_0"):
        assert _assert_bg(_bg_content_checks, "native_kernels_1")
        return
    _check_native_kernels(content, digest)
