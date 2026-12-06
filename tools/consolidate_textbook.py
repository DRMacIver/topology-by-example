# /// script
# requires-python = ">=3.11"
# dependencies = []
# ///
"""Consolidate a one-file-per-item Lean 4 library into fewer, larger modules.

The raw textbook imports under ``lean/Textbooks/`` are written one file per book item, which
suits the pipelines that write them but builds slowly: every file pays a fixed cost to load its
imports. This script rewrites such a library (a root file ``<Lib>.lean`` and a tree ``<Lib>/``)
into a few modules without changing any public declaration.

Usage::

    uv run tools/consolidate_textbook.py --lib Halbeisen --src lean/Textbooks --out work/x
    uv run tools/consolidate_textbook.py --lib Halbeisen --src lean/Textbooks --in-place

What it does:

* **Items and umbrellas.** Every ``.lean`` file under ``<Lib>/`` is an *item* unless it is an
  *umbrella* (nothing but imports and comments). Umbrellas and the root are dropped and
  regenerated. Glossary and support files are items like any other.
* **Grouping.** Items are grouped by their directory (``--group-depth N`` keeps only the first
  ``N`` directory components, so ``Ch1/S1_2/x.lean`` groups as ``Ch1`` with ``N = 1``). If the
  groups' import graph has a cycle, every group in a cycle is split into layers: an item's layer
  is the largest layer of a dependency in its own group, or one more than the largest layer of a
  dependency in another group of the same cycle; every cross-module edge then descends a layer,
  so the module graph is acyclic. A module whose items exceed ``--max-lines`` lines is cut into
  parts of balanced size (``0`` = never): by default (``--split-by depth``) its items are sorted by
  the estimated time at which the parts they import are built (a module costs its item lines plus
  ``MODULE_COST``; modules are planned in dependency order) and cut in that order, so that early
  parts depend only on early parts of other modules and can build in parallel with later ones;
  each part keeps book order; ``--split-by book`` cuts the book order instead. The summary
  reports the estimated critical path. ``--no-merge DIR``
  keeps the files directly in directory ``DIR`` (a module prefix such as ``Halbeisen.Glossary``)
  in modules of their own: merging a directory of files that do not import each other widens
  what each sees, which can change how a name resolves. ``--standalone MODULE`` keeps an item in
  a module of its own under its old name (the exception mechanism for an item that cannot be
  merged); it can also be listed, one module per line, in ``--exceptions FILE``.
* **Order.** Items are ordered by a depth-first post-order walk of the old import graph from the
  root (book order, dependencies first), so every import within a module points backwards.
* **Names.** A group with one module is named after its directory (``Halbeisen.Ch12``, the name
  of the old chapter umbrella); a group with several gets ``<dir>.Part<k>`` modules and an
  umbrella ``<dir>.lean`` importing them.
* **Imports.** A module imports the union of its items' imports, each import of an item rewritten
  to the module now holding it (an umbrella import is expanded to its items), self-imports and
  duplicates removed. The new root imports every group's module or umbrella.
* **Scoping.** Each item's code goes in its own ``section <stem> … end <stem>``, after closing any
  scope the item left open at end of file (``noncomputable section``, a namespace), so ``open``,
  ``variable``, ``universe``, local notation and instances, and ``set_option`` do not leak.
* **Headers.** One copyright header per module (all items must share one, or pass
  ``--header-file``) and one module docstring listing its items and ending with the disclosure
  paragraph. Each item's module docstring becomes a section docstring (headings demoted one
  level), with its own authorship paragraph ("This file was written by …") removed; the module
  docstring names the systems that wrote the items.
* **Private names.** ``private`` names are file-scoped, so merged items can clash. A private
  declaration is renamed (``foo`` → ``foo_<item stem>``) when its last name component occurs as an
  identifier anywhere in another item of the same module, or is declared by any other item of the
  library. Renaming is token-precise, applied only within the declaring item and only to code
  (never comments or strings): a dotted identifier ``c1.….ck`` is rewritten at component ``j``
  when ``c1.….cj`` is a suffix of the declaration's full name (``foo``, ``Ns.foo``, ``foo.symm``,
  ``@foo``, ``Halbeisen.foo.eq_1``); when the declared name is itself dotted (``Foo.bar``), a
  later component ``bar`` of a dotted identifier (``h.bar``) and a leading-dot ``.bar`` are
  rewritten too (generalized field notation). Public names are never touched. The new name is
  checked against every identifier component of the module.
* **Widening.** A merged item sees more than it imported before: its module's other imports and
  the items before it. This can change how a name resolves (a public ``Lib.foo`` now visible
  captures ``foo`` meant as ``Other.foo`` under ``open Other``). The summary counts, and the map
  lists (``widening_risks``), identifiers whose leading components end a public declaration's
  full name in a newly visible item. It is a heuristic (local names give false positives;
  instances and simp lemmas are not covered): the Lean build decides.
* **Checks.** The output must contain no ``sorry`` token and the module graph must be acyclic,
  or nothing is written. An output directory that is not empty is refused unless ``--force``.
* **Map.** A JSON map (``--map``; default ``<out>/<Lib>.consolidation.json``) records old module →
  new module, old umbrella → new modules, the new modules with their items, imports and sizes,
  and every private rename.

Non-Lean files under ``<Lib>/`` (e.g. a manifest) are copied unchanged (kept in place with
``--in-place``); update them from the map.
"""

from __future__ import annotations

import argparse
import json
import math
import re
import shutil
import sys
import tempfile
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path

GENERATOR = "tools/consolidate_textbook.py"
DISCLOSURE_RE = re.compile(
    r"This\s+file\s+was\s+written\s+by\s+(?P<who>.+?)\s+working\s+under\s+the\s+direction\s+of\s+(?P<dir>.+?),\s+"
    r"who\s+reviews\s+it\s+and\s+is\s+responsible\s+for\s+it\.",
    re.S,
)
DECL_KWS = {
    "def", "theorem", "lemma", "abbrev", "instance", "structure", "class", "inductive",
    "opaque", "axiom", "irreducible_def",
}
MODULE_COST = 150  # estimated cost of starting a module (loading its imports), in lines of items
MODIFIERS = {"noncomputable", "protected", "nonrec", "partial", "unsafe", "meta", "private"}

# --------------------------------------------------------------------------------------------
# Lexer


def _letter_like(c: str) -> bool:
    o = ord(c)
    return (
        (0x3B1 <= o <= 0x3C9 and o != 0x3BB)
        or (0x391 <= o <= 0x3A9 and o not in (0x3A0, 0x3A3))
        or (0x3CA <= o <= 0x3FB)
        or (0x1F00 <= o <= 0x1FFE)
        or (0x2100 <= o <= 0x214F)
        or (0x1D49C <= o <= 0x1D59F)
    )


