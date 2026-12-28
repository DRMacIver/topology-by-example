"""The site build's Rust kernels against their Python references: the Lean highlighter's fast
path (``_query.LeanHighlighter`` against ``lean_pages.highlight``), the Markdown subset
(``_query.markdown`` against Python-Markdown) and the near-rows search behind
``Site.similar_spaces`` (``_query.near_rows``). The real pages are compared in
``tests/test_site_data.py`` (``test_native_pages_match_python``)."""

from __future__ import annotations

import itertools
import random
import re

import markdown
import pytest

from topology_by_example import _query
from topology_by_example.site import lean_pages
from topology_by_example.site.lean_pages import FAST_OPS, _FAST_ERR_KWS, _FAST_WORD_KWS, fragment, highlight

DECLS = {
    "Foo.bar": "lean/Foo.html#Foo.bar", "Foo": "lean/Foo.html#Foo", "baz'": "lean/B.html#baz'",
    "Top.X.y": "lean/T.html#Top.X.y", "Top.z": "lean/T.html#Top.z", "α₁": "lean/G.html#%CE%B1%E2%82%81",
    "a&b": 'lean/odd.html#"q"', "?x:": "lean/Q.html#x",
}
MATHLIB = {"IsOpen": "https://example.org/Mathlib/Topology/Basic.lean", "Top.Mathlib": "https://example.org/M&N.lean"}


def resolver(root: str):
    def resolve(ident: str, namespace: str, opens: tuple[str, ...]) -> str | None:
        if ident.startswith("_root_."):
            cands = [ident[len("_root_."):]]
        else:
            ns = namespace.split(".") if namespace else []
            cands = [".".join(ns[:k] + [ident]) for k in range(len(ns), 0, -1)]
            cands += [f"{o}.{ident}" for o in reversed(opens)] + [ident]
        for x in cands:
            if x in DECLS:
                return root + DECLS[x]
        for x in cands:
            if x in MATHLIB:
                return MATHLIB[x]
        return None

    return resolve


@pytest.fixture(scope="module")
def native():
    return _query.LeanHighlighter(sorted(_FAST_WORD_KWS), sorted(_FAST_ERR_KWS), list(FAST_OPS), DECLS, MATHLIB)


_RESOLVER_CACHE: dict[str, Any] = {}


def _cached_resolver(root: str):
    fn = _RESOLVER_CACHE.get(root)
    if fn is None:
        fn = _RESOLVER_CACHE[root] = resolver(root)
    return fn


def check(native, code: str, root: str = "../", namespace: str = "", opens: tuple[str, ...] = (),
          self_href: str | None = None) -> bool:
    """The native fast path agrees with Python's (or hands the code back where Python's falls back
    to Pygments); returns whether it handled the code."""
    got = native.highlight(code, root, namespace, list(opens), self_href)
    if got is None:
        return False
    assert got == str(highlight(code, _cached_resolver(root), namespace, opens, self_href)), code
    return True


@pytest.mark.parametrize("code", [
    "theorem foo (x : Foo) : Foo.bar x = baz' := by\n  simp [Foo.bar]\n  exact rfl",
    "def f := fun x ↦ x.1 + 2.5e-3 * 0.5 + 3. + 17 -- a comment & <tag>\n",
    "example : ∀ ε > 0, ∃ δ, |x| < δ → x ≠ 0 ∧ ¬ True ∨ a ⁻¹ ≤ b ⦃y⦄ ⟨a, b⟩ ⌞c⌟ x ▸ h",
    "open Top in\nlemma z' : Top.z = X.y := sorry", "``Foo.bar `baz' `_x ``` `` ` `1",
    "(?x: Foo) ?a.b:c ?y' ?z:", "Foo.bar.baz.qux Foo.Mathlib IsOpen.inter _root_.Foo.bar",
    "a&&b || c->d <- e => f :: g ... h .. i ]' ]? ]! /\\ \\/ := == != <= >= ;; -. :> $ \\ ^ % !",
    "α₁ β' Γ ϊ ἀ ℝ 𝒜 x₀ xᵢ x' x! x? 𝖟", "fun' by' sorry' bya ifx Type* Sort u", "x.sorry y.fun",
    "t\r\nu\rv", "\n\n  x\n\n", "", "a\x1cb\x85c\u00a0d\u2003e", "x.0 x.12 a.1.2", "٣ x٣ ३.५",
    "a#b", "@[simp] theorem t := rfl", "/- block -/ x", "\"str\"", "?x:.y", "a.?x:", "#check x",
])
@pytest.mark.parametrize("opens", [(), ("Top", "Foo")])
def test_snippets(native, code, opens):
    check(native, code, namespace="Top.X", opens=opens)
    check(native, code, root="", self_href="lean/Foo.html#Foo.bar")


def test_fallback_is_where_python_falls_back(native):
    for code in ["a#b", "?x:.y", "a.?x:", "fun' x", "/- never closed", '"never closed', '"a \\q b"',
                 "@[local instance] x", "@[a @[b]]", '\n"s"']:
        assert native.highlight(code, "", "", [], None) is None


@pytest.mark.parametrize("code", [
    "@[simp] theorem t := rfl", "/- block -/ x", '"s"', "/-- A doc /- not nested -/ theorem x := 1",
    "/- a /- nested -/ still - / -/ def y := 2\n", '"a \\"q\\" \\\\ \\n <b> & c" ++ "" x',
    "@[simp, to_additive (attr := simp) \"doc\"] lemma Foo.bar : x = y := by\n  simp -- c\n",
    "@[x] ]! @ [y] @[z]' -/ /--/ /---/", "/-\n-/\n\n", "a /- b -/\n",
])
def test_comments_strings_and_attributes_are_native(native, code):
    assert check(native, code, namespace="Top.X", opens=("Foo",))
    assert check(native, code, root="", self_href="lean/Foo.html#Foo.bar")


_PIECES = ["Foo", "Foo.bar", "bar", "baz'", "Top", "X", "y", "z", "α₁", "x₀", "_x", "theorem", "fun", "by",
           "sorry", "admit", "Type", "if", ".", "..", "...", ":", ":=", "->", "→", "-", "--", "/", "\\", "<",
           ">", "&", "'", "]", "[", "]'", "(", ")", "⁻", "⁻¹", "1", "2.", "3.5", "4e5", "1.5e+3", "e", "`", "``",
           "?", "?x", ":", "!", "#", "@", "\"", "/-", "-/", "/--", "@[", "\\\"", "\\n", "\\\\", "simp", "$", "%", "^", " ", " ", "  ", "\n", "\t", "\r",
           "\x0b", "\u00a0", "\u3000", "٣", "²", "Ⅻ", "é", "ﬁ", "𝔽", "λ", "Π", "Σ", "ω", "ℕ"]


@pytest.mark.parametrize("seed", range(10))
def test_random_token_soup(native, seed, _native_fuzz_pool):
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("token_soup", seed)
        return
    rnd = random.Random(seed)
    handled = 0
    for _ in range(400):
        code = "".join(rnd.choice(_PIECES) for _ in range(rnd.randint(0, 40)))
        ns = rnd.choice(["", "Top", "Top.X"])
        opens = tuple(rnd.sample(["Top", "Foo", "Top.X"], rnd.randint(0, 2)))
        handled += check(native, code, rnd.choice(["", "../", "../../"]), ns, opens,
                         rnd.choice([None, "../lean/Foo.html#Foo.bar"]))
    assert handled > 100


def test_lookup_resolves_as_python_does(native):
    """The names in the code that Pygments highlights are looked up natively too."""
    parts = sorted({x for name in (*DECLS, *MATHLIB) for x in name.split(".")} | {"_root_", "nope"})
    names = [".".join(t) for n in (1, 2, 3) for t in itertools.product(parts, repeat=n)]
    contexts = [(root, ns, opens) for root in ("", "../") for ns in ("", "Top", "Top.X", "Foo")
                for opens in ((), ("Top",), ("Foo", "Top"), ("Top", "Foo"), ("Top.X",))]
    linked = 0
    for k, name in enumerate(names):
        for root, ns, opens in contexts if name.count(".") < 2 else contexts[k % 7::7]:
            want = _cached_resolver(root)(name, ns, opens)
            assert native.lookup(name, root, ns, list(opens)) == want, (name, root, ns, opens)
            linked += want is not None
    assert linked > 100


