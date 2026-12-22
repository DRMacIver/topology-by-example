"""The Rust propagation kernel (``_query.ClauseSet``, and ``_query.TheoryTable`` that grounds the
theorems for it) against its Python reference implementation (``content._unit_propagate`` and
``content._preferred_derivations``, on the clauses of ``content._implication_ground_with_est`` and
``content._transfer_ground_with_est``): the same derived values, in the same order, with the same
derivations, and the same violations."""

from __future__ import annotations

import random
from pathlib import Path

import pytest

from topology_by_example import _query
from topology_by_example import content as content_mod
from topology_by_example.content import (
    CONTENT_DIR,
    STATUSES,
    Derivation,
    _occurrences,
    _preferred_derivations,
    _unit_propagate,
    literal_str,
    load_content,
    space_row,
    validate_content,
)

FIXTURE = Path(__file__).parent / "fixtures" / "content"


def _native_clause_set(clauses: Sequence[GroundClause], roles: Sequence[str], secondary: frozenset[str],
                       property_order: Sequence[str], deferred: frozenset[str]) -> tuple:
    """``(clause set, keys, key index)``: the clauses numbered for the Rust kernel, whose keys are
    the (role, property) pairs they mention, in order of first mention."""
    key_index: dict[tuple[str, str], int] = {}
    lit_key: list[int] = []
    lit_val: list[bool] = []
    clause_start = [0]
    for _, _, lits in clauses:
        for s, p, v in lits:
            k = (s, p)
            i = key_index.get(k)
            if i is None:
                i = key_index[k] = len(key_index)
            lit_key.append(i)
            lit_val.append(v)
        clause_start.append(len(lit_key))
    keys = list(key_index)
    position = {p: i for i, p in enumerate(property_order)}
    n_pos = len(position)
    prop_rank = {p: i for i, p in enumerate(sorted({p for _, p in keys}))}
    tid_rank = {t: i for i, t in enumerate(sorted({cl[0] for cl in clauses}))}
    role_index = {r: i for i, r in enumerate(roles)}
    cs = _query.ClauseSet(
        len(keys),
        [p in secondary for _, p in keys],
        [position.get(p, n_pos) for _, p in keys],
        [prop_rank[p] for _, p in keys],
        [role_index[s] for s, _ in keys],
        clause_start,
        lit_key,
        lit_val,
        [content_mod.STATUS_RANK.get(cl[1], -1) for cl in clauses],
        [tid_rank[cl[0]] for cl in clauses],
        [cl[0] in deferred for cl in clauses],
        bool(deferred),
    )
    return cs, keys, key_index


def _reference(facts, clauses, secondary, order, deferred, subj_of):
    occurs = _occurrences(clauses)
    known, problems = _unit_propagate(facts, clauses, occurs, subj_of=subj_of)
    best = _preferred_derivations(facts, clauses, known, secondary, order, deferred, occurs, subj_of=subj_of)
    return [(k, best.get(k, d)) for k, d in known.items()], problems


def _native(facts, clauses, secondary, order, deferred, subj_of, roles):
    cs, keys, key_index = _native_clause_set(clauses, roles, secondary, order, deferred)
    fk, fv, fs = [], [], []
    for k, d in facts.items():
        if k in key_index:
            fk.append(key_index[k])
            fv.append(d.value)
            fs.append(content_mod.STATUS_RANK.get(d.status, -1))
    names = [subj_of[r] for r in roles]
    rank = {n: i for i, n in enumerate(sorted(names))}
    derived, violations = cs.propagate(fk, fv, fs, [rank[n] for n in names])
    out = list(facts.items())
    for ki, v, st, j in derived:
        s, p = keys[ki]
        tid, _, lits = clauses[j]
        out.append(((s, p), Derivation(v, STATUSES[st], tid,
                                       tuple((subj_of[a], b, not w) for a, b, w in lits if (a, b, w) != (s, p, v)))))
    problems = []
    for j in violations:
        tid, _, lits = clauses[j]
        msg = f"{tid} is violated by " + ", ".join(f"{subj_of[a]}:{literal_str((b, not w))}" for a, b, w in lits)
        if msg not in problems:
            problems.append(msg)
    return out, problems


