"""The Rust order calculus (``_query.CardinalCalculus``, behind ``cardinals.deduce``) against its
Python reference implementation (``cardinals.deduce_reference``): the same paths with the same
strictness and trails, first related in the same order, the same values, and the same errors."""

from __future__ import annotations

import pickle
import random

import pytest

from topology_by_example import cardinals as cf

pytestmark = pytest.mark.skipif(not cf.NATIVE_CARDINALS, reason="the extension lacks the cardinal kernel")


def _whole(p: cf.Profile) -> tuple:
    order = p.order
    return order.paths, list(order.paths), order.before, order.after, p.values


def _outcome(fn, facts, direct):
    try:
        return fn(facts, direct)
    except ValueError as exc:
        return str(exc)


_SYMBOLS = tuple(cf.SYMBOLS)
_PAIR_A = tuple(a for a in _SYMBOLS for _ in _SYMBOLS)
_PAIR_B = tuple(b for _ in _SYMBOLS for b in _SYMBOLS)
_SPOT_A = ("size", "size", "weight", "weight", "density", "character", "aleph0", "c")
_SPOT_B = ("aleph0", "c", "aleph0", "c", "weight", "weight", "size", "weight")
_BRIDGES = tuple(cf.BRIDGES)
_FUNCTIONS = tuple(cf.FUNCTIONS)


def _agree(facts: frozenset[str], direct: tuple = (), pickles: bool = True) -> bool:
    """Compare the two on one context (with ``pickles``, also what pickling the native result
    before and after its paths are built gives back). Returns whether it is consistent."""
    native = _outcome(cf.deduce, facts, direct)
    reference = _outcome(cf.deduce_reference, facts, direct)
    if isinstance(reference, str):
        assert native == reference
        return False
    assert isinstance(native.order, cf.NativeOrder)
    # Check ALL N*N (3,600) pair relations via flat code tables (exact bit-for-bit equality),
    # plus full Python .compare() sweeps on pickled/documented contexts and spot checks on every context.
    ref_cmp = reference.order.compare
    nat_cmp = native.order.compare
    assert native.order._codes == reference.order._codes_bytes()
    if pickles:
        pair_a, pair_b = _PAIR_A, _PAIR_B
        relations = list(map(ref_cmp, pair_a, pair_b))
        assert list(map(nat_cmp, pair_a, pair_b)) == relations
    else:
        spot = list(map(ref_cmp, _SPOT_A, _SPOT_B))
        assert list(map(nat_cmp, _SPOT_A, _SPOT_B)) == spot
    binary = [reference.order.binary(pid) for pid in _BRIDGES]
    assert [native.order.binary(pid) for pid in _BRIDGES] == binary
    assert nat_cmp("size", "no such symbol") == ref_cmp("size", "no such symbol")
    restored = pickle.loads(pickle.dumps(native)) if pickles else None
    assert "paths" not in vars(native.order)
    whole = _whole(reference)
    assert _whole(native) == whole
    assert restored is None or _whole(restored) == whole
    if pickles:
        assert list(map(nat_cmp, _PAIR_A, _PAIR_B)) == relations
    else:
        assert list(map(nat_cmp, _SPOT_A, _SPOT_B)) == spot
    assert {k: native.order.value(k) for k in _FUNCTIONS if not native.values[k].domain} == {
        k: v for k, v in reference.values.items() if not v.domain}
    assert not pickles or _whole(pickle.loads(pickle.dumps(native))) == whole
    return True


def test_documented_contexts_agree():
    assert _agree(frozenset())
    assert _agree(frozenset({"~subsingleton", "~at-least-three-points", "second-countable", "~t1"}))
    assert _agree(frozenset({"~first-countable", "weight-at-most-c", "@ch"}))
    assert _agree(frozenset({"separable", "first-countable", "t2", "t1", "~@ch"}))
    assert _agree(frozenset({"discrete", "t1"}), (("size", "=", "power", "Example.size"),))
    assert not _agree(frozenset({"finite", "~countable"}))
    assert not _agree(frozenset({"countable", "~countable"}))
    assert not _agree(frozenset(), (("pseudocharacter", "=", "aleph0", "Example.psi"),))
    assert not _agree(frozenset({"@ch", "~@ch"}))