def test_fragment_matches_python():
    from topology_by_example.site.lean_pages import fragment as py_fragment
    assert fragment is py_fragment
    for a in ["Foo.bar", "x'", "α₁", "a b/c?d#e", "~_-."]:
        assert lean_pages.fragment(a) == py_fragment(a)


@pytest.mark.parametrize("seed", range(5))
def test_near_rows_matches_brute_force(seed):
    rnd = random.Random(seed)
    width = rnd.randint(0, 12)
    rows = [None if rnd.random() < 0.1 else bytes(rnd.randint(0, 2) for _ in range(width))
            for _ in range(rnd.randint(0, 60))]
    for max_diff in range(0, 4):
        expected = [[(j, sum(x != y for x, y in zip(a, b))) for j, b in enumerate(rows)
                     if a is not None and b is not None and i != j and sum(x != y for x, y in zip(a, b)) <= max_diff]
                    for i, a in enumerate(rows)]
        assert _query.near_rows(rows, max_diff) == expected


_MD = {
    "plain": markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists"]),
    "core": markdown.Markdown(),
}


def check_markdown(text: str, shift: int = 0) -> bool:
    """The native Markdown agrees with Python-Markdown (with headings moved down ``shift``
    levels, as the body renderer moves them) or hands the text back; returns whether it handled
    it."""
    got = _query.markdown(text, shift)
    if got is None:
        return False
    for md in _MD.values():
        md.reset()
        want = md.convert(text)
        if shift:
            want = re.sub(r"<(/?)h([1-6])>", lambda m: f"<{m.group(1)}h{min(6, int(m.group(2)) + shift)}>", want)
        assert got == want, (text, shift)
    return True


@pytest.mark.parametrize("text", [
    "", "  \n ", "Hello `a < b` world.\n\n# Title #\nmore", "x\n#check y", "``a ` b`` `c", "a\n\n\n\nb",
    "#", "####### seven", "# a # b ##", "\n\n  lead\n   lines  \n\n", "`code\nover lines`", "`` ` ``",
    "a < b > c", "a <= b", "a <\nb", "x  y", "trailing  ", "@@TBXMATH0@@ and @@TBXMATH1@@",
    "*a*", "_a_", "a_b", "[x](y)", "a & b", "&amp;", "a\\b", "<b>x</b>", "`<div>`", "- a\n- b", "1. a",
    "a, b``é`<`````a b`\n\n\n`  \n", "`*a*`\n< `&`\n\n\n# \r\n``é```a b`##", "x <`<`@@TBXMATH0@@ y@z>",
    "<=` x `@@TBXMATH0@@\nℝ>", "> q", "---", "a\n===", "a | b", "a | b\n--|--\nc | d", "|a|\n|-|\n|b|", "a | b\nc | d", "x `a | b` y\n\n| z", "a|b\n - | :-: \n",
    "```\ncode\n```", "    indented", "a  \nb", "tab\there", "nbsp\u00a0x",
])
@pytest.mark.parametrize("shift", [0, 1, 3])
def test_markdown_snippets(text, shift):
    check_markdown(text, shift)


_MD_SAFE = ["word", "Word.", "a, b", " ", " ", "  ", "\n", "\n", "\n\n", "\n\n\n", "#", "##", "# ", "\n# ", "`",
            "``", "`x`", "`a b`", "` x `", "`<`", "`&`", "`*a*`", "<", ">", "<=", "< ", "(", ")", "!", "@@TBXMATH0@@",
            "é", "ℝ", "\r\n", "\r"]
_MD_RISKY = ["<a", "&", "*", "_", "-", "- ", "1. ", "=", "|", ">", "\\", "[", "]", "\t", "    ", "~~~", "  \n"]


@pytest.mark.parametrize("seed", range(10))
def test_markdown_random(seed, _native_fuzz_pool):
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("md_random", seed)
        return
    rnd = random.Random(seed)
    handled = 0
    for _ in range(300):
        text = "".join(rnd.choice(_MD_SAFE if rnd.random() < 0.95 else _MD_RISKY) for _ in range(rnd.randint(0, 30)))
        handled += check_markdown(text, rnd.choice([0, 0, 1, 2]))
    assert handled > 60


_MD_EMPHASIS = ["a", "b c", " ", " ", "*", "*", "**", "***", "_", "__", "a_b", "[", "]", "[x]", "`x`", "\n", "\n\n",
                ".", ",", "(", ")", ":", "!", "é", "@@TBXMATH0@@", "# ", "*a*", "**a**", "*a*,"]


@pytest.mark.parametrize("seed", range(20))
def test_markdown_random_emphasis(seed, _native_fuzz_pool):
    """Emphasis and brackets, densely: the native port's delimiter classification."""
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("md_emphasis", seed)
        return
    rnd = random.Random(seed)
    handled = 0
    for _ in range(500):
        text = "".join(rnd.choice(_MD_EMPHASIS) for _ in range(rnd.randint(0, 16)))
        handled += check_markdown(text, 0)
    assert handled > 100


_MD_LISTS = ["- ", "- ", "* ", "+ ", "-", "a", "b c", "`x`", "*e*", "\n", "\n", "\n\n", "  ", "    ", " ", "1. ", "# ", "> ",
             "@@TBXMATH0@@", "é", "- - ", "---", "[x]", ".", ":", "1. ", "2. ", "10. ", "1.", "٣. ", "*e*."]


@pytest.mark.parametrize("seed", range(20))
def test_markdown_random_lists(seed, _native_fuzz_pool):
    """Bulleted and numbered lists, densely: tight lists are in the native subset (a numbered one
    that starts at 1), the rest must be refused."""
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("md_lists", seed)
        return
    rnd = random.Random(seed)
    handled = 0
    for _ in range(500):
        text = "".join(rnd.choice(_MD_LISTS) for _ in range(rnd.randint(0, 14)))
        handled += check_markdown(text, rnd.choice([0, 1]))
    assert handled > 100


_MD_LINKS = ["a", "b c", " ", "[", "]", "(", ")", "[x](y.md)", "[x](y.md#f)", "[`c`](https://e.org/a_b)",
             "[a *b*](../z.md)", "[x](<y z>)", '[x](y "t")', "[x][y]", "![i](p.png)", "[x]( y.md )", "[a](b(c)d)",
             "*", "_", "`", "\n", "\n\n", "$x_1$", "<", "&", "é", "[x](#frag)", "[x]()", "[[x](y)](z)"]


#: the links the renderer of :func:`_linked` resolved for the body being rendered
_SEEN: list[str] = []
_LINK_RENDERER = None


def _link_renderer():
    """One renderer for every body, as a build has (making one sets up three Python-Markdown
    converters, which took most of the time of the six thousand bodies below)."""
    global _LINK_RENDERER
    if _LINK_RENDERER is None:
        from pathlib import Path
        from topology_by_example.site import render

        def content_url(rel: str):
            _SEEN.append(rel)
            return render.EXCLUDED if "z" in rel else "p/" + rel

        _LINK_RENDERER = render.Renderer(Path("/c"), Path("/"), content_url, lambda rel, root: root + "src/" + rel)
    return _LINK_RENDERER


def _linked(text: str, native: bool, shift: int):
    """The body renderer's HTML for ``text`` and the links it found that the build does not list,
    in order (those a build records for each body; the native conversion asks the resolver about
    any other target once for all the bodies of a directory)."""
    from pathlib import Path
    from topology_by_example.site import render

    renderer = _link_renderer()
    _SEEN.clear()
    old = render.NATIVE_MARKDOWN
    render.NATIVE_MARKDOWN = native
    try:
        return str(renderer.body(text, Path("/c/spaces/s.md"), "../", shift)), [x for x in _SEEN if "z" in x]
    except render.SiteError as e:
        return f"error: {e}", [x for x in _SEEN if "z" in x]
    finally:
        render.NATIVE_MARKDOWN = old


def _md_read_exact(fd: int, n: int) -> bytes:
    import os

    buf = bytearray()
    while len(buf) < n:
        chunk = os.read(fd, n - len(buf))
        if not chunk:
            return bytes(buf)
        buf.extend(chunk)
    return bytes(buf)