_ROLE_POOLS = (("_r",), ("_r", "_a0"), ("_r", "_a0", "_a1"))
_PROP_POOLS = tuple(tuple(f"p{i}" for i in range(k)) for k in range(2, 8))
_TID_POOLS = tuple(tuple(f"t{i}" for i in range(k)) for k in range(1, 7))
_STATUSES_BASE = tuple(STATUSES)
_STATUSES_EXT = (*STATUSES, "expected")
_CLAUSE_LENS = (1, 2, 2, 3, 3, 3, 4)
_SHARED_LENS = (1, 2, 2, 3)


def _random_case(rng: random.Random):
    """Small clause sets over few roles, properties and theorems, so that derivations tie often."""
    rand = rng.random
    roles_t = _ROLE_POOLS[int(rand() * 3)]
    n_roles = len(roles_t)
    # subjects whose names sort in a random order relative to the roles
    subj_of = {r: "xyz"[int(rand() * 3)] + str(i) for i, r in enumerate(roles_t)}
    props = _PROP_POOLS[int(rand() * 6)]
    n_props = len(props)
    tids = _TID_POOLS[int(rand() * 6)]
    n_tids = len(tids)
    statuses = _STATUSES_EXT if rand() < 0.1 else _STATUSES_BASE
    n_statuses = len(statuses)
    clauses = []
    append = clauses.append
    n_clauses = 1 + int(rand() * 25)
    for _ in range(n_clauses):
        n = _CLAUSE_LENS[int(rand() * 7)]
        lits = tuple((roles_t[int(rand() * n_roles)], props[int(rand() * n_props)], rand() < 0.5) for _ in range(n))
        tid0 = tids[int(rand() * n_tids)]
        append((tid0, statuses[int(rand() * n_statuses)], lits))
        if rand() < 0.2:
            # the same clause again, perhaps with another status: only the clause order breaks the tie
            append((tid0, statuses[int(rand() * n_statuses)], lits))
        if rand() < 0.15:
            # a run of clauses with the same hypotheses and one conclusion each, as a
            # characterisation induces (the kernel keeps such a run as one block)
            sn = _SHARED_LENS[int(rand() * 4)]
            shared = tuple((roles_t[int(rand() * n_roles)], props[int(rand() * n_props)], rand() < 0.5)
                           for _ in range(sn))
            tid = tids[int(rand() * n_tids)]
            for _ in range(2 + int(rand() * 6)):
                last = (roles_t[int(rand() * n_roles)], props[int(rand() * n_props)], rand() < 0.5)
                append((tid if rand() < 0.8 else tids[int(rand() * n_tids)],
                        statuses[int(rand() * n_statuses)], shared + (last,)))
    facts = {}
    for _ in range(int(rand() * 6)):
        k = (roles_t[int(rand() * n_roles)], props[int(rand() * n_props)])
        facts[k] = Derivation(rand() < 0.5, statuses[int(rand() * n_statuses)])
    secondary = frozenset(p for p in props if rand() < 0.3)
    order = tuple(rng.sample(props, int(rand() * (n_props + 1))))
    deferred = frozenset(t for t in tids if rand() < 0.3)
    return facts, clauses, secondary, order, deferred, subj_of, list(roles_t)


def _outcome(f, *args):
    try:
        return f(*args)
    except KeyError:
        return "KeyError"


def _fork_run(n_workers: int, work_fns: list) -> list[str]:
    """Run independent check callables in forked children; return their OK payloads."""
    import gc
    import os

    gc.freeze()
    children: list[tuple[int, int]] = []
    try:
        for fn in work_fns:
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                gc.disable()
                os.close(r_fd)
                try:
                    res = fn()
                    os.write(w_fd, f"OK:{res}".encode("utf-8"))
                    os.close(w_fd)
                    os._exit(0)
                except BaseException as exc:
                    os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                    os.close(w_fd)
                    os._exit(1)
            os.close(w_fd)
            children.append((pid, r_fd))
        out: list[str] = []
        errors: list[str] = []
        for pid, r_fd in children:
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            msg = b"".join(parts).decode("utf-8", errors="replace")
            if status != 0 or not msg.startswith("OK:"):
                errors.append(msg or f"worker exited with status {status}")
            else:
                out.append(msg[3:])
        if errors:
            raise AssertionError("; ".join(errors))
        return out
    finally:
        gc.unfreeze()