def _subscript(c: str) -> bool:
    o = ord(c)
    return 0x2080 <= o <= 0x2089 or 0x2090 <= o <= 0x209C or 0x1D62 <= o <= 0x1D6A or o == 0x2C7C


def id_first(c: str) -> bool:
    return ("a" <= c <= "z") or ("A" <= c <= "Z") or c == "_" or _letter_like(c)


def id_rest(c: str) -> bool:
    return id_first(c) or ("0" <= c <= "9") or c in "'!?" or _subscript(c)


@dataclass
class Tok:
    kind: str  # ident, dotident, comment, doc, moddoc, string, char, name, num, sym
    text: str
    start: int
    end: int
    col: int

    @property
    def code(self) -> bool:
        return self.kind not in ("comment", "doc", "moddoc")

    def comps(self) -> list[str]:
        return split_name(self.text.lstrip("."))


def split_name(s: str) -> list[str]:
    out, cur, i = [], "", 0
    while i < len(s):
        if s[i] == "«":
            j = s.index("»", i)
            cur += s[i : j + 1]
            i = j + 1
        elif s[i] == ".":
            out.append(cur)
            cur = ""
            i += 1
        else:
            cur += s[i]
            i += 1
    out.append(cur)
    return out


def _read_ident(s: str, i: int) -> int:
    """Read a (possibly dotted) identifier starting at ``i``; return its end."""
    n = len(s)
    while True:
        if s[i] == "«":
            i = s.index("»", i) + 1
        else:
            i += 1
            while i < n and id_rest(s[i]):
                i += 1
        if i + 1 < n and s[i] == "." and (id_first(s[i + 1]) or s[i + 1] == "«"):
            i += 1
            continue
        return i


def lex(s: str) -> list[Tok]:
    toks: list[Tok] = []
    i, n, line_start = 0, len(s), 0
    while i < n:
        c = s[i]
        if c == "\n":
            i += 1
            line_start = i
            continue
        if c in " \t\r":
            i += 1
            continue
        start, col = i, i - line_start
        if s.startswith("--", i):
            j = s.find("\n", i)
            j = n if j < 0 else j
            toks.append(Tok("comment", s[i:j], i, j, col))
            i = j
            continue
        if s.startswith("/-", i):
            kind = "moddoc" if s.startswith("/-!", i) else "doc" if s.startswith("/--", i) else "comment"
            depth, j = 1, i + 2
            while depth and j < n:
                if s.startswith("/-", j):
                    depth += 1
                    j += 2
                elif s.startswith("-/", j):
                    depth -= 1
                    j += 2
                else:
                    j += 1
            toks.append(Tok(kind, s[i:j], i, j, col))
            line_start = s.rfind("\n", 0, j) + 1 if "\n" in s[i:j] else line_start
            i = j
            continue
        if c == '"':
            j = i + 1
            while j < n and s[j] != '"':
                j += 2 if s[j] == "\\" else 1
            j += 1
            toks.append(Tok("string", s[i:j], i, j, col))
            if "\n" in s[i:j]:
                line_start = s.rfind("\n", 0, j) + 1
            i = j
            continue
        if c == "'" and not (i > 0 and id_rest(s[i - 1])):
            m = re.compile(r"'(\\.[^']*|[^'\\])'").match(s, i)
            if m:
                toks.append(Tok("char", m.group(0), i, m.end(), col))
                i = m.end()
                continue
        if c == "`":
            j = i
            while j < n and s[j] == "`":
                j += 1
            if j < n and (id_first(s[j]) or s[j] == "«"):
                e = _read_ident(s, j)
                toks.append(Tok("name", s[i:e], i, e, col))
                i = e
                continue
        if id_first(c) or c == "«":
            e = _read_ident(s, i)
            toks.append(Tok("ident", s[i:e], i, e, col))
            i = e
            continue
        if c == "." and i + 1 < n and (id_first(s[i + 1]) or s[i + 1] == "«") and not (
            i > 0 and s[i - 1] == "."
        ):
            e = _read_ident(s, i + 1)
            toks.append(Tok("dotident", s[i:e], i, e, col))
            i = e
            continue
        if "0" <= c <= "9":
            j = i + 1
            while j < n and (s[j].isalnum() or s[j] == "_"):
                j += 1
            toks.append(Tok("num", s[i:j], i, j, col))
            i = j
            continue
        toks.append(Tok("sym", c, i, i + 1, col))
        i += 1
    return toks


# --------------------------------------------------------------------------------------------
# Parsing one file


@dataclass
class Decl:
    full: list[str]  # full name components
    rel: list[str]  # as written
    private: bool
    tok: int  # index of the name token
    anonymous_instance: bool = False


@dataclass
class Item:
    module: str
    path: Path
    text: str
    toks: list[Tok]
    header: str | None = None
    is_module: bool = False  # starts with the module-system keyword `module`
    imports: list[str] = field(default_factory=list)
    import_mods: dict[str, list[str]] = field(default_factory=dict)  # e.g. ["public"]
    imports_end: int = 0
    moddoc: Tok | None = None
    umbrella: bool = False
    decls: list[Decl] = field(default_factory=list)
    open_scopes: list[tuple[str, str | None]] = field(default_factory=list)
    lines: int = 0
    # filled later
    deps: set[str] = field(default_factory=set)
    external: list[str] = field(default_factory=list)
    order: int = 0
    group: str = ""
    new_module: str = ""

    @property
    def stem(self) -> str:
        return self.module.rsplit(".", 1)[-1]


def parse_item(module: str, path: Path) -> Item:
    text = path.read_text(encoding="utf-8")
    toks = lex(text)
    it = Item(module, path, text, toks)
    k = 0
    if toks and toks[0].kind == "comment" and toks[0].text.startswith("/-"):
        it.header = toks[0].text
        it.imports_end = toks[0].end
        k = 1
    while k < len(toks) and toks[k].kind == "comment":
        k += 1
    if k < len(toks) and toks[k].kind == "ident" and toks[k].text == "module" and toks[k].col == 0:
        it.is_module = True
        it.imports_end = toks[k].end
        k += 1
    while k < len(toks):
        t = toks[k]
        if t.kind == "comment":
            k += 1
            continue
        j, mods = k, []
        while j < len(toks) and toks[j].kind == "ident" and toks[j].text in ("public", "meta", "private"):
            mods.append(toks[j].text)
            j += 1
        if j < len(toks) and toks[j].kind == "ident" and toks[j].text == "import":
            j += 1
            if j < len(toks) and toks[j].text == "all":
                mods.append("all")
                j += 1
            if j < len(toks) and toks[j].kind == "ident":
                name = toks[j].text
                if name not in it.imports:
                    it.imports.append(name)
                    it.import_mods[name] = mods
                else:  # keep the most visible form
                    it.import_mods[name] = sorted(set(it.import_mods[name]) | set(mods))
                it.imports_end = toks[j].end
                k = j + 1
                continue
        break
    code_after = [t for t in toks[k:] if t.code]
    it.umbrella = not code_after
    # the module docstring: the first `/-!` with a level-1 heading (it may follow `open ...` or
    # `@[expose] public section`), else a `/-!` before any code
    titled = [t for t in toks[k:] if t.kind == "moddoc" and re.search(r"^# ", t.text, re.M)]
    if titled:
        it.moddoc = titled[0]
    else:
        for t in toks[k:]:
            if t.kind == "moddoc":
                it.moddoc = t
                break
            if t.code:
                break
    _scan_scopes_and_decls(it, k)
    it.lines = text[it.imports_end :].count("\n")
    return it