def _md_write_all(fd: int, data: bytes) -> None:
    import os

    view = memoryview(data)
    while view:
        written = os.write(fd, view)
        view = view[written:]


_FUZZ_KINDS = {
    "token_soup": 0,
    "md_random": 1,
    "md_emphasis": 2,
    "md_lists": 3,
    "md_links": 4,
    "extract_math": 5,
    "body_native": 6,
    "notation_text": 7,
}
_FUZZ_WEIGHT = {
    "notation_text": 330,
    "body_native": 120,
    "md_links": 106,
    "md_lists": 35,
    "md_emphasis": 31,
    "md_random": 27,
    "token_soup": 8,
    "extract_math": 3,
}
_TEST_TO_FUZZ_KIND = {
    "test_random_token_soup": "token_soup",
    "test_markdown_random": "md_random",
    "test_markdown_random_emphasis": "md_emphasis",
    "test_markdown_random_lists": "md_lists",
    "test_markdown_links_random": "md_links",
    "test_extract_math_random": "extract_math",
    "test_body_native_matches_python_parts": "body_native",
    "test_notation_text_matches_python": "notation_text",
}


def _run_fuzz_task(native_hl, kind_id: int, seed: int) -> None:
    if kind_id == 0:
        rnd = random.Random(seed)
        handled = 0
        for _ in range(400):
            code = "".join(rnd.choice(_PIECES) for _ in range(rnd.randint(0, 40)))
            ns = rnd.choice(["", "Top", "Top.X"])
            opens = tuple(rnd.sample(["Top", "Foo", "Top.X"], rnd.randint(0, 2)))
            handled += check(native_hl, code, rnd.choice(["", "../", "../../"]), ns, opens,
                             rnd.choice([None, "../lean/Foo.html#Foo.bar"]))
        assert handled > 100
    elif kind_id == 1:
        rnd = random.Random(seed)
        handled = 0
        for _ in range(300):
            text = "".join(rnd.choice(_MD_SAFE if rnd.random() < 0.95 else _MD_RISKY) for _ in range(rnd.randint(0, 30)))
            handled += check_markdown(text, rnd.choice([0, 0, 1, 2]))
        assert handled > 60
    elif kind_id == 2:
        rnd = random.Random(seed)
        handled = 0
        for _ in range(500):
            text = "".join(rnd.choice(_MD_EMPHASIS) for _ in range(rnd.randint(0, 16)))
            handled += check_markdown(text, 0)
        assert handled > 100
    elif kind_id == 3:
        rnd = random.Random(seed)
        handled = 0
        for _ in range(500):
            text = "".join(rnd.choice(_MD_LISTS) for _ in range(rnd.randint(0, 14)))
            handled += check_markdown(text, rnd.choice([0, 1]))
        assert handled > 100
    elif kind_id == 4:
        rnd = random.Random(seed)
        for _ in range(300):
            text = "".join(rnd.choice(_MD_LINKS) for _ in range(rnd.randint(0, 12)))
            shift = rnd.choice([0, 1])
            assert _linked(text, True, shift) == _linked(text, False, shift), text
    elif kind_id == 5:
        from topology_by_example.site import render

        def run(f, text):
            try:
                return f(text)
            except render.SiteError as e:
                return str(e)

        rnd = random.Random(seed)
        for _ in range(500):
            text = "".join(rnd.choice(_MATH) for _ in range(rnd.randint(0, 14)))
            want = run(lambda t: render._extract_math(t, "here"), text)
            got = run(lambda t: render._NATIVE_EXTRACT(t, "here", render.SiteError), text)
            assert got == want, text
    elif kind_id == 6:
        _run_body_native_matches_python_parts(use_fork=False)
    elif kind_id == 7:
        _run_notation_text_matches_python(use_fork=False)
    else:
        raise ValueError(f"unknown fuzz kind {kind_id}")


class _NativeFuzzPool:
    """Persistent 4-worker fork pool running all selected parametrized fuzz seeds concurrently."""

    def __init__(self, n_workers: int, native_hl) -> None:
        import os
        import struct

        _link_renderer()
        self.workers: list[tuple[int, int, int]] = []
        self._results: dict[tuple[str, int], str] = {}
        for _ in range(n_workers):
            in_r, in_w = os.pipe()
            out_r, out_w = os.pipe()
            pid = os.fork()
            if pid == 0:
                os.close(in_w)
                os.close(out_r)
                for _, p_in_w, p_out_r in self.workers:
                    os.close(p_in_w)
                    os.close(p_out_r)
                try:
                    while True:
                        hdr = _md_read_exact(in_r, 8)
                        if len(hdr) < 8:
                            break
                        kind_id, seed = struct.unpack("!II", hdr)
                        err = b""
                        try:
                            _run_fuzz_task(native_hl, kind_id, seed)
                        except BaseException as exc:
                            err = f"{type(exc).__name__}: {exc}".encode("utf-8", errors="replace")
                        _md_write_all(out_w, struct.pack("!I", len(err)) + err)
                finally:
                    os.close(in_r)
                    os.close(out_w)
                    os._exit(0)
            os.close(in_r)
            os.close(out_w)
            self.workers.append((pid, in_w, out_r))

    def run_batch(self, tasks: list[tuple[str, int]]) -> None:
        import select
        import struct

        pending = [t for t in tasks if t not in self._results]
        if not pending:
            return
        in_flight: dict[int, tuple[int, tuple[str, int]]] = {}
        next_idx = 0

        def dispatch(w_idx: int) -> None:
            nonlocal next_idx
            if next_idx >= len(pending):
                return
            task = pending[next_idx]
            next_idx += 1
            _, in_w, out_r = self.workers[w_idx]
            _md_write_all(in_w, struct.pack("!II", _FUZZ_KINDS[task[0]], task[1]))
            in_flight[out_r] = (w_idx, task)

        for w_idx in range(min(len(self.workers), len(pending))):
            dispatch(w_idx)

        while in_flight:
            ready, _, _ = select.select(list(in_flight), [], [])
            for out_r in ready:
                w_idx, task = in_flight.pop(out_r)
                hdr = _md_read_exact(out_r, 4)
                if len(hdr) < 4:
                    self._results[task] = "worker exited unexpectedly"
                    continue
                (size,) = struct.unpack("!I", hdr)
                err = _md_read_exact(out_r, size).decode("utf-8", errors="replace") if size else ""
                self._results[task] = err
                dispatch(w_idx)

    def run(self, kind: str, seed: int) -> None:
        key = (kind, seed)
        if key not in self._results:
            self.run_batch([key])
        err = self._results[key]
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
def _native_fuzz_pool(request, native):
    import os

    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers <= 1 or not hasattr(os, "fork") or os.environ.get("PYTEST_XDIST_WORKER"):
        yield None
        return
    selected: list[tuple[str, int]] = []
    for item in request.session.items:
        kind = _TEST_TO_FUZZ_KIND.get(item.originalname)
        if kind is None:
            continue
        if hasattr(item, "callspec") and "seed" in item.callspec.params:
            selected.append((kind, item.callspec.params["seed"]))
        elif kind in ("body_native", "notation_text"):
            selected.append((kind, 0))
    if len(selected) <= 1:
        yield None
        return
    # Schedule heaviest tasks first (LPT) so notation_text / body_native / md_links never sit at the tail.
    selected.sort(key=lambda t: (-_FUZZ_WEIGHT.get(t[0], 0), t[0], t[1]))
    pool = _NativeFuzzPool(n_workers, native)
    pool.run_batch(selected)
    try:
        yield pool
    finally:
        pool.close()


@pytest.mark.parametrize("seed", range(10))
def test_markdown_links_random(seed, _native_fuzz_pool):
    """Bodies with links and mathematics: the native conversion with the Python resolver gives
    Python-Markdown's page (or its error), finding the same unlisted links in the same order."""
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("md_links", seed)
        return
    rnd = random.Random(seed)
    for _ in range(300):
        text = "".join(rnd.choice(_MD_LINKS) for _ in range(rnd.randint(0, 12)))
        shift = rnd.choice([0, 1])
        assert _linked(text, True, shift) == _linked(text, False, shift), text