def _random_context(rng: random.Random) -> tuple[frozenset[str], tuple]:
    inputs = sorted(cf.INPUTS)
    # mostly positive, as verified profiles are; a contradiction is still likely in large draws
    facts = {pid if rng.random() < rng.choice((0.5, 0.8, 0.95)) else "~" + pid
             for pid in rng.sample(inputs, rng.randrange(0, rng.choice((4, 8, 16, len(inputs)))))}
    if rng.random() < 0.6:
        facts.add("t1")
    if rng.random() < 0.3:
        facts.add(rng.choice(("@ch", "~@ch")))
    functions = list(cf.FUNCTIONS)
    constants = [k for k in cf.CONSTANTS if k not in cf.SMALL[5:]]
    direct = []
    for i in range(rng.choice((0, 0, 1, 2, 4))):
        a = rng.choice(functions)
        b = rng.choice(constants if rng.random() < 0.7 else functions)
        if a == b:
            continue
        if rng.random() < 0.2:
            a, b = b, a
        direct.append((a, rng.choice("=≤≤<"), b, f"Example.result{i}"))
    return frozenset(facts), tuple(direct)


def _fork_agree(cases: list[tuple[frozenset[str], tuple, bool]], *, max_workers: int = 4) -> int:
    """Run independent ``_agree`` checks across forked workers when running serially on POSIX."""
    import os

    n_workers = min(max_workers, os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or len(cases) < n_workers * 4
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
    ):
        return sum(_agree(f, d, pickles=p) for f, d, p in cases)
    # Warm singleton caches once before fork and freeze live objects so children share COW pages.
    import gc

    cf._base_order()
    cf._calculus()
    chunks = [cases[i::n_workers] for i in range(n_workers)]
    gc.freeze()
    children: list[tuple[int, int]] = []
    try:
        for chunk in chunks:
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                gc.disable()
                os.close(r_fd)
                try:
                    n = sum(_agree(f, d, pickles=p) for f, d, p in chunk)
                    os.write(w_fd, f"OK:{n}".encode("ascii"))
                    os.close(w_fd)
                    os._exit(0)
                except BaseException as exc:
                    os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                    os.close(w_fd)
                    os._exit(1)
            os.close(w_fd)
            children.append((pid, r_fd))
        total = 0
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
                total += int(msg[3:])
        if errors:
            raise AssertionError("; ".join(errors))
        return total
    finally:
        gc.unfreeze()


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


