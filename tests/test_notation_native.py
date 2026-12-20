"""The native renderer of the catalogue's informal notation agrees with the Python one."""

from __future__ import annotations

import json
import random
from pathlib import Path

import pytest

from topology_by_example.site import render

ROOT = Path(__file__).resolve().parents[1]
PIECES = ["http://", "https://", "omega", "aleph_0", "a_b", "foo.bar", "x_{", "^(", "|->", "<=", "snake_case",
          "Pi", "_", "^", "`", ".", " ", *"_^`{}()|.-+−*'<=>!&\"abxAB01 \t\nαω₀é²Ⅷ\u00a0"]

pytestmark = pytest.mark.skipif(render._NATIVE_NOTATION is None, reason="no native notation renderer")


def _same(text: str) -> None:
    assert render._notation_html(text) == render._notation(text, html=True), text


def test_examples() -> None:
    assert render._notation_html("2^{aleph_0} <= omega_1") == "2<sup>ℵ<sub>0</sub></sup> ≤ ω<sub>1</sub>"
    for text in ["", "`C_p(X)` & x_(a)", "Foo.bar_baz and snake_case_name", "a_b_cD", "x^|A| y_-1 z^*",
                 "see https://example.org/a_b^c <tag>", "e(X^2) != omega^omega", "_a ^b x _c"]:
        _same(text)


def _strings(node):
    if isinstance(node, str):
        yield node
    elif isinstance(node, dict):
        for value in node.values():
            yield from _strings(value)
    elif isinstance(node, list):
        for value in node:
            yield from _strings(value)


def test_catalogue_strings_and_mutations() -> None:
    catalogue = json.loads((ROOT / "notes/open-problems-survey/catalogue.json").read_text(encoding="utf-8"))
    real = sorted(set(_strings(catalogue)))
    rng = random.Random(0)
    for text in rng.sample(real, min(len(real), 6000)):
        _same(text)
        start = rng.randrange(len(text) + 1)
        chars = list(text[start:start + rng.randrange(5, 60)])
        for _ in range(rng.randrange(1, 6)):
            at = rng.randrange(len(chars) + 1)
            if rng.random() < 0.7:
                chars[at:at] = rng.choice(PIECES)
            elif chars:
                del chars[min(at, len(chars) - 1)]
        _same("".join(chars))
        _same("".join(rng.choice(PIECES) for _ in range(rng.randrange(1, 14))))