_LEADING_RE = re.compile(r"(@\[[^\]]*\]\s*)?((public|private|noncomputable)\s+)*")


def _line_leading(text: str, t: Tok) -> bool:
    """Is ``t`` a command keyword at the start of its line, after attributes and modifiers?"""
    before = text[t.start - t.col : t.start]
    return _LEADING_RE.fullmatch(before) is not None and (t.col == 0 or t.text in ("section", "end", "namespace"))


def _scan_scopes_and_decls(it: Item, k0: int) -> None:
    toks = it.toks
    code = [i for i in range(k0, len(toks)) if toks[i].code]
    stack: list[tuple[str, str | None]] = []  # (kind, name) kind in ns/sec/mutual

    def ns() -> list[str]:
        return [nm for kd, nm in stack if kd == "ns" and nm]

    for p, i in enumerate(code):
        t = toks[i]
        nxt = toks[code[p + 1]] if p + 1 < len(code) else None
        if t.kind == "ident" and _line_leading(it.text, t):
            if t.text == "namespace" and nxt is not None and nxt.kind == "ident":
                for c in nxt.comps():
                    stack.append(("ns", c))
            elif t.text == "section":
                j = p + 1
                nm = toks[code[j]] if j < len(code) else None
                # a section name sits on the same line
                if nm is not None and nm.kind == "ident" and "\n" not in it.text[t.end : nm.start]:
                    for c in nm.comps():
                        stack.append(("sec", c))
                else:
                    stack.append(("sec", None))
            elif t.text == "mutual":
                stack.append(("mutual", None))
            elif t.text == "end":
                if nxt is not None and nxt.kind == "ident" and "\n" not in it.text[t.end : nxt.start]:
                    for _ in nxt.comps():
                        if stack:
                            stack.pop()
                elif stack:
                    stack.pop()
        if t.kind == "ident" and t.text in DECL_KWS:
            prev = toks[code[p - 1]] if p > 0 else None
            if prev is not None and prev.text in ("[", "deriving"):  # `attribute [instance]`, `deriving instance`
                continue
            # modifiers before the keyword
            q, private = p - 1, False
            while q >= 0 and toks[code[q]].kind == "ident" and toks[code[q]].text in MODIFIERS | {"class"}:
                if toks[code[q]].text == "private":
                    private = True
                q -= 1
            r = p + 1
            if t.text == "instance" and r < len(code) and toks[code[r]].text == "(":
                depth = 0
                while r < len(code):
                    tx = toks[code[r]].text
                    depth += tx == "("
                    depth -= tx == ")"
                    r += 1
                    if depth == 0:
                        break
            if r >= len(code):
                continue
            nm = toks[code[r]]
            if nm.kind != "ident" or nm.text in DECL_KWS or nm.text in ("where", "extends"):
                if t.text == "instance" and private:
                    it.decls.append(Decl([], [], True, -1, anonymous_instance=True))
                continue
            rel = nm.comps()
            full = rel[1:] if rel[0] == "_root_" else ns() + rel
            it.decls.append(Decl(full, rel, private, code[r]))
    it.open_scopes = stack


# --------------------------------------------------------------------------------------------
# The library


class ConsolidateError(Exception):
    pass


def module_of(lib_root: Path, path: Path) -> str:
    rel = path.relative_to(lib_root).with_suffix("")
    return ".".join(rel.parts)


def load_library(src: Path, lib: str) -> tuple[list[str], dict[str, Item]]:
    root = src / f"{lib}.lean"
    if not root.is_file() or not (src / lib).is_dir():
        raise ConsolidateError(f"expected {root} and the directory {src / lib}")
    files = sorted((src / lib).rglob("*.lean"))
    items = {module_of(src, f): parse_item(module_of(src, f), f) for f in files}
    root_item = parse_item(lib, root)
    if not root_item.umbrella:
        raise ConsolidateError(f"{root} has code besides imports; not supported")
    return root_item.imports, items


def lib_prefix(lib: str, m: str) -> bool:
    return m == lib or m.startswith(lib + ".")


def resolve_deps(lib: str, items: dict[str, Item]) -> None:
    memo: dict[str, set[str]] = {}

    def expand(m: str, seen: tuple[str, ...] = ()) -> set[str]:
        if m in memo:
            return memo[m]
        if m not in items:
            raise ConsolidateError(f"import of unknown library module {m}")
        it = items[m]
        if not it.umbrella:
            res = {m}
        else:
            if m in seen:
                raise ConsolidateError(f"import cycle through {m}")
            res = set()
            for i in it.imports:
                if lib_prefix(lib, i):
                    res |= expand(i, seen + (m,))
        memo[m] = res
        return res

    for it in items.values():
        if it.umbrella:
            continue
        for i in it.imports:
            if lib_prefix(lib, i):
                it.deps |= expand(i)
            elif i not in it.external:
                it.external.append(i)
        it.deps.discard(it.module)


def postorder(lib: str, root_imports: list[str], items: dict[str, Item]) -> list[str]:
    seen: set[str] = set()
    out: list[str] = []
    for start in [*root_imports, *sorted(items)]:
        if start not in items or start in seen:
            continue
        stack = [(start, iter(items[start].imports))]
        seen.add(start)
        while stack:
            m, itr = stack[-1]
            for i in itr:
                if lib_prefix(lib, i) and i in items and i not in seen:
                    seen.add(i)
                    stack.append((i, iter(items[i].imports)))
                    break
            else:
                stack.pop()
                if not items[m].umbrella:
                    out.append(m)
    return out