def _can_fork_parallel() -> int:
    import os

    if not hasattr(os, "fork") or os.environ.get("PYTEST_XDIST_WORKER"):
        return 1
    return min(4, os.process_cpu_count() or 1)


def _read_exact(fd: int, n: int) -> bytes:
    import os

    buf = bytearray()
    while len(buf) < n:
        chunk = os.read(fd, n - len(buf))
        if not chunk:
            return bytes(buf)
        buf.extend(chunk)
    return bytes(buf)


def _write_all(fd: int, data: bytes) -> None:
    import os

    view = memoryview(data)
    while view:
        written = os.write(fd, view)
        view = view[written:]


class _SeedPool:
    """Persistent forked workers for parametrized random-seed checks (4 forks total instead of 80)."""

    def __init__(self, n_workers: int) -> None:
        import gc
        import os
        import struct

        self.workers: list[tuple[int, int, int]] = []
        self._results: dict[int, str] = {}
        self._bg_seeds: list[int] | None = None
        self._bg_in_flight: dict[int, tuple[int, int]] = {}
        self._bg_next: int = 0
        gc.freeze()
        try:
            for _ in range(n_workers):
                in_r, in_w = os.pipe()
                out_r, out_w = os.pipe()
                pid = os.fork()
                if pid == 0:
                    gc.disable()
                    os.close(in_w)
                    os.close(out_r)
                    for _, p_in_w, p_out_r in self.workers:
                        os.close(p_in_w)
                        os.close(p_out_r)
                    try:
                        while True:
                            hdr = _read_exact(in_r, 4)
                            if len(hdr) < 4:
                                break
                            (seed,) = struct.unpack("!I", hdr)
                            err = b""
                            try:
                                rng = random.Random(seed)
                                for _ in range(500):
                                    facts, clauses, secondary, order, deferred, subj_of, roles = _random_case(rng)
                                    expected = _outcome(_reference, facts, clauses, secondary, order, deferred, subj_of)
                                    got = _outcome(_native, facts, clauses, secondary, order, deferred, subj_of, roles)
                                    assert got == expected, (facts, clauses, secondary, order, deferred, subj_of)
                            except BaseException as exc:
                                err = f"{type(exc).__name__}: {exc}".encode("utf-8", errors="replace")
                            _write_all(out_w, struct.pack("!I", len(err)) + err)
                    finally:
                        os.close(in_r)
                        os.close(out_w)
                        os._exit(0)
                os.close(in_r)
                os.close(out_w)
                self.workers.append((pid, in_w, out_r))
        finally:
            gc.unfreeze()

    def start_seeds(self, seeds: list[int]) -> None:
        """Start running `seeds` asynchronously across the worker pool so the main thread
        can overlap `test_real_content_rows_agree` pre-fork warm-up with the random seeds."""
        import struct

        todo = [s for s in seeds if s not in self._results]
        if not todo:
            return
        self._bg_seeds = todo
        self._bg_next = 0
        self._bg_in_flight = {}
        for w_idx in range(min(len(self.workers), len(todo))):
            seed = todo[self._bg_next]
            self._bg_next += 1
            _, in_w, out_r = self.workers[w_idx]
            _write_all(in_w, struct.pack("!I", seed))
            self._bg_in_flight[out_r] = (w_idx, seed)

    def finish_seeds(self) -> None:
        import select
        import struct

        if not self._bg_in_flight:
            self._bg_seeds = None
            return
        todo = self._bg_seeds or []
        while self._bg_in_flight:
            ready, _, _ = select.select(list(self._bg_in_flight), [], [])
            for out_r in ready:
                w_idx, seed = self._bg_in_flight.pop(out_r)
                hdr = _read_exact(out_r, 4)
                if len(hdr) < 4:
                    self._results[seed] = "worker exited unexpectedly"
                else:
                    (size,) = struct.unpack("!I", hdr)
                    self._results[seed] = (
                        _read_exact(out_r, size).decode("utf-8", errors="replace") if size else ""
                    )
                if self._bg_next < len(todo):
                    next_seed = todo[self._bg_next]
                    self._bg_next += 1
                    _, in_w, next_out_r = self.workers[w_idx]
                    _write_all(in_w, struct.pack("!I", next_seed))
                    self._bg_in_flight[next_out_r] = (w_idx, next_seed)
        self._bg_seeds = None

    def run_seeds(self, seeds: list[int]) -> None:
        self.start_seeds(seeds)
        self.finish_seeds()

    def run_seed(self, seed: int) -> None:
        if self._bg_in_flight:
            self.finish_seeds()
        if seed not in self._results:
            self.run_seeds([seed])
        err = self._results[seed]
        if err:
            raise AssertionError(err)

    def close(self) -> None:
        import os

        for _, in_w, _ in self.workers:
            os.close(in_w)
        for pid, _, out_r in self.workers:
            os.close(out_r)
            os.waitpid(pid, 0)
        self.workers.clear()