class _CardSeedPool:
    """Persistent forked workers for parametrized random-context checks (4 forks total instead of 32)."""

    def __init__(self, n_workers: int) -> None:
        import gc
        import os
        import struct

        cf._base_order()
        cf._calculus()
        self.workers: list[tuple[int, int, int]] = []
        gc.freeze()
        try:
            for idx in range(n_workers):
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
                            hdr = _read_exact(in_r, 5)
                            if len(hdr) < 5:
                                break
                            tag, val = struct.unpack("!BI", hdr)
                            try:
                                if tag == 0:
                                    rng = random.Random(val)
                                    n = 0
                                    for k in range(150):
                                        facts, direct = _random_context(rng)
                                        n += _agree(facts, direct, pickles=(k % 4 == 0))
                                    resp = f"OK:{n}".encode("ascii")
                                else:
                                    payload = _read_exact(in_r, val)
                                    chunk = pickle.loads(payload)
                                    n = sum(_agree(f, d, pickles=p) for f, d, p in chunk)
                                    resp = f"OK:{n}".encode("ascii")
                            except BaseException as exc:
                                resp = f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace")
                            _write_all(out_w, struct.pack("!I", len(resp)) + resp)
                    finally:
                        os.close(in_r)
                        os.close(out_w)
                        os._exit(0)
                os.close(in_r)
                os.close(out_w)
                self.workers.append((pid, in_w, out_r))
        finally:
            gc.unfreeze()
        self._seed_results: dict[int, tuple[int, str]] = {}
        self._bg_seeds: list[int] | None = None
        self._bg_in_flight: dict[int, tuple[int, int]] = {}
        self._bg_next: int = 0

    def start_seeds(self, seeds: list[int]) -> None:
        """Start running `seeds` asynchronously across the worker pool so the main thread
        can overlap `real_content` loading and `CardinalTables(c, c)` construction."""
        import struct

        todo = [s for s in seeds if s not in self._seed_results]
        if not todo:
            return
        self._bg_seeds = todo
        self._bg_next = 0
        self._bg_in_flight = {}
        for w_idx in range(min(len(self.workers), len(todo))):
            seed = todo[self._bg_next]
            self._bg_next += 1
            _, in_w, out_r = self.workers[w_idx]
            _write_all(in_w, struct.pack("!BI", 0, seed))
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
                    self._seed_results[seed] = (0, "worker exited unexpectedly")
                else:
                    (size,) = struct.unpack("!I", hdr)
                    msg_str = _read_exact(out_r, size).decode("utf-8", errors="replace")
                    if msg_str.startswith("OK:"):
                        self._seed_results[seed] = (int(msg_str[3:]), "")
                    else:
                        self._seed_results[seed] = (0, msg_str)
                if self._bg_next < len(todo):
                    next_seed = todo[self._bg_next]
                    self._bg_next += 1
                    _, in_w, next_out_r = self.workers[w_idx]
                    _write_all(in_w, struct.pack("!BI", 0, next_seed))
                    self._bg_in_flight[next_out_r] = (w_idx, next_seed)
        self._bg_seeds = None

    def run_seeds(self, seeds: list[int]) -> None:
        self.start_seeds(seeds)
        self.finish_seeds()

    def run_seed(self, seed: int) -> int:
        if self._bg_in_flight:
            self.finish_seeds()
        if seed not in self._seed_results:
            self.run_seeds([seed])
        count, err = self._seed_results[seed]
        if err:
            raise AssertionError(err)
        return count

    def run_cases(self, cases: list[tuple[frozenset[str], tuple, bool]]) -> int:
        import select
        import struct

        # Stream case chunks into workers as soon as each worker finishes its current seed,
        # eliminating any barrier where idle workers wait for a straggler seed.
        n_workers = len(self.workers)
        n_chunks = max(n_workers * 2, 8)
        case_queue = [
            pickle.dumps(cases[i::n_chunks], protocol=pickle.HIGHEST_PROTOCOL)
            for i in range(n_chunks)
            if i < len(cases)
        ]
        seed_todo = self._bg_seeds or []
        in_flight: dict[int, tuple[int, str, int]] = {
            out_r: (w_idx, "seed", seed)
            for out_r, (w_idx, seed) in self._bg_in_flight.items()
        }
        self._bg_in_flight = {}
        self._bg_seeds = None

        def dispatch(w_idx: int) -> None:
            _, in_w, out_r = self.workers[w_idx]
            if self._bg_next < len(seed_todo):
                seed = seed_todo[self._bg_next]
                self._bg_next += 1
                _write_all(in_w, struct.pack("!BI", 0, seed))
                in_flight[out_r] = (w_idx, "seed", seed)
            elif case_queue:
                payload = case_queue.pop()
                _write_all(in_w, struct.pack("!BI", 1, len(payload)) + payload)
                in_flight[out_r] = (w_idx, "cases", 0)

        busy = {w_idx for w_idx, _, _ in in_flight.values()}
        for w_idx in range(n_workers):
            if w_idx not in busy:
                dispatch(w_idx)

        total = 0
        errors: list[str] = []
        while in_flight:
            ready, _, _ = select.select(list(in_flight), [], [])
            for out_r in ready:
                w_idx, kind, seed = in_flight.pop(out_r)
                hdr = _read_exact(out_r, 4)
                if len(hdr) < 4:
                    if kind == "seed":
                        self._seed_results[seed] = (0, "worker exited unexpectedly")
                    else:
                        errors.append("worker exited unexpectedly")
                else:
                    (size,) = struct.unpack("!I", hdr)
                    msg_str = _read_exact(out_r, size).decode("utf-8", errors="replace")
                    if kind == "seed":
                        if msg_str.startswith("OK:"):
                            self._seed_results[seed] = (int(msg_str[3:]), "")
                        else:
                            self._seed_results[seed] = (0, msg_str)
                    else:
                        if msg_str.startswith("OK:"):
                            total += int(msg_str[3:])
                        else:
                            errors.append(msg_str)
                dispatch(w_idx)
        if errors:
            raise AssertionError("; ".join(errors))
        return total

    def _collect(self) -> int:
        import struct

        total = 0
        errors: list[str] = []
        for _, _, out_r in self.workers:
            hdr = _read_exact(out_r, 4)
            if len(hdr) < 4:
                errors.append("worker exited unexpectedly")
                continue
            (size,) = struct.unpack("!I", hdr)
            msg_str = _read_exact(out_r, size).decode("utf-8", errors="replace")
            if msg_str.startswith("OK:"):
                total += int(msg_str[3:])
            else:
                errors.append(msg_str)
        if errors:
            raise AssertionError("; ".join(errors))
        return total

    def close(self) -> None:
        import os

        for _, in_w, _ in self.workers:
            os.close(in_w)
        for pid, _, out_r in self.workers:
            os.close(out_r)
            os.waitpid(pid, 0)
        self.workers.clear()