def tarjan(nodes: list[str], edges: dict[str, set[str]]) -> list[list[str]]:
    index: dict[str, int] = {}
    low: dict[str, int] = {}
    on: set[str] = set()
    st: list[str] = []
    out: list[list[str]] = []
    counter = [0]

    def visit(v: str) -> None:
        work = [(v, iter(sorted(edges.get(v, ()))))]
        index[v] = low[v] = counter[0]
        counter[0] += 1
        st.append(v)
        on.add(v)
        while work:
            u, itr = work[-1]
            for w in itr:
                if w not in index:
                    index[w] = low[w] = counter[0]
                    counter[0] += 1
                    st.append(w)
                    on.add(w)
                    work.append((w, iter(sorted(edges.get(w, ())))))
                    break
                if w in on:
                    low[u] = min(low[u], index[w])
            else:
                work.pop()
                if work:
                    low[work[-1][0]] = min(low[work[-1][0]], low[u])
                if low[u] == index[u]:
                    comp = []
                    while True:
                        w = st.pop()
                        on.discard(w)
                        comp.append(w)
                        if w == u:
                            break
                    out.append(comp)

    for v in nodes:
        if v not in index:
            visit(v)
    return out


@dataclass
class NewModule:
    name: str
    items: list[str]
    imports: list[str] = field(default_factory=list)
    import_mods: dict[str, list[str]] = field(default_factory=dict)
    lines: int = 0
    group: str = ""
    is_module: bool = False
    est_finish: float = 0.0


def plan(lib: str, root_imports: list[str], items: dict[str, Item], *, group_depth: int | None,
         max_lines: int, standalone: set[str], no_merge: set[str] = frozenset(), split_by: str = "depth"
         ) -> tuple[list[NewModule], dict[str, list[str]]]:
    resolve_deps(lib, items)
    order = postorder(lib, root_imports, items)
    for k, m in enumerate(order):
        items[m].order = k
    real = [m for m in order]
    for m in standalone:
        if m not in items or items[m].umbrella:
            raise ConsolidateError(f"--standalone {m}: not an item of the library")
    # groups
    for m in real:
        it = items[m]
        if m in standalone:
            it.group = "!" + m
            continue
        parts = m.split(".")[1:-1]
        if not parts or m.rsplit(".", 1)[0] in no_merge:  # keeps its own module
            it.group = "!" + m
            continue
        if group_depth is not None:
            parts = parts[:group_depth]
        it.group = ".".join([lib, *parts])
    for g in {items[m].group for m in real}:
        kinds = {items[m].is_module for m in real if items[m].group == g}
        if len(kinds) > 1:
            raise ConsolidateError(f"group {g} mixes module-system files (`module`) with ordinary files")
    gedges: dict[str, set[str]] = defaultdict(set)
    for m in real:
        for d in items[m].deps:
            if items[d].group != items[m].group:
                gedges[items[m].group].add(items[d].group)
    groups = sorted({items[m].group for m in real}, key=lambda g: min(items[m].order for m in real if items[m].group == g))
    sccs = tarjan(groups, gedges)
    scc_of = {g: i for i, comp in enumerate(sccs) for g in comp}
    layer: dict[str, int] = {}
    for m in real:  # topological order
        it = items[m]
        k = 0
        if len(sccs[scc_of[it.group]]) > 1:
            for d in it.deps:
                dg = items[d].group
                if scc_of[dg] == scc_of[it.group]:
                    k = max(k, layer[d] if dg == it.group else layer[d] + 1)
        layer[m] = k
    # units: (group, layer), visited in a topological order of the unit graph
    by_gl: dict[tuple[str, int], list[str]] = defaultdict(list)
    for m in real:
        by_gl[(items[m].group, layer[m])].append(m)
    unit_of = {m: (items[m].group, layer[m]) for m in real}
    udeps: dict[tuple[str, int], set[tuple[str, int]]] = defaultdict(set)
    for m in real:
        udeps[unit_of[m]] |= {unit_of[d] for d in items[m].deps} - {unit_of[m]}
    first = {u: min(items[m].order for m in ms) for u, ms in by_gl.items()}
    units: list[tuple[str, int]] = []
    placed: set[tuple[str, int]] = set()
    pending = sorted(by_gl, key=lambda u: first[u])
    while pending:
        u = next(u for u in pending if udeps[u] <= placed)
        pending.remove(u)
        units.append(u)
        placed.add(u)
    # chunks; finish times estimate when each part can be built (in lines, plus a per-module cost)
    chunk_of: dict[str, int] = {}
    finish: list[float] = []
    modules: list[NewModule] = []
    group_modules: dict[str, list[NewModule]] = defaultdict(list)
    for u in units:
        ms = by_gl[u]
        inside = set(ms)
        total = sum(items[m].lines for m in ms)
        chunks: list[list[str]] = [ms]
        if max_lines and total > max_lines and len(ms) > 1:
            seq = ms
            if split_by == "depth":
                ready: dict[str, float] = {}
                for m in ms:  # topological order
                    deps = items[m].deps
                    ready[m] = max([finish[chunk_of[d]] for d in deps if d not in inside]
                                   + [ready[d] for d in deps if d in inside] + [0.0])
                seq = sorted(ms, key=lambda m: (ready[m], items[m].order))
            nchunks = math.ceil(total / max_lines)
            target = total / nchunks
            chunks, cur, acc, bound = [], [], 0, target
            for m in seq:
                if cur and acc + items[m].lines / 2 > bound and len(chunks) < nchunks - 1:
                    chunks.append(cur)
                    cur = []
                    bound += target
                cur.append(m)
                acc += items[m].lines
            chunks.append(cur)
            chunks = [sorted(ch, key=lambda m: items[m].order) for ch in chunks]
        for ch in chunks:
            cid = len(finish)
            for m in ch:
                chunk_of[m] = cid
            start = max([finish[chunk_of[d]] for m in ch for d in items[m].deps if chunk_of[d] != cid] + [0.0])
            lines = sum(items[m].lines for m in ch)
            finish.append(start + MODULE_COST + lines)
            nm = NewModule("", ch, lines=lines, group=u[0], est_finish=finish[-1])
            group_modules[u[0]].append(nm)
            modules.append(nm)
    # names
    umbrellas: dict[str, list[str]] = {}
    used: set[str] = set()
    for g in groups:
        mods = group_modules[g]
        if g.startswith("!"):
            mods[0].name = g[1:]
        elif len(mods) == 1 and g != lib:
            mods[0].name = g
        else:
            for k, nm in enumerate(mods, 1):
                nm.name = f"{g}.Part{k}"
            if g != lib:
                umbrellas[g] = [nm.name for nm in mods]
        for nm in mods:
            if nm.name in used:
                raise ConsolidateError(f"module name clash: {nm.name}")
            used.add(nm.name)
            for m in nm.items:
                items[m].new_module = nm.name
    clash = used & set(umbrellas)
    if clash:
        raise ConsolidateError(f"umbrella name clashes with a module: {sorted(clash)}")
    # imports
    pos = {nm.name: k for k, nm in enumerate(modules)}
    for nm in modules:
        ext: list[str] = []
        libmods: set[str] = set()
        mods: dict[str, set[str]] = defaultdict(set)
        nm.is_module = items[nm.items[0]].is_module
        for m in nm.items:
            it = items[m]
            for e in it.external:
                if e not in ext:
                    ext.append(e)
                mods[e] |= set(it.import_mods.get(e, []))
            for i in it.imports:
                if lib_prefix(lib, i):
                    for d in (it.deps & _expand_cache(lib, items, i)):
                        mods[items[d].new_module] |= set(it.import_mods.get(i, []))
            libmods |= {items[d].new_module for d in it.deps}
        libmods.discard(nm.name)
        nm.imports = ext + sorted(libmods, key=lambda x: pos[x])
        nm.import_mods = {i: sorted(mods[i]) for i in nm.imports if mods[i]}
    check_acyclic(modules)
    check_item_order(modules, items)
    return modules, umbrellas