def _run_body_native_matches_python_parts(*, use_fork: bool = True) -> None:
    from topology_by_example.site import render

    def parts(text, shift):
        old = render._NATIVE_BODY
        render._NATIVE_BODY = None
        try:
            return _linked(text, True, shift)
        finally:
            render._NATIVE_BODY = old

    pieces = ["a ", "$x$", "$y<z$", "$$\\frac{1}{2}$$", "\n\n", "$$w$$", "[x](y.md)", "[`c` $x$](z.md)", "@@TBXMATH0@@",
              "@@TBXMATH٣@@", "@@TBXMATH9@@", "*e*,", "- ", "1. ", "# ", "[t](q/$x$.md)", "[x](../../outside.md)", "$\\badcommand{$",
              "[x](#frag)", "\u00a0", " "]
    rnd = random.Random(7)
    cases = [
        ("".join(rnd.choice(pieces) for _ in range(rnd.randint(0, 9))), rnd.choice([0, 2]))
        for _ in range(4000)
    ]

    def _run_chunk(chunk):
        for text, shift in chunk:
            try:
                want = parts(text, shift)
            except IndexError:  # a token written out, with no formula of its number
                with pytest.raises(IndexError):
                    _linked(text, True, shift)
                continue
            assert _linked(text, True, shift) == want, text
        return len(chunk)

    import os
    n_workers = min(4, os.process_cpu_count() or 1)
    if use_fork and n_workers > 1 and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
        _link_renderer()
        _fork_sum(n_workers, [lambda ch=cases[i::n_workers]: _run_chunk(ch) for i in range(n_workers)])
    else:
        _run_chunk(cases)


def test_body_native_matches_python_parts(_native_fuzz_pool):
    """The native body (``_query.body_html``) against the conversion in parts (the native
    Markdown with Python's links and mathematics), on formulas linted and not, display formulas
    alone in a paragraph, tokens written out and links to what is not listed."""
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("body_native", 0)
        return
    _run_body_native_matches_python_parts()


_MATH = ["a", " ", "$", "$", "$$", "\\$", "\\(", "\\)", "\\[", "\\]", "x^2", "`", "``", "```", "\n", "\n\n",
         "\\", "é", "{", "}", "<", "$ ", " $", "1"]


@pytest.mark.parametrize("seed", range(10))
def test_extract_math_random(seed, _native_fuzz_pool):
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("extract_math", seed)
        return
    from topology_by_example.site import render

    def run(f, text):
        try:
            return f(text)
        except render.SiteError as e:
            return str(e)

    rnd = random.Random(seed)
    for _ in range(500):
        text = "".join(rnd.choice(_MATH) for _ in range(rnd.randint(0, 14)))
        want = run(lambda t: render._extract_math(t, "here"), text)
        got = run(lambda t: render._NATIVE_EXTRACT(t, "here", render.SiteError), text)
        assert got == want, text


_NOTATION_PIECES = ["http://", "https://", "omega", "aleph_0", "a_b", "foo.bar", "x_{", "^(", "|->", "<=", "snake_case",
                    "Pi", "_", "^", "`", ".", " ", "^{}", "_{}", "x^{a b}", "x_{a b}", "^|A|", "_-1", "^*", "  ", "\t",
                    *"_^`{}()|.-+−*'<=>!&\"abxAB01 \t\nαω₀é²Ⅷ\u00a0"]


def _run_notation_text_matches_python(*, use_fork: bool = True) -> None:
    from pathlib import Path
    from topology_by_example.open_problems import read_catalogue_json
    from topology_by_example.site import render

    native = render._NATIVE_NOTATION_TEXT
    assert native is not None

    def same(text: str) -> None:
        if "$" in text:
            return  # (mathematics is the reference's)
        try:
            want = render._notation_text(text)
        except IndexError:
            want = None
        assert native.text(text) == want, text

    def strings(node):
        if isinstance(node, str):
            yield node
        elif isinstance(node, dict):
            for value in node.values():
                yield from strings(value)
        elif isinstance(node, list):
            for value in node:
                yield from strings(value)

    root = Path(__file__).resolve().parents[1]
    catalogue = read_catalogue_json(root / "notes/open-problems-survey/catalogue.json")
    real = sorted(set(strings(catalogue)))
    rng = random.Random(0)
    samples: list[str] = [
        "", " ", "2^{aleph_0} <= omega_1", "x^{}", "x_{}", "`C_p(X)` & x_(a)", "a_b_cD", "x^|A| y_-1 z^*",
    ]
    for text in rng.sample(real, min(len(real), 4000)):
        samples.append(text)
        start = rng.randrange(len(text) + 1)
        chars = list(text[start:start + rng.randrange(5, 60)])
        for _ in range(rng.randrange(1, 6)):
            at = rng.randrange(len(chars) + 1)
            if rng.random() < 0.7:
                chars[at:at] = rng.choice(_NOTATION_PIECES)
            elif chars:
                del chars[min(at, len(chars) - 1)]
        samples.append("".join(chars))
        samples.append("".join(rng.choice(_NOTATION_PIECES) for _ in range(rng.randrange(1, 14))))

    import os
    n_workers = min(4, os.process_cpu_count() or 1)
    if use_fork and n_workers > 1 and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
        def _run_chunk(chunk):
            for t in chunk:
                same(t)
            return len(chunk)

        _fork_sum(n_workers, [lambda ch=samples[i::n_workers]: _run_chunk(ch) for i in range(n_workers)])
    else:
        for text in samples:
            same(text)


def test_notation_text_matches_python(_native_fuzz_pool):
    """The native plain-text form of the catalogue's notation (``_query.NotationText``) against
    ``render._notation_text``, on the catalogue's strings, mutations of them and random pieces;
    where the reference raises (an empty superscript), the native form hands the text back."""
    if _native_fuzz_pool is not None:
        _native_fuzz_pool.run("notation_text", 0)
        return
    _run_notation_text_matches_python()


# ----- pages rendered from views

def test_pieces_join_numbered_and_own_strings():
    from topology_by_example.site.views import Pieces, StringTable

    table = StringTable()
    a = table.number("a", lambda: "<li>one</li>")
    assert table.number("a", lambda: "never made") == a
    b = table.add("b", "<li>two</li>")
    pieces = Pieces(table, [a, "<li>its own</li>", b, a])
    assert pieces.__html__() == "<li>one</li><li>its own</li><li>two</li><li>one</li>"
    assert pieces and not Pieces(table, [])


@pytest.fixture(scope="module")
def _view_pages_contents(tmp_path_factory):
    from pathlib import Path
    import shutil

    from big_fixture import make_big_content
    import study_fixtures
    from topology_by_example.content import load_content

    base = tmp_path_factory.mktemp("view_pages_contents")
    big = base / "content"
    make_big_content(big, spaces=24, properties=10, theorems=40)
    fixture = Path(__file__).parent / "fixtures" / "content"
    conditional = base / "conditional-content"  # (with an axiom, a secondary property and an open problem)
    shutil.copytree(fixture, conditional)
    study_fixtures.conditional_study(conditional)
    return (
        fixture,
        big,
        conditional,
        load_content(fixture),
        load_content(big),
        load_content(conditional),
    )


