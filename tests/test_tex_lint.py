"""The native acceptor of plain formulas (``tbe_kernels::texlint``, through ``_query``) against
the parser the TeX lint otherwise asks: whatever the acceptor takes, the parser takes."""

from __future__ import annotations

import random

import pytest
from latex2mathml.converter import convert

from topology_by_example import _query

pytestmark = pytest.mark.skipif(not hasattr(_query, "plain_tex"), reason="needs the native module")

LETTERS = "abcxyzABXYnmk"
DIGITS = "0123456789"
_EMPTY_SPACE = ("", " ")
_SPACES = ("", "", " ")
_ESCAPED = ("\\{", "\\}", "\\,", "\\;", "\\!", "\\|", "\\ ")
_TEXT_CHARS = "ab 1,.-"


def parses(latex: str) -> bool:
    try:
        return "<merror" not in convert(latex)
    except Exception:  # the parser raises a variety of exception types
        return False


class Formulas:
    """Random formulas in and around the acceptor's grammar."""

    def __init__(self, seed: int) -> None:
        self.rng = random.Random(seed)
        self._random = self.rng.random
        self._choice = self.rng.choice
        self._randint = self.rng.randint
        self.symbols, self.one, self.two, self.marks, self.script_marks = _query.plain_tex_tables()

    def argument(self, depth: int, digit: bool) -> str:
        choice = self._choice
        q = self._random()
        if q < 0.25:
            return " " + choice(LETTERS)
        if q < 0.4 and digit:
            return choice(_EMPTY_SPACE) + choice(DIGITS)
        return choice(_EMPTY_SPACE) + "{" + self.sequence(depth + 1) + "}"

    def atom(self, depth: int) -> str:
        choice = self._choice
        r = self._random()
        if r < 0.25:
            return choice(LETTERS)
        if r < 0.35:
            return choice(DIGITS)
        if r < 0.47:
            return choice(self.marks)
        if r < 0.70:
            return "\\" + choice(self.symbols) + choice(_EMPTY_SPACE)
        if r < 0.74:
            return choice(_ESCAPED)
        if depth > 3:
            return choice(LETTERS)
        if r < 0.84:
            return "{" + self.sequence(depth + 1) + "}"
        if r < 0.92:
            return "\\" + choice(self.one) + self.argument(depth, False)
        if r < 0.95:
            return "\\" + choice(self.two) + self.argument(depth, True) + self.argument(depth, True)
        if r < 0.975:
            return "\\operatorname{" + "".join(choice(LETTERS) for _ in range(self._randint(1, 4))) + "}"
        return "\\text{" + "".join(choice(_TEXT_CHARS) for _ in range(self._randint(1, 6))) + "}"

    def script(self, depth: int) -> str:
        choice = self._choice
        r = self._random()
        if r < 0.3:
            return choice(LETTERS)
        if r < 0.45:
            return choice(DIGITS)
        if r < 0.55:
            return choice(self.script_marks)
        if r < 0.75:
            return "\\" + choice(self.symbols) + choice(_EMPTY_SPACE)
        return "{" + self.sequence(depth + 1) + "}"

    def sequence(self, depth: int = 0) -> str:
        choice = self._choice
        rand = self._random
        out = []
        append = out.append
        for _ in range(self._randint(1, 5 if depth else 8)):
            s = self.atom(depth)
            r = rand()
            gap = choice(_EMPTY_SPACE)
            if r < 0.2:
                s += gap + "_" + gap + self.script(depth)
            elif r < 0.35:
                s += "^" + self.script(depth)
            elif r < 0.45:
                s += "_" + self.script(depth) + "^" + self.script(depth)
            elif r < 0.5:
                s += "^" + self.script(depth) + "_" + self.script(depth)
            append(s + choice(_SPACES))
        return "".join(out)


def test_accepts_the_usual_formulas():
    for latex in ("X", "x_1^2", r"\omega_1", r"2^{\mathfrak c}", r"\{x \in X : f(x) = 0\}", r"\mathbb N^2",
                  r"\overline{A} \subseteq \bigcup_{n \in \omega} U_n", r"\tfrac12", r"\operatorname{cl}(A)"):
        assert _query.plain_tex(latex), latex
        assert parses(latex), latex