def _expand_cache(lib: str, items: dict[str, Item], m: str) -> set[str]:
    """The items an import of ``m`` brings in (umbrellas expanded)."""
    if m not in items:
        return set()
    if not items[m].umbrella:
        return {m}
    out: set[str] = set()
    for i in items[m].imports:
        if lib_prefix(lib, i):
            out |= _expand_cache(lib, items, i)
    return out


def widening_risks(modules: list[NewModule], items: dict[str, Item]) -> list[dict]:
    """Identifiers of an item that a newly visible public declaration could capture.

    After merging, an item sees every item its module imports (transitively) and the items before
    it in its module, not only what it imported before. For each such newly visible item, a
    public declaration whose full name ends with the components an identifier of the item starts
    with (``IsBranch`` vs ``Halbeisen.IsBranch``) may make that identifier ambiguous or resolve
    differently. Local names cause false positives; instances and simp lemmas are not covered.
    """
    old: dict[str, set[str]] = {}

    def closure(m: str) -> set[str]:
        if m not in old:
            res: set[str] = set()
            for d in items[m].deps:
                res |= {d} | closure(d)
            old[m] = res
        return old[m]

    by_name = {nm.name: nm for nm in modules}
    mclos: dict[str, set[str]] = {}

    def mclosure(n: str) -> set[str]:
        if n not in mclos:
            res: set[str] = set()
            for i in by_name[n].imports:
                if i in by_name:
                    res |= {i} | mclosure(i)
            mclos[n] = res
        return mclos[n]

    index: dict[str, list[tuple[str, list[str]]]] = defaultdict(list)
    for m, it in items.items():
        for d in it.decls:
            if d.full and not d.private:
                index[d.full[-1]].append((m, d.full))
    risks: list[dict] = []
    for nm in modules:
        base: set[str] = set()
        for i in mclosure(nm.name):
            base.update(by_name[i].items)
        earlier: list[str] = []
        for x in nm.items:
            widened = (base | set(earlier)) - closure(x) - {x}
            earlier.append(x)
            if not widened:
                continue
            seen: set[tuple[str, str]] = set()
            for t in items[x].toks:
                if t.kind != "ident" or t.start < items[x].imports_end:
                    continue
                c = t.comps()
                for j, n in enumerate(c):
                    for w, full in index.get(n, ()):
                        if w in widened and c[: j + 1] == full[-(j + 1) :]:
                            key = (".".join(c[: j + 1]), ".".join(full))
                            if key not in seen:
                                seen.add(key)
                                risks.append({"item": x, "identifier": key[0], "now_visible": key[1], "from": w})
    return risks


def check_acyclic(modules: list[NewModule]) -> None:
    edges = {nm.name: {i for i in nm.imports} for nm in modules}
    names = set(edges)
    indeg = {n: 0 for n in names}
    for n, es in edges.items():
        for e in es:
            if e in names:
                indeg[n] += 1
    rev: dict[str, list[str]] = defaultdict(list)
    for n, es in edges.items():
        for e in es:
            if e in names:
                rev[e].append(n)
    ready = [n for n in names if indeg[n] == 0]
    done = 0
    while ready:
        n = ready.pop()
        done += 1
        for m in rev[n]:
            indeg[m] -= 1
            if indeg[m] == 0:
                ready.append(m)
    if done != len(names):
        raise ConsolidateError("internal error: the new module graph has a cycle")


def check_item_order(modules: list[NewModule], items: dict[str, Item]) -> None:
    for nm in modules:
        pos = {m: k for k, m in enumerate(nm.items)}
        for m in nm.items:
            for d in items[m].deps:
                if d in pos and pos[d] >= pos[m]:
                    raise ConsolidateError(f"internal error: {m} precedes its import {d} in {nm.name}")


# --------------------------------------------------------------------------------------------
# Private renaming


@dataclass
class Rename:
    item: str
    old: str
    new: str
    reason: str
    occurrences: int = 0


def ident_comps(it: Item) -> set[str]:
    out: set[str] = set()
    for t in it.toks:
        if t.kind in ("ident", "dotident"):
            out.update(t.comps())
    return out


def plan_renames(modules: list[NewModule], items: dict[str, Item]) -> dict[str, list[tuple[Decl, str, str]]]:
    """Decide which private declarations to rename. Returns item -> [(decl, new last comp, reason)]."""
    declared_by: dict[str, set[str]] = defaultdict(set)  # last comp -> items declaring it
    for it in items.values():
        for d in it.decls:
            if d.full:
                declared_by[d.full[-1]].add(it.module)
    out: dict[str, list[tuple[Decl, str, str]]] = defaultdict(list)
    for nm in modules:
        if len(nm.items) < 2:
            continue
        comps = {m: ident_comps(items[m]) for m in nm.items}
        allcomps = set().union(*comps.values())
        taken = set(allcomps)
        for m in nm.items:
            it = items[m]
            seen_here: set[str] = set()
            for d in it.decls:
                if not d.private or not d.full:
                    continue
                n = d.full[-1]
                if n in seen_here:
                    continue
                others = [o for o in nm.items if o != m and n in comps[o]]
                elsewhere = declared_by[n] - {m}
                if not others and not elsewhere:
                    continue
                if n.startswith("«") or not re.fullmatch(r"[^\s.]+", n):
                    raise ConsolidateError(f"{m}: cannot rename private {n!r}")
                reason = (
                    f"`{n}` also occurs in {others[0]}" if others else f"`{n}` is also declared in {sorted(elsewhere)[0]}"
                )
                stem = re.sub(r"[^A-Za-z0-9_]", "_", it.stem)
                new = f"{n}_{stem}"
                k = 2
                while new in taken:
                    new = f"{n}_{stem}_{k}"
                    k += 1
                taken.add(new)
                seen_here.add(n)
                out[m].append((d, new, reason))
    return out