@pytest.fixture(scope="module")
def _prop_seed_pool(request):
    n_workers = _can_fork_parallel()
    if n_workers <= 1:
        yield None
        return
    selected_seeds = [
        item.callspec.params["seed"]
        for item in request.session.items
        if item.originalname == "test_random_clause_sets_agree"
        and hasattr(item, "callspec")
        and "seed" in item.callspec.params
    ]
    if len(selected_seeds) <= 1:
        yield None
        return
    pool = _SeedPool(n_workers)
    pool.start_seeds(selected_seeds)
    try:
        yield pool
    finally:
        pool.finish_seeds()
        pool.close()


@pytest.mark.integration
def test_real_content_rows_agree(real_content, shadow, plain_clause_sets, _prop_seed_pool):
    shadow.every = 15
    # Warm immutable TheoryTable & induced clauses on real_content once, then share them
    # into the scratch copy (whose `_rows` starts completely empty) so workers never rebuild them.
    content_mod._theory_table(real_content, True)
    c = real_content.scratch_copy()
    c._combine_cache = dict(real_content._combine_cache)
    c._induced = real_content._induced
    # The reference propagation in Python is what takes the time (30 ms a row): a representative
    # sample is compared across ZFC rows (base, family, and constructed) and rows under an axiom
    # (the random clause sets above and the toy content compare every row).
    indexed = list(enumerate(c.spaces))
    n_workers = _can_fork_parallel()
    if n_workers > 1:
        # Warm the compiled native TheoryTable and shared Python reference structures once before
        # fork so all workers share them copy-on-write instead of rebuilding them per worker.
        content_mod._theory_table(c, True)
        content_mod._python_shared(c, (), None, (), True)
        content_mod._python_shared(c, ("ch",), None, (), True)

        # Group ALL spaces with non-empty axiom requirements by requirement tuple so each
        # conditional-axiom `_python_shared` table (27k clauses) is built on at most one worker
        # (including operator spaces whose leaves require axioms).
        by_req: dict[tuple[str, ...], list[tuple[int, str]]] = {}
        plain_by_op: dict[str | None, list[tuple[int, str]]] = {}
        for item in indexed:
            req = content_mod.space_requirements(c, item[1])
            if req:
                by_req.setdefault(req, []).append(item)
            else:
                plain_by_op.setdefault(c.spaces[item[1]].operator, []).append(item)
        chunks: list[list[tuple[int, str]]] = [[] for _ in range(n_workers)]
        loads = [0] * n_workers
        plain_none = plain_by_op.pop(None, [])
        large_ops = [op for op, items in plain_by_op.items() if len(items) >= 4]
        # Pre-warm shared Python reference structures for split large operators before forking so
        # all 4 workers share them copy-on-write instead of rebuilding each operator 4 times.
        for op in large_ops:
            op_items = plain_by_op[op]
            arity = c.operators[op].arity
            roles = tuple(f"_a{k}" for k in range(arity))
            has_ch = any(i % 5 == 0 for i, _ in op_items)
            content_mod._python_shared(c, (), op, roles, True)
            if has_ch:
                content_mod._python_shared(c, ("ch",), op, roles, True)
            if arity == 2 and any(len(c.spaces[sid].args) == 2 and c.spaces[sid].args[0] == c.spaces[sid].args[1] for _, sid in op_items):
                same_roles = ("_a0", "_a0")
                content_mod._python_shared(c, (), op, same_roles, True)
                if has_ch:
                    content_mod._python_shared(c, ("ch",), op, same_roles, True)
        # Pre-compute base spaces referenced as arguments of constructed spaces ONCE via Rust batch
        # before forking (takes ~10ms instead of running Python reference checks serially on 1 core),
        # so all 4 workers share their rows copy-on-write, then distribute their shadow checks
        # across the 4 forked workers so every sampled base space is still checked against Python.
        referenced_args: set[str] = set()
        for sp in c.spaces.values():
            if sp.operator:
                for a in sp.args:
                    if a in c.spaces and not c.spaces[a].operator and not content_mod.space_requirements(c, a):
                        referenced_args.add(a)
        pre_plain: list[tuple[int, str]] = []
        rest_plain: list[tuple[int, str]] = []
        for item in plain_none:
            if item[1] in referenced_args:
                pre_plain.append(item)
            else:
                rest_plain.append(item)
        saved_every = shadow.every
        saved_batch = content_mod.BATCH_ROWS
        shadow.every = 10**9
        content_mod.BATCH_ROWS = True
        try:
            content_mod.prefetch_space_rows(c, [sid for _, sid in pre_plain])
            ch_pre_sids = [sid for i, sid in pre_plain if i % 5 == 0]
            if ch_pre_sids:
                content_mod.prefetch_axiom_rows(c, {"ch": ch_pre_sids})
        finally:
            shadow.every = saved_every
            content_mod.BATCH_ROWS = saved_batch
        ch_closed = tuple(sorted(content_mod.axiom_closure(c, ("ch",))))
        plain_none = rest_plain
        pre_chunks: list[list[tuple[int, str]]] = [pre_plain[k::n_workers] for k in range(n_workers)]
        pre_shadow = len(shadow)
        pre_comp = plain_clause_sets["compared"]
        pre_abs = plain_clause_sets["absent"]

        for req_items in sorted(by_req.values(), key=len, reverse=True):
            target = min(range(n_workers), key=loads.__getitem__)
            chunks[target].extend(req_items)
            loads[target] += len(req_items) + 30
        for op in large_ops:
            items = plain_by_op.pop(op)
            for k, item in enumerate(items):
                w = k % n_workers
                chunks[w].append(item)
                loads[w] += 1
        for op_items in sorted(plain_by_op.values(), key=len, reverse=True):
            target = min(range(n_workers), key=loads.__getitem__)
            chunks[target].extend(op_items)
            loads[target] += len(op_items) + 10
        for item in plain_none:
            target = min(range(n_workers), key=loads.__getitem__)
            chunks[target].append(item)
            loads[target] += 1

        # Wait for the background random-seed workers before forking our own 4 workers so we never
        # oversubscribe 4-vCPU runners (they ran concurrently with the pre-fork warm-up above).
        if _prop_seed_pool is not None:
            _prop_seed_pool.finish_seeds()

        def _worker(chunk, pre_chunk):
            def _run():
                for i, sid in chunk:
                    space_row(c, sid)
                    if i % 5 == 0:
                        space_row(c, sid, ("ch",))
                # Also shadow-check this worker's share of pre-warmed base spaces.
                for i, sid in pre_chunk:
                    c._rows.pop((sid, (), True), None)
                    space_row(c, sid)
                    if i % 5 == 0:
                        c._rows.pop((sid, ch_closed, True), None)
                        space_row(c, sid, ("ch",))
                return (
                    f"{len(shadow) - pre_shadow}:"
                    f"{plain_clause_sets['compared'] - pre_comp}:"
                    f"{plain_clause_sets['absent'] - pre_abs}"
                )
            return _run

        results = _fork_run(n_workers, [_worker(chunk, pre_chunk) for chunk, pre_chunk in zip(chunks, pre_chunks)])
        n_shadow = pre_shadow + sum(int(r.split(":")[0]) for r in results)
        n_comp = pre_comp + sum(int(r.split(":")[1]) for r in results)
        n_abs = pre_abs + sum(int(r.split(":")[2]) for r in results)
        assert n_shadow > 100
        assert n_comp > 3 and n_abs, (n_comp, n_abs)
        return
    for i, sid in indexed:
        space_row(c, sid)
        if i % 5 == 0:
            space_row(c, sid, ("ch",))
    assert len(shadow) > 100
    assert plain_clause_sets["compared"] > 3 and plain_clause_sets["absent"], plain_clause_sets