def _run_view_pages_check(out_root, drafts, fixture, big, conditional, fix_loaded, big_loaded, cond_loaded):
    from topology_by_example.site import SiteConfig, build_site, native
    from topology_by_example.site import build as site_build

    def _check_native(name, content, loaded=None):
        res = build_site(out_root / name, content, SiteConfig(drafts=drafts), with_sources=False, jobs=1, content=loaded)
        site = res.site
        kinds = set()
        local_live = set()
        for path, template, args in site.page_specs():
            if template in native.JINJA_TEMPLATES:
                continue
            (kinds if site.is_view_page(template) else local_live).add(template)
            assert (res.out / path).read_text(encoding="utf-8") == site.render_html_jinja(path, template, **args()), path
        assert kinds and kinds <= native.VIEW_TEMPLATES
        assert {"property.html", "operator.html", "bibliography.html"} <= kinds
        assert "family.html" in kinds or name != "big"
        assert "axiom.html" in kinds or name != "conditional" or not drafts
        assert "space.html" in kinds or not drafts  # (the fixtures' spaces are not formalised)
        return local_live

    def _build_jinja(name, content, loaded=None):
        old_v, old_l = site_build.NATIVE_VIEW_PAGES, site_build.NATIVE_LIVE_PAGES
        site_build.NATIVE_VIEW_PAGES = False
        site_build.NATIVE_LIVE_PAGES = False
        try:
            build_site(out_root / f"{name}-jinja", content, SiteConfig(drafts=drafts), with_sources=False, jobs=1, content=loaded)
        finally:
            site_build.NATIVE_VIEW_PAGES = old_v
            site_build.NATIVE_LIVE_PAGES = old_l

    def _compare_dirs(name):
        out = out_root / name
        out_j = out_root / f"{name}-jinja"
        pages = sorted(p.relative_to(out_j) for p in out_j.rglob("*.html"))
        assert pages == sorted(p.relative_to(out) for p in out.rglob("*.html"))
        for page in pages:
            assert (out / page).read_bytes() == (out_j / page).read_bytes(), page

    def _check_one(name, content, loaded):
        local_live = _check_native(name, content, loaded)
        _build_jinja(name, content, loaded)
        _compare_dirs(name)
        return local_live

    return _check_native, _build_jinja, _compare_dirs, _check_one


def _fork_view_tasks(work):
    import json as _json
    import os

    children = []
    for key, fn in work:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            os.close(r_fd)
            try:
                local_live = fn()
                os.write(w_fd, ("OK:" + _json.dumps(sorted(local_live))).encode("utf-8"))
                os.close(w_fd)
                os._exit(0)
            except BaseException as exc:
                os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                os.close(w_fd)
                os._exit(1)
        os.close(w_fd)
        children.append((key, pid, r_fd))
    out: dict = {}
    errors = []
    for key, pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        msg = b"".join(parts).decode("utf-8", errors="replace")
        if status != 0 or not msg.startswith("OK:"):
            errors.append(msg or f"worker exited with status {status}")
        else:
            out.setdefault(key, set()).update(_json.loads(msg[3:]))
    if errors:
        raise AssertionError("; ".join(errors))
    return out


@pytest.fixture(scope="module")
def _view_pages_both_drafts(request, tmp_path_factory, _view_pages_contents):
    """When both drafts=False and drafts=True are selected in a serial run, run all 4 heavy
    workers (big native False/True, big jinja + small fixtures False/True) in one parallel wave."""
    import os
    from topology_by_example.site import native
    from topology_by_example.site import build as site_build

    if (
        not hasattr(_query, "PageRenderer")
        or not site_build.NATIVE_LIVE_PAGES
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or (os.process_cpu_count() or 1) < 4
    ):
        return None
    selected = {
        item.callspec.params["drafts"]
        for item in request.session.items
        if item.originalname == "test_view_pages_match_jinja"
        and hasattr(item, "callspec")
        and "drafts" in item.callspec.params
    }
    if selected != {False, True}:
        return None
    fixture, big, conditional, fix_loaded, big_loaded, cond_loaded = _view_pages_contents
    base = tmp_path_factory.mktemp("view_pages_both")
    old_check = native.CHECK_SCANS
    native.CHECK_SCANS = True
    try:
        work = []
        comparers = {}
        for dr in (False, True):
            out_root = base / f"drafts_{int(dr)}"
            out_root.mkdir()
            cn, bj, cmp_dirs, co = _run_view_pages_check(
                out_root, dr, fixture, big, conditional, fix_loaded, big_loaded, cond_loaded
            )
            comparers[dr] = cmp_dirs
            # Balance work evenly across 4 workers: big native + fixture (~0.45s) vs big jinja + conditional (~0.45s).
            work.append((dr, lambda cn=cn, co=co: cn("big", big, big_loaded) | co("fixture", fixture, fix_loaded)))
            work.append((
                dr,
                lambda bj=bj, co=co: (
                    bj("big", big, big_loaded),
                    co("conditional", conditional, cond_loaded),
                )[1],
            ))
        live_by_draft = _fork_view_tasks(work)
        for dr, cmp_dirs in comparers.items():
            cmp_dirs("big")
        return live_by_draft
    finally:
        native.CHECK_SCANS = old_check


@pytest.mark.parametrize("drafts", [False, True])
def test_view_pages_match_jinja(tmp_path, drafts, monkeypatch, _view_pages_contents, _view_pages_both_drafts):
    """Every page the Rust renderer renders, from a view (the pages of the spaces, families,
    properties, constructions and axioms among them, and the bibliography) or reading the builder
    itself (the monographs, the lists, the journal: every other page but a Lean module's), is,
    byte for byte, the page Jinja renders; and so is the whole site built without the native
    renderer of either (where the fragments of the views that macros make are Jinja's too)."""
    from topology_by_example.site import native
    from topology_by_example.site import build as site_build

    if not hasattr(_query, "PageRenderer") or not site_build.NATIVE_LIVE_PAGES:
        pytest.skip("the extension has no view renderer")
    if _view_pages_both_drafts is not None:
        live = _view_pages_both_drafts[drafts]
        assert {"index.html", "about.html", "grid.html", "implications.html", "slice.html", "problem.html",
                "list_spaces.html", "list_theorems.html", "list_slices.html", "find.html", "errata.html"} <= live
        return
    fixture, big, conditional, fix_loaded, big_loaded, cond_loaded = _view_pages_contents
    live = set()
    # (each native page is also scanned twice, from what its renderer noted as it wrote it, the
    # links of highlighted code and of lists of examples, and whole: the build fails where the
    # two scans differ)
    monkeypatch.setattr(native, "CHECK_SCANS", True)
    _check_native, _build_jinja, _compare_dirs, _check_one = _run_view_pages_check(
        tmp_path, drafts, fixture, big, conditional, fix_loaded, big_loaded, cond_loaded
    )

    import os
    if hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER") and (os.process_cpu_count() or 1) >= 2:
        work = [
            (drafts, lambda: _check_native("big", big, big_loaded)),
            (drafts, lambda: (_build_jinja("big", big, big_loaded), set())[1]),
            (drafts, lambda: _check_one("fixture", fixture, fix_loaded)),
            (drafts, lambda: _check_one("conditional", conditional, cond_loaded)),
        ]
        live.update(_fork_view_tasks(work).get(drafts, ()))
        _compare_dirs("big")
    else:
        for name, content, loaded in (("fixture", fixture, fix_loaded), ("big", big, big_loaded), ("conditional", conditional, cond_loaded)):
            live.update(_check_one(name, content, loaded))
    assert {"index.html", "about.html", "grid.html", "implications.html", "slice.html", "problem.html",
            "list_spaces.html", "list_theorems.html", "list_slices.html", "find.html", "errata.html"} <= live


def _fork_sum(n_workers: int, work_fns: list) -> int:
    """Run independent check callables in forked children and return the sum of their counts."""
    import os

    children: list[tuple[int, int]] = []
    for fn in work_fns:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            os.close(r_fd)
            try:
                count = fn()
                os.write(w_fd, f"OK:{count}".encode("ascii"))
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