def rename_edits(it: Item, decl: Decl, new: str) -> list[tuple[int, int, str]]:
    full = decl.full
    n = full[-1]
    field_ok = len(decl.rel) >= 2
    edits = []
    for t in it.toks:
        if t.kind not in ("ident", "dotident") or t.start < it.imports_end:
            continue
        comps = t.comps()
        if t.kind == "ident":
            hit = None
            cs = comps[1:] if comps[0] == "_root_" else comps
            off = 1 if comps[0] == "_root_" else 0
            for j in range(len(cs)):
                if cs[j] == n and cs[: j + 1] == full[-(j + 1) :] and (off == 0 or j + 1 == len(full)):
                    hit = j + off
                    break
            if hit is None and field_ok:
                for j in range(1, len(comps)):
                    if comps[j] == n:
                        hit = j
                        break
        else:
            hit = 0 if (field_ok and comps[0] == n) else None
        if hit is None:
            continue
        comps[hit] = new
        txt = ("." if t.kind == "dotident" else "") + ".".join(comps)
        edits.append((t.start, t.end, txt))
    return edits


# --------------------------------------------------------------------------------------------
# Rendering


def item_title(doc: str | None) -> str:
    if not doc:
        return ""
    for line in doc.splitlines():
        s = line.strip()
        if s.startswith("# "):
            return s[2:].strip()
    return ""


def transform_doc(doc: str) -> tuple[str, str | None]:
    """Strip the authorship paragraph and demote headings. Returns (new doc, writer)."""
    doc, who = strip_disclosure(doc)
    body = doc[3:-2]
    lines = body.split("\n")
    out, fence = [], False
    for ln in lines:
        if ln.lstrip().startswith("```"):
            fence = not fence
        if not fence and re.match(r"#+ ", ln):
            ln = "#" + ln
        out.append(ln)
    body = "\n".join(out).rstrip()
    body = re.sub(r"\n{3,}", "\n\n", body)
    return "/-!" + body + "\n-/", who


def section_name(stem: str) -> str:
    return stem if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_']*", stem) else "item_" + re.sub(r"\W", "_", stem)


def strip_disclosure(doc: str) -> tuple[str, str | None]:
    """Remove the authorship paragraph from a ``/-! … -/`` comment; return it and the writer."""
    m = DISCLOSURE_RE.search(doc)
    if not m:
        if "This file was written by" in doc:
            raise ConsolidateError("unrecognised authorship paragraph: " + doc[doc.index("This file was"):][:200])
        return doc, None
    who = " ".join(m.group("who").split()) + "\0" + " ".join(m.group("dir").split())
    doc = doc[: m.start()].rstrip() + "\n" + doc[m.end() :].lstrip()
    doc = re.sub(r"\n{3,}", "\n\n", doc)
    return re.sub(r"\s*\n-/$", "\n-/", doc), who


def render_item(it: Item, edits: list[tuple[int, int, str]]) -> tuple[str, str | None]:
    text = it.text
    edits = list(edits)
    extra_who = None
    for t in it.toks:  # authorship paragraphs in other `/-!` comments of the item
        if t.kind == "moddoc" and t is not it.moddoc and "This file was written by" in t.text:
            new, w = strip_disclosure(t.text)
            extra_who = extra_who or w
            edits.append((t.start, t.end, new))
    for s, e, r in sorted(edits, reverse=True):
        if it.moddoc is not None and s < it.moddoc.end and e > it.moddoc.start:
            raise ConsolidateError(f"{it.module}: an edit overlaps the module docstring")
        text = text[:s] + r + text[e:]
    # rebase the module docstring's offsets past the edits made before it
    shift = sum(len(r) - (e - s) for s, e, r in edits if it.moddoc is not None and e <= it.moddoc.start)
    if it.moddoc is not None and shift:
        it = Item(**{**it.__dict__, "moddoc": Tok("moddoc", it.moddoc.text, it.moddoc.start + shift,
                                                   it.moddoc.end + shift, it.moddoc.col)})
    who = extra_who
    doc = ""
    if it.moddoc is not None:
        pre = text[it.imports_end : it.moddoc.start]
        doc, who0 = transform_doc(it.moddoc.text)
        who = who0 or who
        body = pre.strip() + "\n\n" + text[it.moddoc.end :].strip() if pre.strip() else text[it.moddoc.end :].strip()
    else:
        body = text[it.imports_end :].strip()
    closers = []
    for kind, nm in reversed(it.open_scopes):
        if kind == "mutual":
            raise ConsolidateError(f"{it.module}: unclosed mutual block")
        closers.append(f"end {nm}" if nm else "end")
    sec = section_name(it.stem)
    parts = [f"section {sec}", ""]
    if doc:
        parts += [doc, ""]
    parts.append(body)
    if closers:
        parts += ["", *closers]
    parts += ["", f"end {sec}"]
    return "\n".join(parts), who


def disclosure(writers: set[str]) -> str:
    gen = (
        f"This file was assembled by `{GENERATOR}`, a generator written by Claude (Anthropic's AI model) "
        "working under the direction of David R. MacIver, who reviews it and is responsible for it."
    )
    if not writers:
        return gen
    by_dir: dict[str, list[str]] = defaultdict(list)
    for w in sorted(writers):
        who, d = w.split("\0")
        by_dir[d].append(who)
    sents = []
    for d, whos in by_dir.items():
        names = whos[0] if len(whos) == 1 else ", ".join(whos[:-1]) + " and " + whos[-1]
        sents.append(
            f"The items collected here were written by {names} working under the direction of {d}, "
            "who reviews them and is responsible for them."
        )
    return " ".join(sents) + " " + gen


def wrap(s: str, width: int = 110) -> str:
    out = []
    for para in s.split("\n"):
        if len(para) <= width or para.startswith(("*", " ")):
            out.append(para)
            continue
        line = ""
        for w in para.split(" "):
            if line and len(line) + 1 + len(w) > width:
                out.append(line)
                line = w
            else:
                line = f"{line} {w}" if line else w
        out.append(line)
    return "\n".join(out)


def render_module(nm: NewModule, items: dict[str, Item], header: str, bodies: dict[str, str],
                  writers: set[str], nparts: int, part: int) -> str:
    title = f"`{nm.name}`" + (f" (part {part} of {nparts})" if nparts > 1 else "")
    listing = []
    for m in nm.items:
        t = item_title(items[m].moddoc.text if items[m].moddoc else None)
        listing.append(f"* `{m}`" + (f": {t}" if t else ""))
    doc = [
        "/-!",
        f"# {title}",
        "",
        wrap(f"This module consolidates {len(nm.items)} item{'s' if len(nm.items) != 1 else ''} of the library, "
             "each in its own section, in dependency order:"),
        "",
        *listing,
        "",
        wrap(disclosure(writers)),
        "-/",
    ]
    imports = [render_import(i, nm.import_mods.get(i, [])) for i in nm.imports]
    pre = [header.rstrip()] if header else []
    if nm.is_module:
        pre += ["module", ""]
    return "\n".join([*pre, *imports, "", *doc, "", "\n\n".join(bodies[m] for m in nm.items), ""])