def test_refuses_what_the_parser_refuses():
    for latex in ("x_1_2", "x^1^2", "x_", "{", "}", r"\left( x", r"\frac{1}", r"x _ 12_3", r"\begin{cases} a"):
        assert not _query.plain_tex(latex), latex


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


class _TexPool:
    """Module-scoped persistent forked workers so repeated checks pay fork cost once."""

    def __init__(self, n_workers: int) -> None:
        import gc
        import os
        import pickle
        import struct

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
                        seen_ok: set[str] = set()
                        while True:
                            hdr = _read_exact(in_r, 5)
                            if len(hdr) < 5:
                                break
                            tag, size = struct.unpack("!BI", hdr)
                            err = b""
                            count = 0
                            try:
                                if tag == 0:
                                    payload = _read_exact(in_r, size)
                                    if len(payload) < size:
                                        break
                                    items = pickle.loads(payload)
                                    for latex in items:
                                        if latex not in seen_ok:
                                            assert parses(latex), latex
                                            seen_ok.add(latex)
                                    count = len(items)
                                else:
                                    formulas = Formulas(size)
                                    for _ in range(2500):
                                        latex = formulas.sequence()
                                        if _query.plain_tex(latex):
                                            if latex not in seen_ok:
                                                assert parses(latex), latex
                                                seen_ok.add(latex)
                                            count += 1
                            except BaseException as exc:
                                err = f"{type(exc).__name__}: {exc}".encode("utf-8", errors="replace")
                            _write_all(out_w, struct.pack("!II", count, len(err)) + err)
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
            _write_all(in_w, struct.pack("!BI", 1, seed))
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
                hdr = _read_exact(out_r, 8)
                if len(hdr) < 8:
                    self._seed_results[seed] = (0, "worker exited unexpectedly")
                else:
                    count, size = struct.unpack("!II", hdr)
                    err = _read_exact(out_r, size).decode("utf-8", errors="replace") if size else ""
                    self._seed_results[seed] = (count, err)
                if self._bg_next < len(todo):
                    next_seed = todo[self._bg_next]
                    self._bg_next += 1
                    _, in_w, next_out_r = self.workers[w_idx]
                    _write_all(in_w, struct.pack("!BI", 1, next_seed))
                    self._bg_in_flight[next_out_r] = (w_idx, next_seed)
        self._bg_seeds = None

    def check(self, items: list[str]) -> None:
        import pickle
        import select
        import struct

        # Stream formula chunks into workers as soon as each worker finishes its background seed
        # so zero cores sit idle at a seed/real-formula barrier.
        n_workers = len(self.workers)
        n_chunks = max(n_workers * 2, 8)
        work_queue = [
            pickle.dumps(items[i::n_chunks], protocol=pickle.HIGHEST_PROTOCOL)
            for i in range(n_chunks)
            if i < len(items)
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
                _write_all(in_w, struct.pack("!BI", 1, seed))
                in_flight[out_r] = (w_idx, "seed", seed)
            elif work_queue:
                payload = work_queue.pop()
                _write_all(in_w, struct.pack("!BI", 0, len(payload)) + payload)
                in_flight[out_r] = (w_idx, "check", 0)

        busy = {w_idx for w_idx, _, _ in in_flight.values()}
        for w_idx in range(n_workers):
            if w_idx not in busy:
                dispatch(w_idx)

        errors: list[str] = []
        while in_flight:
            ready, _, _ = select.select(list(in_flight), [], [])
            for out_r in ready:
                w_idx, kind, seed = in_flight.pop(out_r)
                hdr = _read_exact(out_r, 8)
                if len(hdr) < 8:
                    if kind == "seed":
                        self._seed_results[seed] = (0, "worker exited unexpectedly")
                    else:
                        errors.append("worker exited unexpectedly")
                else:
                    count, size = struct.unpack("!II", hdr)
                    err = _read_exact(out_r, size).decode("utf-8", errors="replace") if size else ""
                    if kind == "seed":
                        self._seed_results[seed] = (count, err)
                    elif err:
                        errors.append(err)
                dispatch(w_idx)
        if errors:
            raise AssertionError("; ".join(errors))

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

    def _collect(self) -> int:
        import struct

        total = 0
        errors: list[str] = []
        for _, _, out_r in self.workers:
            hdr = _read_exact(out_r, 8)
            if len(hdr) < 8:
                errors.append("worker exited unexpectedly")
                continue
            count, size = struct.unpack("!II", hdr)
            total += count
            if size:
                errors.append(_read_exact(out_r, size).decode("utf-8", errors="replace"))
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
def _tex_pool(request):
    import os

    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers <= 1 or not hasattr(os, "fork") or os.environ.get("PYTEST_XDIST_WORKER"):
        yield None
        return
    pool = _TexPool(n_workers)
    selected_seeds = [
        item.callspec.params["seed"]
        for item in request.session.items
        if item.originalname == "test_parser_takes_random_accepted_formulas"
        and hasattr(item, "callspec")
        and "seed" in item.callspec.params
    ]
    if len(selected_seeds) > 1:
        pool.start_seeds(selected_seeds)
    try:
        yield pool
    finally:
        pool.finish_seeds()
        pool.close()


def _fork_check_formulas(items: list[str], *, max_workers: int = 4, pool: _TexPool | None = None) -> None:
    """Verify ``parses(latex)`` across forked workers when running serially on POSIX."""
    import os

    if pool is not None and len(items) >= len(pool.workers) * 64:
        pool.check(items)
        return
    n_workers = min(max_workers, os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or len(items) < n_workers * 64
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
    ):
        for latex in items:
            assert parses(latex), latex
        return
    import gc

    chunks = [items[i::n_workers] for i in range(n_workers)]
    children: list[tuple[int, int]] = []
    gc.freeze()
    try:
        for chunk in chunks:
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                gc.disable()
                os.close(r_fd)
                err = ""
                try:
                    for latex in chunk:
                        assert parses(latex), latex
                except BaseException as exc:
                    err = f"{type(exc).__name__}: {exc}"
                try:
                    if err:
                        os.write(w_fd, err.encode("utf-8", errors="replace"))
                finally:
                    os.close(w_fd)
                    os._exit(1 if err else 0)
            os.close(w_fd)
            children.append((pid, r_fd))
        errors: list[str] = []
        for pid, r_fd in children:
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            if status != 0:
                msg = b"".join(parts).decode("utf-8", errors="replace")
                errors.append(msg or f"worker exited with status {status}")
        if errors:
            raise AssertionError("; ".join(errors))
    finally:
        gc.unfreeze()


@pytest.mark.integration
def test_parser_takes_accepted_real_formulas_and_their_mutations(real_content, _tex_pool):
    from topology_by_example.content import iter_records
    from topology_by_example.site.render import SiteError, extract_math

    if hasattr(_query, "extract_real_formulas"):
        bodies = [
            body
            for rec in iter_records(real_content)
            if (body := getattr(rec, "body", "")) and "$" in body
        ]
        real, plain = _query.extract_real_formulas(bodies)
    else:
        formulas: set[str] = set()
        for rec in iter_records(real_content):
            body = getattr(rec, "body", "")
            if not body or "$" not in body:
                continue
            try:
                formulas.update(latex for latex, _ in extract_math(body, "test")[1])
            except SiteError:
                continue
        real = sorted(formulas)
        plain = [f for f in real if _query.plain_tex(f)]
    assert len(real) > 5000
    assert len(plain) > 0.9 * len(real)  # the acceptor spares the parser most of the formulas
    rng = random.Random(0)
    to_check = list(rng.sample(plain, 4000))
    pieces = ["_", "^", "{", "}", "\\", "'", " ", "x", "1", "\\in", "(", "_x", "^2", "12"]
    taken = 0
    for _ in range(12000):
        f = rng.choice(real)
        k = rng.randrange(len(f) + 1)
        mutated = f[:k] + rng.choice(pieces) + f[k if rng.random() < 0.5 else min(len(f), k + 1):]
        if _query.plain_tex(mutated):
            taken += 1
            to_check.append(mutated)
    assert taken > 1000
    _fork_check_formulas(list(dict.fromkeys(to_check)), pool=_tex_pool)


@pytest.mark.parametrize("seed", range(4))
def test_parser_takes_random_accepted_formulas(seed, _tex_pool):
    if _tex_pool is not None:
        n_accepted = _tex_pool.run_seed(seed)
        assert n_accepted > 800
        return
    formulas = Formulas(seed)
    accepted: list[str] = []
    for _ in range(2500):
        latex = formulas.sequence()
        if _query.plain_tex(latex):
            accepted.append(latex)
    assert len(accepted) > 800  # (the random formulas are mostly of the grammar)
    _fork_check_formulas(accepted, pool=_tex_pool)