@pytest.mark.parametrize("seed", range(20))
def test_random_clause_sets_agree(seed, _prop_seed_pool):
    if _prop_seed_pool is not None:
        _prop_seed_pool.run_seed(seed)
        return
    rng = random.Random(seed)
    cases = [_random_case(rng) for _ in range(500)]
    for facts, clauses, secondary, order, deferred, subj_of, roles in cases:
        expected = _outcome(_reference, facts, clauses, secondary, order, deferred, subj_of)
        got = _outcome(_native, facts, clauses, secondary, order, deferred, subj_of, roles)
        assert got == expected, (facts, clauses, secondary, order, deferred, subj_of)


def test_clause_sets_pickle():
    import pickle

    clauses = [("t", "lean", (("_r", "a", False), ("_r", "b", True)))]
    cs, keys, _ = _native_clause_set(clauses, ("_r",), frozenset(), (), frozenset())
    again = pickle.loads(pickle.dumps(cs))
    assert again.propagate([0], [True], [2], [0]) == cs.propagate([0], [True], [2], [0]) == ([(1, True, 2, 0)], [])


@pytest.fixture
def shadow(monkeypatch):
    """Compute every row both ways and require the same result (values in the same order)."""
    original = content_mod._combine

    class Calls(list):
        every = 1  # compare one row in this many
        seen = 0

    calls = Calls()

    def both(*args, **kwargs):
        native = original(*args, **kwargs)
        calls.seen += 1
        if calls.seen % calls.every:
            return native
        monkeypatch.setattr(content_mod, "NATIVE_PROPAGATION", False)
        try:
            ref = original(*args, **kwargs)
        finally:
            monkeypatch.setattr(content_mod, "NATIVE_PROPAGATION", True)
        assert list(native.derivations.items()) == list(ref.derivations.items()), native.subject
        assert native.contradictions == ref.contradictions, native.subject
        calls.append(native.subject)
        return native

    monkeypatch.setattr(content_mod, "BATCH_ROWS", False)
    monkeypatch.setattr(content_mod, "_combine", both)
    return calls


