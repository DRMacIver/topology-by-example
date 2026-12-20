"""Connected witnesses obtained by applying unary operators to doubled sums.

The old unmarked witnesses are disconnected doubles. A marked witness
can be connected only if the marker alone supplies every required change
(FiniteSumMarker.realise_with_hfpp). Charge one possible collision per
eligible marker, including in the group refinements. Connected witnesses
without HFPP are automatically disjoint from both classes.
"""

from __future__ import annotations

from dataclasses import dataclass

from .finite_sums import EMPTY, HFPP

CONNECTED = "connected"
HYPER = "hyperconnected"
PATH = "path-connected"
H1 = "trivial-first-homology"
POLES = "two-pole-extension"


@dataclass(frozen=True)
class Image:
    """All coordinates copied through the construction and its distinguishing signs."""

    name: str
    copied: tuple[str, ...]
    signs: dict[str, bool]


def _transfer(engine, name, given, require, props):
    """Check each implication with private auxiliary variables for this operator."""
    if name not in engine.operators:
        return None
    op = engine.operators[name]
    source = engine.content.operators[name]
    if op.arity != 1 or source.stub or not source.lean:
        return None
    th = engine.theory
    solver = engine._solver(name)
    assumptions = [th.lit(p, value) for p, value in given.items()]

    def possible(*lits):
        return solver.solve(assumptions=assumptions + list(lits))

    if not possible():
        raise ValueError(f"inconsistent input to {name}")
    if any(possible(-op.lit_for("result", th.var[p], v)) for p, v in require.items()):
        return None
    copied = []
    for p in props:
        x = th.var[p]
        y = op.var_for("result", x)
        if all(possible(d*x) and not possible(d*x, -d*y) for d in (1, -1)):
            copied.append(p)
    return tuple(copied)


def connected_images(engine, target, laws):
    """Separate four connected images by HFPP, hyperconnectedness and H₁.

    Only separators observed in the target can distinguish profiles. Doubles
    of nonempty sums are disconnected and fail HFPP by interchange of copies.
    """
    if not {CONNECTED, HFPP} <= set(target) or not getattr(engine, "operators", None):
        return
    given = {EMPTY: False, CONNECTED: False, HFPP: False}
    if HYPER in target:
        for name, hyper in (("open-extension", False), ("closed-extension", True)):
            signs = {CONNECTED: True, HFPP: True, HYPER: hyper}
            copied = _transfer(engine, name, given, signs, laws)
            if copied:
                yield Image(name, copied, signs)
    if H1 in target and PATH in engine.theory.var:
        first = {CONNECTED: True, HFPP: False, H1: False}
        intermediate = {**first, PATH: True, EMPTY: False}
        copied = _transfer(engine, POLES, given, intermediate, laws)
        if copied:
            yield Image(POLES, copied, first)
            second = {**first, H1: True}
            twice = _transfer(engine, POLES, intermediate, second, copied)
            if twice:
                yield Image(POLES + " twice", twice, second)


def project(rows, laws, image):
    """Project before compaction. Unknown values must stay unknown."""
    columns = tuple(laws)
    indices = tuple(columns.index(p) for p in image.copied)
    return {"".join(row[i] for i in indices) for row in rows}


def extra_profiles(images, counts, marker_cap):
    """Deduct the marker budget once across all positive images."""
    positive = negative = 0
    for image, count in zip(images, counts, strict=True):
        if image.signs[HFPP]:
            positive += count
        else:
            negative += count
    return negative + max(0, positive - marker_cap)