def _build_cell_markup_tasks(site, spaces, properties, theorems, n_chunks: int):
    """Build ``n_chunks`` balanced read-only verification tasks comparing the native cell/example
    tables against the Python reference builders. Each task returns the count of parts compared."""
    from topology_by_example.site import views

    table = views.cell_table(site)
    assert table is not None
    root = "../"

    def _check_spaces(sids):
        n = 0
        for sid in sids:
            cells = views._SpaceCells(site, sid, root)
            assert table.rows(sid, root).__html__() == cells.rows().__html__(), sid
            facts = site.listed_facts[sid]
            assert table.facts(sid, root).__html__() == (cells.facts(facts).__html__() if facts else ""), sid
            assert table.proofs(sid, root, cells.own(table)).__html__() == cells.proofs().__html__(), sid
            n += 3
        return n

    def _check_props(pids):
        n = 0
        for pid in pids:
            if site.c.properties[pid].main:
                assert table.column(pid, root).__html__() == views._column_rows(site, pid, root).__html__(), pid
                n += 1
            else:
                for value in (True, False):
                    got, want = table.fact_spaces(pid, value, root), views._fact_spaces(site, pid, root, value)
                    assert (got is None) == (want is None), (pid, value)
                    assert got is None or got.__html__() == want.__html__(), (pid, value)
                    n += got is not None
        return n

    def _check_theorems(tids):
        n = 0
        reference = site.derived_uses_html
        for tid in tids:
            got, cells = table.derived(tid, root), site.theorem_uses(tid)["derived"]
            assert (got is None) == (not cells), tid
            assert got is None or got.__html__() == str(reference(cells, root)), tid
            n += got is not None
        return n

    ex_table = views.example_table(site)
    _ = site._reasons
    study_ids = sorted(site.studies)
    if ex_table is not None:
        for sid in study_ids:
            n_occ = len(site.studies[sid].occurring)
            if n_occ:
                ex_table.items(sid, root, list(range(n_occ)))
    space_ids = list(site.c.spaces)
    listed = set(site.property_order) | set(site.c.secondary_properties)

    def _lpt_bins(items, weight_fn):
        bins = [[] for _ in range(n_chunks)]
        loads = [0] * n_chunks
        for item in sorted(items, key=weight_fn, reverse=True):
            j = min(range(n_chunks), key=loads.__getitem__)
            bins[j].append(item)
            loads[j] += weight_fn(item)
        return bins

    space_bins = _lpt_bins(spaces, lambda sid: len(site.listed_facts[sid]) + 1)
    prop_bins = _lpt_bins(properties, lambda pid: (1000 if site.c.properties[pid].main else 100))
    if hasattr(table, "derived_count"):
        thm_bins = _lpt_bins(theorems, lambda tid: table.derived_count(tid) + 1)
    else:
        thm_bins = _lpt_bins(theorems, lambda tid: len(site.theorem_uses(tid)["derived"]) + 1)
    study_bins = _lpt_bins(study_ids, lambda sid: len(site.studies[sid].occurring) + 1)
    space_chunks = [set(space_ids[i::n_chunks]) for i in range(n_chunks)]

    def _worker(idx):
        def _run():
            c_part = 0
            c_part += _check_spaces(space_bins[idx])
            c_part += _check_props(prop_bins[idx])
            c_part += _check_theorems(thm_bins[idx])
            c_part += _assert_examples_match(site, thm_bins[idx], root,
                                             include_studies=study_bins[idx], table=ex_table)
            c_part += _assert_reasons_match(site, table, only_spaces=space_chunks[idx], listed=listed, threads=1)
            return c_part
        return _run

    return [_worker(i) for i in range(n_chunks)]


def _assert_cell_markup_matches(site, spaces, properties, theorems):
    """The native cell table's markup of the given records' pages is what the builders of
    ``views.py`` (its reference) join; returns how many parts were compared."""
    import os
    from topology_by_example.site import views

    table = views.cell_table(site)
    assert table is not None
    n_workers = min(4, os.process_cpu_count() or 1)
    if (
        n_workers > 1
        and len(site.cell) > 10_000
        and hasattr(os, "fork")
        and not os.environ.get("PYTEST_XDIST_WORKER")
    ):
        if theorems and hasattr(site, "_warm_theorem_subset"):
            site._warm_theorem_subset(theorems)
        return _fork_sum(n_workers, _build_cell_markup_tasks(site, spaces, properties, theorems, n_workers))
    return _build_cell_markup_tasks(site, spaces, properties, theorems, 1)[0]()


def _assert_reasons_match(site, table, *, only_spaces=None, listed=None, threads=None):
    """The reason of every derived value, as the native table words it of its own grammar
    (``tbe_site::reasons``), is what ``Site.reason`` words; returns how many it worded."""
    from topology_by_example.site import views

    if not views.NATIVE_REASONS or not hasattr(table, "native_reason_of"):
        return 0
    host = views._CellHost(site)
    if listed is None:
        listed = set(site.property_order) | set(site.c.secondary_properties)
    allowed_spaces = site.c.spaces if only_spaces is None else only_spaces
    if hasattr(table, "native_reasons_for_spaces"):
        unique, entries = table.native_reasons_for_spaces(list(allowed_spaces), list(listed), threads)
        cell_map = site.cell
        cap_cache = host._reason_cap_cache
        cap_html = host._cap_html
        return site._check_reasons_batch(entries, unique, cell_map, cap_cache, cap_html)
    worded = 0
    for (sid, pid), cell in site.cell.items():
        if sid not in allowed_spaces or pid not in listed:
            continue
        d = cell.derivation
        if d is None or d.asserted or cell.value == "independent":
            continue
        got = table.native_reason_of(sid, pid)
        if got is not None:
            assert tuple(got) == host.reason(sid, pid), (sid, pid)
            worded += 1
    return worded


def _assert_examples_match(site, theorems, root, *, include_studies=True, table=None):
    """The lists of the studies' examples the native table makes (a theorem's, and a list of the
    builder's own choosing) are what ``views._example_pieces`` joins; returns how many."""
    from topology_by_example.site import views

    if table is None:
        table = views.example_table(site)
    if table is None:
        return 0
    compared = 0
    for tid in theorems:
        want = [(sid, len(occurring), views._example_pieces(site, sid, root, occurring[:views.EXAMPLE_LIMIT]).__html__())
                for sid, occurring in site.theorem_witnessed(tid)]
        got = [(sid, count, items.__html__()) for sid, count, items in table.witnessed(tid, root)]
        assert got == want, tid
        assert all(bool(items) for _, _, items in table.witnessed(tid, root)), tid
        compared += len(got)
    if include_studies:
        study_iter = (
            site.studies.items()
            if include_studies is True
            else ((sid, site.studies[sid]) for sid in include_studies)
        )
        for sid, study in study_iter:
            # a list of the builder's own: every other example, last first, one of them twice
            own = list(study.occurring)[::-2]
            own += own[:1]
            got = views._examples(site, sid, root, own)
            assert bool(got) == bool(own), sid
            assert got.__html__() == views._example_pieces(site, sid, root, own).__html__(), sid
            compared += 1
    return compared


@pytest.mark.parametrize("drafts", [False, True])
def test_cell_markup_matches_python_builders(tmp_path, drafts):
    """The parts of the pages that have an item for every cell (a space's rows, facts and proof
    sections; a property's value on every space; the values a theorem gives), as the native cell
    table makes them, are what the Python builders make: on the fixtures, for every record."""
    import shutil
    from pathlib import Path

    import study_fixtures
    from big_fixture import make_big_content

    from topology_by_example.content import load_content
    from topology_by_example.site import SiteConfig, views
    from topology_by_example.site.build import Site, Sources

    if not views.NATIVE_CELLS:
        pytest.skip("the extension has no cell table")
    big = tmp_path / "content"
    make_big_content(big, spaces=24, properties=10, theorems=40)
    fixture = Path(__file__).parent / "fixtures" / "content"
    conditional = tmp_path / "conditional-content"
    shutil.copytree(fixture, conditional)
    study_fixtures.conditional_study(conditional)
    compared = 0
    for name, content in (("fixture", fixture), ("big", big), ("conditional", conditional)):
        site = Site(load_content(content), tmp_path / name, SiteConfig(drafts=drafts), Sources())
        compared += _assert_cell_markup_matches(site, site.c.spaces, site.c.properties, site.c.theorems)
        if name == "big" and views.NATIVE_REASONS and hasattr(views.cell_table(site), "native_reason_of"):
            assert _assert_reasons_match(site, views.cell_table(site)) > 50
    assert compared > (60 if drafts else 20)


def _conditional_site(tmp_path, drafts=True):
    """A builder of the fixture with an axiom, a secondary property and an open problem."""
    import shutil
    from pathlib import Path

    import study_fixtures

    from topology_by_example.content import load_content
    from topology_by_example.site import SiteConfig
    from topology_by_example.site.build import Site, Sources

    content = tmp_path / "conditional-content"
    shutil.copytree(Path(__file__).parent / "fixtures" / "content", content)
    study_fixtures.conditional_study(content)
    return Site(load_content(content), tmp_path / "site", SiteConfig(drafts=drafts), Sources())