def test_toy_rows_agree(shadow):
    c = load_content(FIXTURE)
    for sid in c.spaces:
        space_row(c, sid)
        for axiom in c.axioms:
            space_row(c, sid, (axiom,))
            space_row(c, sid, ("~" + axiom,))
    assert shadow


@pytest.fixture
def plain_clause_sets(monkeypatch):
    """Check some of the clause sets of the reference implementation, which are made from what
    the clause sets of a kind share (``content._python_clause_set``), against the clauses grounded
    for the subject alone: the same clauses in the same order, the others never used."""
    original = content_mod._python_clause_set
    seen = {"sets": 0, "compared": 0, "absent": 0, "restated": 0}

    def checked(c, *args):
        entry = original(c, *args)
        seen["sets"] += 1
        if seen["sets"] % 6 == 1:
            clauses, _, clause_lens, _, phase_blocked, _, deferred, _ = entry
            shared = content_mod._python_shared(c, *args[:4])[0]
            there = [n != content_mod._NO_CLAUSE for n in clause_lens]
            assert [cl for cl, here in zip(clauses, there) if here] == content_mod._python_ground(c, *args)
            assert [n for n, here in zip(clause_lens, there) if here] \
                == [len(cl[2]) for cl, here in zip(clauses, there) if here]
            ranks = content_mod.STATUS_RANK
            r_get = ranks.get
            cl_ranks = [r_get(cl[1], -1) if here else -1 for cl, here in zip(clauses, there)]
            cl_ranks_nd = [-1 if (r < 0 or cl[0] in deferred) else r for r, cl in zip(cl_ranks, clauses)]
            for (level, phase), blocked in phase_blocked.items():
                threshold = ranks[level]
                src = cl_ranks if phase else cl_ranks_nd
                expected = [r < threshold for r in src]
                assert blocked == expected
            seen["compared"] += 1
            seen["absent"] += there.count(False)
            seen["restated"] += sum(a is not b for a, b in zip(clauses, shared))
        return entry

    monkeypatch.setattr(content_mod, "_python_clause_set", checked)
    return seen