@pytest.fixture(scope="module")
def _card_seed_pool(request):
    import os

    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers <= 1 or not hasattr(os, "fork") or os.environ.get("PYTEST_XDIST_WORKER"):
        yield None
        return
    pool = _CardSeedPool(n_workers)
    selected_seeds = [
        item.callspec.params["seed"]
        for item in request.session.items
        if item.originalname == "test_random_contexts_agree"
        and hasattr(item, "callspec")
        and "seed" in item.callspec.params
    ]
    if len(selected_seeds) > 1:
        # Run seeds asynchronously so they overlap with `real_content` loading and
        # `CardinalTables(c, c)` construction in `test_real_content_profiles_agree`.
        pool.start_seeds(selected_seeds)
    try:
        yield pool
    finally:
        pool.finish_seeds()
        pool.close()


@pytest.mark.integration
def test_real_content_profiles_agree(monkeypatch, _card_seed_pool, real_content):
    """Every hypothesis context that the content's validation and the site's cardinal tables
    deduce from."""
    from topology_by_example.content import prefetch_space_rows
    from topology_by_example.site.cardinals import CardinalTables

    c = real_content
    prefetch_space_rows(c, c.spaces)
    contexts: dict[tuple, None] = {}
    profile = cf.profile

    def recording(facts, direct=()):
        contexts[facts, direct] = None
        return profile(facts, direct)

    monkeypatch.setattr(cf, "profile", recording)
    for sid, items in cf.read_computations(c).items():
        recording(cf.premises(c, sid), items)
    tables = CardinalTables(c, c)
    assert len(contexts) > 300
    assert all(isinstance(p.order, cf.NativeOrder) for p in tables.profiles.values())
    # (one context in three: the reference takes the time, and the random contexts above and
    # the documented ones compare every one)
    cases = [
        (facts, direct, k % 24 == 0)
        for k, (facts, direct) in enumerate(contexts)
        if k % 3 == 0
    ]
    got = _card_seed_pool.run_cases(cases) if _card_seed_pool is not None else _fork_agree(cases)
    assert got == len(cases)


@pytest.mark.parametrize("seed", range(8))
def test_random_contexts_agree(seed, _card_seed_pool):
    # (pickling is compared on one context in four, 300 in all, and on every documented one: a
    # round trip makes the native paths twice more, which costs more than the reference does)
    if _card_seed_pool is not None:
        consistent = _card_seed_pool.run_seed(seed)
    else:
        rng = random.Random(seed)
        cases = [(*_random_context(rng), k % 4 == 0) for k in range(150)]
        consistent = _fork_agree(cases)
    assert 10 < consistent < 150


def test_base_order_agrees():
    """With no premise edge beyond the size's floor, the closure extends the base order."""
    native = cf.deduce(frozenset())
    base = cf._base_order()
    paths = list(native.order.paths.items())
    assert paths[:len(base.paths)] == list(base.paths.items())
    assert cf._calculus().n_symbols == len(cf.SYMBOLS)