def test_cardinal_rows_match_macro(tmp_path):
    """A row of the table of a space's cardinal functions, as ``views._cardinal_row`` writes it,
    is the row the macro ``value_row`` of ``_cardinal_macros.html`` gives: on stand-ins for the
    functions' values with and without axioms, facts, results, a domain and unfloored values."""
    from dataclasses import replace
    from types import SimpleNamespace as Stand

    from topology_by_example.cardinals import DOMAINS, FUNCTIONS
    from topology_by_example.site import views
    from topology_by_example.site.cardinals import CardinalTables

    site = _conditional_site(tmp_path)
    sid = next(iter(site.c.spaces))
    props = list(site.c.properties)[:2]
    axiom = next(iter(site.c.axioms))
    rnd = random.Random(3)

    def value(k):
        facts = tuple(rnd.choice(["", "~"]) + p for p in rnd.sample(props, rnd.randint(0, len(props))))
        trail = Stand(axioms=tuple([axiom, "~" + axiom][:rnd.randint(0, 2)]), facts=facts,
                      results=tuple(rnd.sample(["Card.a_le_b", "Card.<odd>&name", "Other.thing"], rnd.randint(0, 3))))
        return Stand(label=lambda key, k=k: f"ℵ₀ ≤ {key} < 2^𝔠 & {k}", domain=rnd.choice(["", "t1"]), proof=trail)

    keys = ["weight", "density", "odd<key>", *DOMAINS]
    site.cardinals = Stand(
        functions={**FUNCTIONS, "weight": replace(FUNCTIONS["weight"], name="Weight & more")},
        symbols={**dict.fromkeys(DOMAINS, "f"), "weight": "w", "density": "d", "odd<key>": "<o>"},
        ch=set(), witness={(sid, "density")}, domain_labels=CardinalTables.domain_labels,
        used={(sid, p) for p in DOMAINS.values()}, explanations={"Card.a_le_b": "a ≤ b <c>"})
    for root in ("../", ""):
        macro = views.macros(site, "_cardinal_macros.html", root)
        for a in ("", f"m-{sid}-"):
            for raw in (None, Stand(values={"weight": None, "density": 3, "odd<key>": "x<y"})):
                for k in keys * 4:
                    v = value(k)
                    html = views._cardinal_row(site, sid, a, k, v, raw, root)
                    assert html == str(macro.value_row(sid, a, k, v, raw))
                    if v.domain and k in DOMAINS:
                        label = CardinalTables.domain_labels[DOMAINS[k]]
                        assert f'href="#{a}p-{DOMAINS[k]}">Fails {label}</a>' in html
                    else:
                        assert ">Fails " not in html


def test_axiom_uses_match_the_search_of_the_model(tmp_path):
    """What names an axiom (``Site.axiom_uses``, of an index of the model made once) is what a
    search of the model for that axiom finds."""
    for drafts in (False, True):
        site = _conditional_site(tmp_path / str(drafts), drafts)
        c = site.c
        assert c.axioms
        for aid in list(c.axioms) + ["no-such-axiom"]:
            def mentions(lits, aid=aid):
                return any(a.lstrip("~") == aid for a in lits)

            want = {
                "theorems": sorted(t.id for t in c.theorems.values() if mentions(t.axioms)),
                "spaces": site._spaces_requiring.get(aid, []),
                "values": [(s, p) for s in site.space_order for p, v in c.spaces[s].values.items()
                           if any(mentions(cs.axioms) for cs in v.cases)] + site._axiom_derived_values.get(aid, []),
                "results": [c.spaces[s].results[r] for s in site.space_order for r, x in c.spaces[s].results.items()
                            if mentions(x.axioms)],
                "problems": sorted(p for p, pr in c.open_problems.items() if mentions(pr.axioms)),
                "slices": site.study_order([x for x, sl in c.slices.items()
                                            if any(mentions(cr.axioms) for cr in sl.conditional)]),
                "relations": sorted(t.id for t in c.theorems.values()
                                    if t.axiom_implication and mentions(t.axiom_implication)),
                "consistency": [r for r in c.consistency if mentions(r.axioms)],
            }
            got = site.axiom_uses(aid)
            assert {k: got[k] for k in want} == want
            if aid in c.axioms and drafts:
                assert got["theorems"] and got["values"] and got["problems"]


def test_cited_theorem_leaves_out_the_values_it_gives(tmp_path):
    """The places a theorem's page leaves out of those that cite it (``views._derived_cited``:
    the values the theorem gives, on the pages of the spaces that cite it) leave the list of
    its citations as leaving out every value it gives does."""
    from big_fixture import make_big_content
    from markupsafe import Markup

    from topology_by_example.content import load_content
    from topology_by_example.site import SiteConfig, views
    from topology_by_example.site.build import Citation, Site, Sources

    if not views.NATIVE_CELLS:
        pytest.skip("the extension has no cell table")
    make_big_content(tmp_path / "content", spaces=24, properties=10, theorems=40)
    site = Site(load_content(tmp_path / "content"), tmp_path / "site", SiteConfig(drafts=True), Sources())
    cells = views.cell_table(site)
    checked = 0
    for tid in site.c.theorems:
        places = cells.derived_places(tid)
        if not places:
            continue
        (s, p), other = places[0], next((x for x in site.c.spaces if all(x != y for y, _ in places)), None)
        cited = [Citation("space", site.href("space", s, f"p-{p}"), Markup("a value it gives"), s, Markup("x")),
                 Citation("space", site.href("space", s), Markup("the space"), s, Markup("x")),
                 Citation("theorem", site.href("theorem", tid), Markup("a theorem"))]
        if other is not None:
            cited.append(Citation("space", site.href("space", other, f"p-{p}"), Markup("another's"), other, Markup("x")))
        for citations in (cited, cited[2:], cited[:1] + [Citation("space", "families/f.html", Markup("f"), "f", None)]):
            site._citations["theorem", tid] = citations
            every = [site.href("space", x, f"p-{q}") for x, q in places]
            got = site.citations("theorem", tid, skip=views._derived_cited(site, cells, tid))
            assert got == site.citations("theorem", tid, skip=every)
            checked += 1
        assert all(x.href != cited[0].href for _, xs in site.citations("theorem", tid, skip=every) for x in xs)
    assert checked > 10


def test_links_resolved_for_another_directory():
    """A link to a content page is resolved once for the bodies of every directory (the native
    conversion works out where it leads, as ``Renderer._resolver`` does): the pages are those
    of a renderer that resolves each link itself, and a target the build does not list is still
    asked of the builder by each body."""
    from pathlib import Path

    from topology_by_example.site import render

    def renderer(asked):
        def content_url(rel: str):
            asked.append(rel)
            return render.EXCLUDED if "z" in rel else "p/" + rel

        return render.Renderer(Path("/c"), Path("/"), content_url, lambda rel, root: root + "src/" + rel)

    bodies = [("/c/theorems/a.md", "[x](b.md) [y](../spaces/s/index.md) [z](../theorems/z.md) [u](https://e.org/a.md)"),
              ("/c/spaces/s/values/p.md", "[x](../../../theorems/b.md) [y](../index.md) [w](./../.././s//index.md)"),
              ("/c/spaces/t/values/q.md", "[x](../../../theorems/b.md) [z](../../../theorems/z.md) [m](mailto:a@b.c)"),
              ("/c/spaces/t/values/q.md", "[x](../../../theorems/b.md) [out](../../../../c2/x.md)"),
              ("/c/spaces/t/r.md", "[x](../../theorems/b.md#frag)"),
              ("/c/spaces/t/r.md", "[x](../../theorems/b.md) [$a$](../../theorems/b.md)")]
    asked: list[str] = []
    shared = renderer(asked)
    for root in ("../", ""):
        for where, text in bodies:
            results = []
            for r in (shared, renderer([])):
                try:
                    results.append(str(r.body(text, Path(where), root)))
                except render.SiteError as e:
                    results.append(f"error: {e}")
            assert results[0] == results[1], (where, text)
    # each page asked of the builder once at each depth; what is not listed, by each body
    assert asked.count("theorems/b.md") == 2 + 2  # (and by the link with a fragment, an error)
    assert asked.count("spaces/s/index.md") == 2
    assert asked.count("theorems/z.md") == 4