# --- rows that make their derivations when they are read (``content.Row``, ``_query.RowResult``)


def _rows_both_ways(monkeypatch, root, ask):
    """``ask(content)`` (a list of rows) with rows that keep the kernel's result, and with rows
    whose derivations are made at once."""
    out = []
    c = None
    for lazy in (True, False):
        monkeypatch.setattr(content_mod, "LAZY_ROWS", lazy)
        # (the second is a copy of the first as it was recorded, which has no rows yet)
        c = load_content(root) if c is None else c.scratch_copy()
        out.append(ask(c))
    return out


def _same_rows(lazy_rows, eager_rows, properties):
    assert len(lazy_rows) == len(eager_rows)
    for lazy, eager in zip(lazy_rows, eager_rows, strict=True):
        assert "derivations" in eager.__dict__
        # what a row answers without making its derivations ...
        if "derivations" not in lazy.__dict__:
            assert lazy.known_each(properties) == eager.known_each(properties), lazy.subject
            assert [lazy.known(p) for p in properties] == eager.known_each(properties), lazy.subject
            assert [lazy.get(p) for p in properties] == [eager.get(p) for p in properties], lazy.subject
            assert lazy.theorems() == eager.theorems(), lazy.subject
            assert lazy.derived_theorems() == eager.derived_theorems(), lazy.subject
            assert "derivations" not in lazy.__dict__
        # ... and the derivations themselves, in the same order
        assert list(lazy.derivations.items()) == list(eager.derivations.items()), lazy.subject
        assert lazy.contradictions == eager.contradictions and lazy == eager
        assert lazy.known_each(properties) == eager.known_each(properties)
        assert [d and (d.value, d.status) for d in map(eager.derivations.get, properties)] \
            == eager.known_each(properties)


def _toy_rows(c):
    from topology_by_example.content import evaluate, parse_expr

    rows = []
    for sid in c.spaces:
        rows.append(space_row(c, sid))
        for axiom in c.axioms:
            rows += [space_row(c, sid, (axiom,)), space_row(c, sid, ("~" + axiom,))]
    spaces = list(c.spaces)
    for op in c.operators:
        for a in spaces:
            for b in spaces:
                try:
                    rows.append(evaluate(c, parse_expr(f"{op}({a}, {b})")))
                    rows.append(evaluate(c, parse_expr(f"{op}({op}({a}, {a}), {b})")))
                except ValueError:
                    pass
    return rows


@pytest.mark.skipif(not content_mod.LAZY_ROWS, reason="the extension has no RowResult")
def test_toy_lazy_rows_agree(monkeypatch):
    lazy, eager = _rows_both_ways(monkeypatch, FIXTURE, _toy_rows)
    assert any("derivations" not in row.__dict__ for row in lazy)
    assert any("(" in row.subject for row in lazy)
    _same_rows(lazy, eager, [*load_content(FIXTURE).properties, "no-such-property"])