def render_import(name: str, mods: list[str]) -> str:
    order = ["public", "meta", "private"]
    pre = " ".join(x for x in order if x in mods)
    return (pre + " " if pre else "") + "import " + ("all " if "all" in mods else "") + name


def render_umbrella(name: str, parts: list[str], header: str, is_module: bool = False) -> str:
    doc = [
        "/-!",
        f"# `{name}`",
        "",
        wrap(f"This umbrella imports the {len(parts)} parts of `{name}`."),
        "",
        wrap(
            f"This file was generated by `{GENERATOR}`, a generator written by Claude (Anthropic's AI model) "
            "working under the direction of David R. MacIver, who reviews it and is responsible for it."
        ),
        "-/",
    ]
    pre = [header.rstrip(), *(["module", ""] if is_module else [])]
    imp = "public import" if is_module else "import"
    return "\n".join([*pre, *[f"{imp} {p}" for p in parts], "", *doc, ""])


def contains_sorry(text: str) -> bool:
    return any(t.kind == "ident" and "sorry" in t.comps() for t in lex(text))


# --------------------------------------------------------------------------------------------
# Driver


@dataclass
class Result:
    files: dict[str, str]  # relative path -> content
    map: dict
    summary: str


def consolidate(src: Path, lib: str, *, group_depth: int | None = None, max_lines: int = 0,
                standalone: set[str] | frozenset[str] = frozenset(), header: str | None = None,
                no_merge: set[str] | frozenset[str] = frozenset(), split_by: str = "depth") -> Result:
    root_imports, items = load_library(src, lib)
    modules, umbrellas = plan(lib, root_imports, items, group_depth=group_depth, max_lines=max_lines,
                              standalone=set(standalone), no_merge=set(no_merge), split_by=split_by)
    risks = widening_risks(modules, items)
    real = [m for m in items if not items[m].umbrella]
    if header is None:
        headers = {" ".join(items[m].header.split()) if items[m].header else None for m in real}
        if None in headers:
            raise ConsolidateError("some items have no copyright header: "
                                   + ", ".join(sorted(m for m in real if not items[m].header))[:500])
        if len(headers) != 1:
            raise ConsolidateError(f"items have {len(headers)} different copyright headers; pass --header-file")
        header = next(items[m].header for m in real)
    renames = plan_renames(modules, items)
    rename_log: list[Rename] = []
    bodies: dict[str, str] = {}
    writers_of: dict[str, str | None] = {}
    for m in real:
        it = items[m]
        edits: list[tuple[int, int, str]] = []
        for d, new, reason in renames.get(m, []):
            es = rename_edits(it, d, new)
            edits += es
            rename_log.append(Rename(m, ".".join(d.full), new, reason, len(es)))
        spans = sorted(edits)
        for a, b in zip(spans, spans[1:]):
            if a[1] > b[0]:
                raise ConsolidateError(f"{m}: overlapping renames at offset {b[0]}")
        # merge edits on the same token (two renamed components of one identifier)
        merged: dict[tuple[int, int], str] = {}
        for s, e, r in edits:
            if (s, e) in merged:
                a, b2 = split_name(merged[(s, e)].lstrip(".")), split_name(r.lstrip("."))
                orig = split_name(it.text[s:e].lstrip("."))
                comb = [x if x != o else y for x, y, o in zip(a, b2, orig)]
                merged[(s, e)] = ("." if r.startswith(".") else "") + ".".join(comb)
            else:
                merged[(s, e)] = r
        bodies[m], writers_of[m] = render_item(it, [(s, e, r) for (s, e), r in merged.items()])
    files: dict[str, str] = {}
    group_sizes: dict[str, int] = defaultdict(int)
    for nm in modules:
        group_sizes[nm.group] += 1
    seen_in_group: dict[str, int] = defaultdict(int)
    for nm in modules:
        seen_in_group[nm.group] += 1
        writers = {w for m in nm.items if (w := writers_of[m])}
        if nm.items == [nm.name]:  # an item kept in its own module: only its imports change
            it = items[nm.name]
            pre = [it.header.rstrip()] if it.header else []
            if nm.is_module:
                pre += ["module", ""]
            order: list[str] = []  # the item's own import order, each import rewritten
            for i in it.imports:
                news = [i] if not lib_prefix(lib, i) else sorted(
                    {items[d].new_module for d in _expand_cache(lib, items, i)} - {nm.name},
                    key=[x.name for x in modules].index)
                order += [x for x in news if x not in order]
            assert set(order) == set(nm.imports), (nm.name, order, nm.imports)
            imports = [render_import(i, nm.import_mods.get(i, [])) for i in order]
            text = "\n".join([*pre, *imports, it.text[it.imports_end :].rstrip("\n").lstrip("\n")]) + "\n"
            text = text.replace(imports[-1] + "\n" if imports else "\0", (imports[-1] + "\n\n") if imports else "", 1)
        else:
            text = render_module(nm, items, header, bodies, writers, group_sizes[nm.group], seen_in_group[nm.group])
        files[nm.name.replace(".", "/") + ".lean"] = text
    for u, parts in umbrellas.items():
        is_mod = any(nm.is_module for nm in modules if nm.name in parts)
        files[u.replace(".", "/") + ".lean"] = render_umbrella(u, parts, header, is_mod)
    top: list[str] = []
    for nm in modules:
        t = nm.group[1:] if nm.group.startswith("!") else nm.group if nm.group in umbrellas else nm.name
        if nm.group == lib:
            t = nm.name
        if t not in top:
            top.append(t)
    files[f"{lib}.lean"] = "".join(f"import {t}\n" for t in top)
    bad = [p for p, txt in files.items() if contains_sorry(txt)]
    if bad:
        raise ConsolidateError(f"output would contain `sorry`: {bad}")
    # map
    umb_old: dict[str, list[str]] = {}
    for m, it in items.items():
        if it.umbrella:
            cover: set[str] = set()
            stack = [m]
            while stack:
                x = stack.pop()
                for i in items[x].imports if x in items else []:
                    if i in items:
                        if items[i].umbrella:
                            stack.append(i)
                        else:
                            cover.add(items[i].new_module)
            umb_old[m] = sorted(cover)
    mp = {
        "library": lib,
        "options": {"group_depth": group_depth, "max_lines": max_lines, "standalone": sorted(standalone),
                    "no_merge": sorted(no_merge), "split_by": split_by},
        "modules": {m: items[m].new_module for m in sorted(real)},
        "umbrellas": dict(sorted(umb_old.items())),
        "new_modules": [
            {"name": nm.name, "file": nm.name.replace(".", "/") + ".lean", "items": nm.items,
             "imports": nm.imports, "item_lines": nm.lines, "est_finish": nm.est_finish,
             "lines": files[nm.name.replace(".", "/") + ".lean"].count("\n")}
            for nm in modules
        ],
        "new_umbrellas": umbrellas,
        "private_renames": [r.__dict__ for r in rename_log],
        "widening_risks": risks,
    }
    biggest = max(modules, key=lambda nm: nm.lines)
    anon = [m for m in real if any(d.anonymous_instance for d in items[m].decls)]
    summary = "\n".join([
        f"{lib}: {len(real)} items and {len(items) - len(real)} umbrellas -> {len(modules)} modules "
        f"+ {len(umbrellas)} umbrellas + root",
        f"largest module: {biggest.name} ({biggest.lines} item lines, {len(biggest.items)} items); "
        f"estimated critical path {max(nm.est_finish for nm in modules):.0f} lines "
        f"(of {sum(nm.lines for nm in modules)}; {MODULE_COST} per module)",
        f"private renames: {len(rename_log)} declarations in {len({r.item for r in rename_log})} items, "
        f"{sum(r.occurrences for r in rename_log)} occurrences",
        f"widening risks: {len(risks)} identifiers in {len({r['item'] for r in risks})} items could be captured "
        "by newly visible declarations (see the map's widening_risks)",
        *( [f"note: anonymous private instances (not renamable) in: {', '.join(anon)}"] if anon else []),
    ])
    return Result(files, mp, summary)