def test_live_values_are_pythons():
    """A template that reads the builder itself reads Python's objects as Jinja does: attributes
    before items (items first for a dictionary), methods and keyword arguments, markup kept,
    numbers printed as Python prints them, Jinja's own filters."""
    import dataclasses

    from markupsafe import Markup

    from topology_by_example.site import SiteConfig, build_site, native
    from topology_by_example.site import build as site_build

    if not site_build.NATIVE_LIVE_PAGES:
        pytest.skip("the extension has no renderer of the pages that read the builder")

    @dataclasses.dataclass
    class Thing:
        name: str
        items: list
        ratio: float = 98.0

        def shout(self, x, *, mark="!"):
            return Markup(f"<b>{x}{mark}</b>")

        def fails(self):
            raise ZeroDivisionError("no")

    source = (
        "{{ t.name }}|{{ t.shout('a<b', mark='?') }}|{{ t.ratio }}|{{ t['items']|length }}|"
        "{% for x in t.items %}{{ loop.index }}{{ x }}{% if not loop.last %},{% endif %}{% endfor %}|"
        "{{ d.items()|list|length }}|{{ d['items'] }}|{{ d.k }}|{{ 'k' in d }}|{{ 'x' in s }}|{{ 'q' in s }}|"
        "{{ t.items|join('&') }}|{{ (t.shout('x') ~ '<') }}|{{ '{:,}'.format(n) }}|{{ '%.2f'|format(t.ratio) }}|"
        "{{ 'y' if n > 5 }}{{ 'n' if n < 5 }}|{{ t.items|sort|first }}|{{ none_value is none }}|{{ pieces }}"
    )

    class Pieces:
        def __html__(self):
            return "<i>p</i>"

    context = {"t": Thing("A & B", ["<z>", Markup("<y>")]), "d": {"items": 3, "k": "v"}, "s": frozenset({"x"}),
               "n": 1234567, "none_value": None, "pieces": Pieces()}
    import tempfile
    from pathlib import Path

    with tempfile.TemporaryDirectory() as tmp:
        res = build_site(Path(tmp) / "site", Path(__file__).parent / "fixtures" / "content", SiteConfig(),
                         with_sources=False, jobs=1)
        site = res.site
        want = site.env.from_string(source).render(**context)
        templates = Path(tmp) / "templates"
        templates.mkdir()
        (templates / "t.html").write_text(source, encoding="utf-8")
        renderer = _query.PageRenderer('{"site": {}, "mathjax": {"config_script": "", "src": "", "vendored": true, '
                                       '"sri": ""}, "notation": {"words": {}, "ops": [], "single": ""}}',
                                       templates, native._Host(site), Markup, type("P", (), {}))
        filters = site.env.call_filter
        renderer.start_live(lambda name, value, args, kwargs: filters(name, value, args, kwargs), sorted(site.env.filters), {})
        assert renderer.render_live("t.html", "t.html", context, RuntimeError) == want
        assert "A &amp; B|<b>a<b?</b>|98.0|2|1&lt;z&gt;,2<y>|" in want
        (templates / "f.html").write_text("{{ t.fails() }}", encoding="utf-8")
        with pytest.raises(ZeroDivisionError):  # the model's own error, not the template engine's
            renderer.render_live("f.html", "f.html", context, RuntimeError)
        (templates / "u.html").write_text("{{ t.nothing }}", encoding="utf-8")
        with pytest.raises(RuntimeError, match="u.html"):
            renderer.render_live("u.html", "u.html", context, RuntimeError)


@pytest.mark.parametrize("seed", range(5))
def test_threaded_link_check_reads_packed_ids(seed, tmp_path, monkeypatch):
    """The link check on threads (``_query.check_links_threads``), given the ids of the pages
    packed as the native renderer hands them over, reports what the Python loop reports of the
    same pages with their ids as sets: over more pages than one thread takes at a time."""
    import pickle

    from topology_by_example.site import check

    if not hasattr(_query, "check_links_threads"):
        pytest.skip("the extension has no threaded link check")
    rnd = random.Random(seed)
    out = tmp_path.resolve()
    (out / "d").mkdir()
    (out / "other.html").write_text('<p id="o">o</p>')
    (out / "data.json").write_text("{}")
    names = [f"p{k}.html" for k in range(90)] + [f"d/q{k}.html" for k in range(40)]
    own = {name: {rnd.choice(["a", "b", "é", "x y", "c-1"]) for _ in range(rnd.randint(0, 4))} for name in names}
    hrefs = ["#a", "#zz", "p1.html", "p1.html#a", "p2.html#%C3%A9", "d/q3.html#b", "../p4.html#c-1", "q5.html#x%20y",
             "missing.html", "d", "d/", "other.html#o", "other.html#no", "data.json", "https://e.org/", "mailto:x@e.org",
             "p6.html?x=1#a", "/p7.html", "", "#", "p8.html#", "./p9.html#b", "d/../p3.html#a", "é.html"]
    packed, plain = {}, {}
    for name in names:
        (out / name).write_text("")
        links = check.Links.of([(rnd.choice(hrefs), rnd.randint(1, 9)) for _ in range(rnd.randint(0, 12))])
        ids = check.Ids.of(own[name])
        assert isinstance(ids, check.Ids) and ids == own[name] and pickle.loads(pickle.dumps(ids)) == own[name]
        packed[out / name] = check.PageScan(ids, links, [])
        plain[out / name] = check.PageScan(set(own[name]), links, [])
    assert not isinstance(check.Ids.of(["a", ""]), check.Ids)
    monkeypatch.setattr(check, "NATIVE_CHECK", False)
    expected = check._check_site(out, plain)
    assert expected
    monkeypatch.setattr(check, "NATIVE_CHECK", True)
    assert check._check_site(out, packed) == expected
    assert check._check_site(out, plain) == expected


@pytest.mark.parametrize("seed", range(5))
def test_near_spaces_are_those_that_differ_in_few_values(seed):
    """Against the values compared one by one, also of kinds the numbering does not know."""
    from types import SimpleNamespace

    from topology_by_example.site import build

    rng = random.Random(seed)
    order = [f"s{i}" for i in rng.sample(range(100), 40)]
    props = [f"p{i}" for i in range(12)]
    common = {p: rng.choice(["true", "false"]) for p in props}
    values = {(s, p): common[p] if rng.random() < 0.8 else
              rng.choice(["true", "false", "independent", "inapplicable", "odd", "new"] + ["unknown"] * (rng.random() < 0.3))
              for s in order for p in props}
    site = SimpleNamespace(space_order=order, property_order=props,
                           cell={k: SimpleNamespace(value=v) for k, v in values.items()})
    known = [s for s in order if all(values[s, p] != "unknown" for p in props)]
    want = {}
    for s in order:
        near = [(sum(values[s, p] != values[t, p] for p in props), order.index(t), t) for t in known if t != s]
        want[s] = sorted(x for x in near if x[0] <= build.SIMILAR_MAX_DIFF) if s in known else []
    assert 0 < len(known) < len(order) and any(want.values())
    got = build.Site._near_spaces.func(site)
    assert {s: list(got.get(s, [])) for s in order} == want


def test_prepared_reader_names_find_the_same(tmp_path):
    """``ReaderNames`` finds in pages what ``reader_page_findings`` does with the same names."""
    names = ["Foo.bar", "camelCase", "α.β", "T2Space"]
    paths = []
    for i, body in enumerate(["plain words", "a camelCase and Foo.bar here", "<code>x</code> α.β", "TopologyByExample.Foo",
                              "<p>T2</p>Space T2Space", ""]):
        path = tmp_path / f"{i}.html"
        path.write_text(f'<html><body>Foo.bar<main id="main" tabindex="-1">{body}</main></body></html>', encoding="utf-8")
        paths.append(str(path))
    (tmp_path / "none.html").write_text("<p>x</p>", encoding="utf-8")
    paths.append(str(tmp_path / "none.html"))
    for chosen in (names, []):
        found = _query.reader_page_findings(paths, chosen)
        prepared = _query.ReaderNames(chosen)
        assert prepared.findings_of_files(paths) == prepared.findings_of_files(paths, 1) == found
        assert found[-1] is None and found[3][1] and found[2][0]
        assert [sorted(f[2]) for f in found[:3]] == ([[], ["Foo.bar", "camelCase"], ["α.β"]] if chosen else [[], [], []])
    with pytest.raises(ValueError):
        _query.ReaderNames(names).findings_of_files([str(tmp_path / "missing.html")])
