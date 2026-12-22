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
    import os

    from topology_by_example.open_problems import read_catalogue_json

    catalogue = read_catalogue_json(ROOT / "notes/open-problems-survey/catalogue.json")
    real = sorted(set(_strings(catalogue)))
    rng = random.Random(0)
    samples: list[str] = []
    for text in rng.sample(real, min(len(real), 6000)):
        samples.append(text)
        start = rng.randrange(len(text) + 1)
        chars = list(text[start:start + rng.randrange(5, 60)])
        for _ in range(rng.randrange(1, 6)):
            at = rng.randrange(len(chars) + 1)
            if rng.random() < 0.7:
                chars[at:at] = rng.choice(PIECES)
            elif chars:
                del chars[min(at, len(chars) - 1)]
        samples.append("".join(chars))
        samples.append("".join(rng.choice(PIECES) for _ in range(rng.randrange(1, 14))))
    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers > 1 and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
        children: list[tuple[int, int]] = []
        for idx in range(n_workers):
            chunk = samples[idx::n_workers]
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                os.close(r_fd)
                err = ""
                try:
                    for text in chunk:
                        _same(text)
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
        return
    for text in samples:
        _same(text)