def write_out(res: Result, out: Path, lib: str, src: Path | None) -> None:
    for rel, txt in res.files.items():
        p = out / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(txt, encoding="utf-8")
    if src is not None:  # copy non-Lean files of the tree
        for f in sorted((src / lib).rglob("*")):
            if f.is_file() and f.suffix != ".lean":
                dst = out / f.relative_to(src)
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(f, dst)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0],
                                 formatter_class=argparse.RawDescriptionHelpFormatter,
                                 epilog="See the module docstring of this script for the full rules.")
    ap.add_argument("--lib", required=True, help="library name: the root is <src>/<lib>.lean, the tree <src>/<lib>/")
    ap.add_argument("--src", type=Path, required=True, help="directory containing <lib>.lean and <lib>/")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--out", type=Path, help="output directory (receives <lib>.lean and <lib>/)")
    g.add_argument("--in-place", action="store_true",
                   help="replace the .lean files of <src>/<lib>* by the output (non-Lean files are kept)")
    ap.add_argument("--force", action="store_true", help="allow --out to be a non-empty directory "
                    "(its <lib>.lean and <lib>/ are removed first)")
    ap.add_argument("--group-depth", type=int, default=None, metavar="N",
                    help="group by the first N directory components below <lib>/ (default: the full directory)")
    ap.add_argument("--max-lines", type=int, default=0, metavar="N",
                    help="split a module whose items exceed N lines into parts (default 0: never)")
    ap.add_argument("--split-by", choices=["depth", "book"], default="depth",
                    help="how --max-lines cuts a module: 'depth' (default) sorts its items by the estimated time "
                    "at which the parts they import are built, so early parts depend only on early parts "
                    "elsewhere and build in parallel with later ones; 'book' cuts the book order")
    ap.add_argument("--standalone", action="append", default=[], metavar="MODULE",
                    help="keep this item in a module of its own, under its old name (repeatable)")
    ap.add_argument("--no-merge", action="append", default=[], metavar="DIR",
                    help="module prefix of a directory (e.g. Halbeisen.Glossary) whose files directly in it keep "
                    "their own modules (subdirectories are grouped as usual) (repeatable)")
    ap.add_argument("--exceptions", type=Path, help="file listing --standalone modules, one per line (# comments)")
    ap.add_argument("--header-file", type=Path, help="copyright header to use instead of the items' common one")
    ap.add_argument("--map", type=Path, help="where to write the JSON map (default <out>/<lib>.consolidation.json; "
                    "with --in-place, required)")
    ap.add_argument("--dry-run", action="store_true", help="plan and check, print the summary, write nothing")
    a = ap.parse_args(argv)
    standalone = set(a.standalone)
    if a.exceptions:
        for ln in a.exceptions.read_text().splitlines():
            ln = ln.split("#", 1)[0].strip()
            if ln:
                standalone.add(ln)
    header = a.header_file.read_text() if a.header_file else None
    try:
        res = consolidate(a.src, a.lib, group_depth=a.group_depth, max_lines=a.max_lines,
                          standalone=standalone, header=header, no_merge=set(a.no_merge), split_by=a.split_by)
    except ConsolidateError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    print(res.summary)
    if a.dry_run:
        return 0
    if a.out is None and not a.in_place:
        print("error: one of --out, --in-place or --dry-run is required", file=sys.stderr)
        return 2
    if a.in_place:
        if a.map is None:
            print("error: --in-place needs --map (outside the library tree)", file=sys.stderr)
            return 2
        with tempfile.TemporaryDirectory(dir=a.src) as tmp:
            write_out(res, Path(tmp), a.lib, None)
            for f in (a.src / a.lib).rglob("*.lean"):
                f.unlink()
            (a.src / f"{a.lib}.lean").unlink()
            for f in sorted(Path(tmp).rglob("*.lean")):
                dst = a.src / f.relative_to(tmp)
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.move(f, dst)
            for d in sorted((a.src / a.lib).rglob("*"), reverse=True):
                if d.is_dir() and not any(d.iterdir()):
                    d.rmdir()
        out_desc = str(a.src)
    else:
        out = a.out
        if out.exists() and any(out.iterdir()):
            if not a.force:
                print(f"error: {out} is not empty (use --force to replace its {a.lib}.lean and {a.lib}/)",
                      file=sys.stderr)
                return 1
            shutil.rmtree(out / a.lib, ignore_errors=True)
            (out / f"{a.lib}.lean").unlink(missing_ok=True)
        out.mkdir(parents=True, exist_ok=True)
        write_out(res, out, a.lib, a.src)
        out_desc = str(out)
    mp = a.map or (a.out / f"{a.lib}.consolidation.json")
    mp.parent.mkdir(parents=True, exist_ok=True)
    mp.write_text(json.dumps(res.map, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"wrote {len(res.files)} files to {out_desc}; map {mp}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
