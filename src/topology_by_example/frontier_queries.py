"""Whole catalogue statements in the small language of the frontier.

A partial match must never suffice to establish a witness.
"""
from __future__ import annotations

from collections import defaultdict
from dataclasses import dataclass
from functools import lru_cache
import re
from typing import Iterable

from .content import CONTENT_DIR, Content, Literal, split_front_matter
from .lean_index import _strip_comments_preserve_lines

_EXISTS = re.compile(r"∃\s*\(X\s*:\s*Type\)\s*\(_\s*:\s*TopologicalSpace\s+X\)\s*,")
_FORALL = re.compile(r"∀\s*\(X\s*:\s*Type\)\s*\[TopologicalSpace\s+X\]\s*,")
_OPEN = {"(": ")", "[": "]", "{": "}", "⟨": "⟩"}


def _normal(text: str) -> str:
    # Keep token boundaries (CompactSpaceX is a different identifier).
    text = re.sub(r"(?<![\w.])(?:TopologyByExample|TopologicalSpace)\.", "", text)
    return " ".join(text.split())


def _split(text: str, separator: str) -> list[str]:
    """Split outside brackets. Fail closed on mismatched or empty pieces."""
    parts, stack = [], []
    start = 0
    for i, ch in enumerate(text):
        if ch in _OPEN:
            stack.append(_OPEN[ch])
        elif ch in _OPEN.values():
            if not stack or stack.pop() != ch:
                return []
        elif not stack and ch == separator:
            parts.append(text[start:i].strip())
            start = i + 1
    parts.append(text[start:].strip())
    return [] if stack or not all(parts) else parts


def _unwrap(text: str) -> str:
    while text.startswith("(") and text.endswith(")") and _split(text[1:-1], ""):
        text = text[1:-1].strip()
    return text


@dataclass(frozen=True)
class FrontierQuery:
    """Literals describe a potential witness, or a counterexample to a universal."""

    form: str
    literals: tuple[Literal, ...]
    space: str | None = None


class FrontierParser:
    """Index the Lean spellings once for a whole discovery run."""

    def __init__(self, predicates: Iterable[tuple[str, str]], spaces: Iterable[tuple[str, str]] = ()):
        props = defaultdict(set)
        types = defaultdict(set)
        for pid, expression in predicates:
            props[_normal(expression)].add(pid)
            if pid == 'cardinality-at-most-c':
                # Definitional abbreviation in the early compact Hausdorff triples.
                props['CardinalityAtMostContinuum X'].add(pid)
        for sid, expression in spaces:
            types[_normal(expression)].add(sid)
        self.props = {s: next(iter(v)) for s, v in props.items() if len(v) == 1}
        self.spaces = {s: next(iter(v)) for s, v in types.items() if len(v) == 1}

    @classmethod
    def from_content(cls, content: Content) -> FrontierParser:
        return cls(
            ((p.id, p.lean) for p in content.properties.values() if p.lean),
            ((s.id, s.lean["type"]) for s in content.spaces.values() if s.lean and s.lean.get("type")),
        )

    def _atom(self, text: str) -> Literal | None:
        term = _unwrap(_normal(text))
        positive = True
        while term.startswith("¬"):
            inner = _unwrap(term[1:].strip())
            if inner not in self.props and term in self.props:
                break  # For example, second-category is itself a negated predicate.
            term = inner
            positive = not positive
        if term in self.props:
            return self.props[term], positive
        return None

    def parse(self, source: str) -> FrontierQuery | None:
        code, _, _ = _strip_comments_preserve_lines(source)
        expr = _unwrap(re.sub(r"^def\s+[\w'.]+\s*:\s*Prop\s*:=\s*", "", code.strip()))
        exists, universal = _EXISTS.match(expr), _FORALL.match(expr)
        binder = exists or universal
        if not binder:
            words = expr.split(None, 1)
            if len(words) != 2:
                return None
            atom = self._atom(words[0] + " X")
            sid = self.spaces.get(_normal(words[1]))
            return FrontierQuery("named", (atom,), sid) if atom and sid else None
        body = expr[binder.end():].strip()
        # A single quantified property can itself contain a conjunction.
        if exists and (atom := self._atom(body)):
            return FrontierQuery("existential", (atom,))
        body = _unwrap(body)
        parts = _split(body, "∧" if exists else "→")
        if not parts or (universal and len(parts) < 2):
            return None
        required = {}
        for i, part in enumerate(parts):
            atom = self._atom(part)
            if atom is None:
                return None
            pid, sign = atom
            if universal and i == len(parts) - 1:
                sign = not sign
            if required.setdefault(pid, sign) != sign:
                return None
        return FrontierQuery("existential" if exists else "universal", tuple(required.items()))


@lru_cache(maxsize=1)
def _default_parser() -> FrontierParser:
    """Support single-expression queries without loading spaces or studies."""
    def predicates():
        for path in (CONTENT_DIR / "properties").glob("*.md"):
            meta, _ = split_front_matter(path.read_text(encoding="utf-8"))
            if meta.get("lean"):
                yield path.stem, meta["lean"]
    return FrontierParser(predicates())


def parse_frontier_literals(lean_source: str) -> tuple[Literal, ...]:
    """Return a complete existential profile or () for an unsupported statement."""
    query = _default_parser().parse(lean_source)
    return query.literals if query and query.form == "existential" else ()
