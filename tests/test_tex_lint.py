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


def parses(latex: str) -> bool:
    try:
        return "<merror" not in convert(latex)
    except Exception:  # the parser raises a variety of exception types
        return False


class Formulas:
    """Random formulas in and around the acceptor's grammar."""

    def __init__(self, seed: int) -> None:
        self.rng = random.Random(seed)
        self.symbols, self.one, self.two, self.marks, self.script_marks = _query.plain_tex_tables()

    def argument(self, depth: int, digit: bool) -> str:
        rng = self.rng
        q = rng.random()
        if q < 0.25:
            return " " + rng.choice(LETTERS)
        if q < 0.4 and digit:
            return rng.choice(["", " "]) + rng.choice(DIGITS)
        return rng.choice(["", " "]) + "{" + self.sequence(depth + 1) + "}"

    def atom(self, depth: int) -> str:
        rng = self.rng
        r = rng.random()
        if r < 0.25:
            return rng.choice(LETTERS)
        if r < 0.35:
            return rng.choice(DIGITS)
        if r < 0.47:
            return rng.choice(self.marks)
        if r < 0.70:
            return "\\" + rng.choice(self.symbols) + rng.choice(["", " "])
        if r < 0.74:
            return rng.choice(["\\{", "\\}", "\\,", "\\;", "\\!", "\\|", "\\ "])
        if depth > 3:
            return rng.choice(LETTERS)
        if r < 0.84:
            return "{" + self.sequence(depth + 1) + "}"
        if r < 0.92:
            return "\\" + rng.choice(self.one) + self.argument(depth, False)
        if r < 0.95:
            return "\\" + rng.choice(self.two) + self.argument(depth, True) + self.argument(depth, True)
        if r < 0.975:
            return "\\operatorname{" + "".join(rng.choice(LETTERS) for _ in range(rng.randint(1, 4))) + "}"
        return "\\text{" + "".join(rng.choice("ab 1,.-") for _ in range(rng.randint(1, 6))) + "}"

    def script(self, depth: int) -> str:
        rng = self.rng
        r = rng.random()
        if r < 0.3:
            return rng.choice(LETTERS)
        if r < 0.45:
            return rng.choice(DIGITS)
        if r < 0.55:
            return rng.choice(self.script_marks)
        if r < 0.75:
            return "\\" + rng.choice(self.symbols) + rng.choice(["", " "])
        return "{" + self.sequence(depth + 1) + "}"

    def sequence(self, depth: int = 0) -> str:
        rng = self.rng
        out = []
        for _ in range(rng.randint(1, 5 if depth else 8)):
            s = self.atom(depth)
            r = rng.random()
            gap = rng.choice(["", " "])
            if r < 0.2:
                s += gap + "_" + gap + self.script(depth)
            elif r < 0.35:
                s += "^" + self.script(depth)
            elif r < 0.45:
                s += "_" + self.script(depth) + "^" + self.script(depth)
            elif r < 0.5:
                s += "^" + self.script(depth) + "_" + self.script(depth)
            out.append(s + rng.choice(["", "", " "]))
        return "".join(out)


def test_accepts_the_usual_formulas():
    for latex in ("X", "x_1^2", r"\omega_1", r"2^{\mathfrak c}", r"\{x \in X : f(x) = 0\}", r"\mathbb N^2",
                  r"\overline{A} \subseteq \bigcup_{n \in \omega} U_n", r"\tfrac12", r"\operatorname{cl}(A)"):
        assert _query.plain_tex(latex), latex
        assert parses(latex), latex


def test_refuses_what_the_parser_refuses():
    for latex in ("x_1_2", "x^1^2", "x_", "{", "}", r"\left( x", r"\frac{1}", r"x _ 12_3", r"\begin{cases} a"):
        assert not _query.plain_tex(latex), latex


def _fork_check_formulas(items: list[str], *, max_workers: int = 4) -> None:
    """Verify ``parses(latex)`` across forked workers when running serially on POSIX."""
    import os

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
    chunks = [items[i::n_workers] for i in range(n_workers)]
    children: list[tuple[int, int]] = []
    for chunk in chunks:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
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


@pytest.mark.parametrize("seed", range(4))
def test_parser_takes_random_accepted_formulas(seed):
    formulas = Formulas(seed)
    accepted: list[str] = []
    for _ in range(2500):
        latex = formulas.sequence()
        if _query.plain_tex(latex):
            accepted.append(latex)
    assert len(accepted) > 800  # (the random formulas are mostly of the grammar)
    _fork_check_formulas(accepted)


@pytest.mark.integration
def test_parser_takes_accepted_real_formulas_and_their_mutations(real_content):
    from topology_by_example.content import iter_records
    from topology_by_example.site.render import SiteError, extract_math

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
    assert len(real) > 5000
    plain = [f for f in real if _query.plain_tex(f)]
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
    _fork_check_formulas(to_check)