@pytest.mark.skipif(not content_mod.LAZY_ROWS, reason="the extension has no RowResult")
def test_lazy_row_pickles_and_copies():
    import copy
    import pickle

    c = load_content(FIXTURE)
    row = space_row(c, next(iter(c.spaces)))
    assert "derivations" not in row.__dict__
    again = pickle.loads(pickle.dumps(row))
    assert again == row and list(again.derivations.items()) == list(row.derivations.items())
    assert "_native" not in again.__dict__ and copy.copy(row) == row
    renamed = row._renamed(row.subject + "#2")
    assert renamed.subject.endswith("#2") and renamed.derivations == row.derivations
    with pytest.raises(AttributeError):
        row.no_such_attribute


@pytest.mark.integration
@pytest.mark.skipif(not content_mod.LAZY_ROWS, reason="the extension has no RowResult")
def test_real_content_lazy_rows_agree(real_content, monkeypatch):
    from topology_by_example.catalogue_recipes import solution_ids
    from topology_by_example.content import evaluate, parse_expr

    zfc_sids = [sid for i, sid in enumerate(real_content.spaces) if i % 7 == 0]
    ch_sids = [sid for i, sid in enumerate(real_content.spaces) if i % 40 == 0]
    all_recipes = []
    for s in real_content.slices.values():
        if s.sparse is not None:
            # (a recipe that names a solution is evaluated on a content with its carrier)
            recipes = [w["recipe"] for w in s.sparse.manifest["witnesses"]
                       if "(" in w["recipe"] and not solution_ids(w["recipe"])]
            all_recipes += recipes[::25]

    def _run_slice(s_zfc, s_ch, s_rec, properties, *, share_theory: bool = False):
        out = []
        for lazy in (True, False):
            content_mod.LAZY_ROWS = lazy
            c = real_content.scratch_copy()
            if share_theory:
                # Read-only row derivation: reuse immutable compiled TheoryTable & induced clauses
                # while keeping c._rows completely empty so every row is derived fresh.
                c._combine_cache = real_content._combine_cache
                c._induced = real_content._induced
            content_mod.prefetch_space_rows(c, s_zfc)
            rows = [space_row(c, sid) for sid in s_zfc]
            for sid in s_ch:
                rows += [space_row(c, sid, ("ch",)), space_row(c, sid, ("~ch",))]
            parsed_recs = [parse_expr(r) for r in s_rec]
            if parsed_recs:
                content_mod.prefetch_rows(c, [(expr, ()) for expr in parsed_recs])
            rows += [evaluate(c, expr) for expr in parsed_recs]
            out.append(rows)
        lazy_rows, eager_rows = out
        if properties is None:
            properties = list(dict.fromkeys(p for row in eager_rows[:20] for p in row.derivations))
        _same_rows(lazy_rows, eager_rows, [*properties, "no-such-property"])
        return sum("(" in row.subject for row in lazy_rows)

    n_workers = _can_fork_parallel()
    if n_workers > 1:
        # Warm immutable TheoryTable & induced clauses once before fork, and compute the shared
        # property sample from the first 20 ZFC spaces.
        content_mod._theory_table(real_content, True)
        c0 = real_content.scratch_copy()
        c0._combine_cache = real_content._combine_cache
        c0._induced = real_content._induced
        properties = list(dict.fromkeys(p for sid in zfc_sids[:20] for p in space_row(c0, sid).derivations))
        saved_lazy = content_mod.LAZY_ROWS
        try:
            def _worker(k):
                def _run():
                    content_mod.ROW_THREADS = 1
                    return _run_slice(zfc_sids[k::n_workers], ch_sids[k::n_workers],
                                      all_recipes[k::n_workers], properties, share_theory=True)
                return _run
            counts = _fork_run(n_workers, [_worker(k) for k in range(n_workers)])
        finally:
            content_mod.LAZY_ROWS = saved_lazy
        assert sum(int(x) for x in counts) > 50
        return

    saved_lazy = content_mod.LAZY_ROWS
    try:
        n_expr = _run_slice(zfc_sids, ch_sids, all_recipes, None)
    finally:
        monkeypatch.setattr(content_mod, "LAZY_ROWS", saved_lazy)
    assert n_expr > 50
