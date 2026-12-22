"""Plan textbook module groupings and report potential name collisions.

    uv run tools/consolidate_textbook.py --lib Halbeisen --src lean/Textbooks --map work/modules.json

The plan lists the proposed imports, dependency order, duplicate declarations,
private renames and capture risks. With --ilean-dir it can use the built
library to identify which occurrences refer to each declaration. Review the
plan before editing any files. The only output file is the optional JSON map.
"""

from __future__ import annotations

import argparse
import json
import math
import re
import sys
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path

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
    kw: str = ""  # the declaration keyword (theorem, def, ...)
    kw_tok: int = -1  # index of the keyword token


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
                    it.decls.append(Decl([], [], True, -1, anonymous_instance=True, kw="instance", kw_tok=i))
                continue
            rel = nm.comps()
            full = rel[1:] if rel[0] == "_root_" else ns() + rel
            it.decls.append(Decl(full, rel, private, code[r], kw=t.text, kw_tok=i))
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
    LIB[0] = lib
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
    # old modules that survive unchanged: items kept under their own name, and old umbrellas that
    # import only such modules (e.g. a glossary umbrella over unmerged glossary files)
    preserved = {nm.name for nm in modules if nm.items == [nm.name]}
    new_names = {nm.name for nm in modules} | set(umbrellas)
    changed = True
    while changed:
        changed = False
        for m, it in items.items():
            if it.umbrella and m not in preserved and m not in new_names and all(
                    i in preserved for i in it.imports if lib_prefix(lib, i)):
                preserved.add(m)
                changed = True
    PRESERVED_UMBRELLAS.clear()
    PRESERVED_UMBRELLAS.update(m for m in preserved if items[m].umbrella)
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
                    for t in import_targets(lib, items, i):
                        mods[t] |= set(it.import_mods.get(i, []))
                        libmods.add(t)
        libmods.discard(nm.name)
        nm.imports = ext + sorted(libmods, key=lambda x: pos.get(x, -1))
        nm.import_mods = {i: sorted(mods[i]) for i in nm.imports if mods[i]}
    check_acyclic(modules)
    check_item_order(modules, items)
    return modules, umbrellas


PRESERVED_UMBRELLAS: set[str] = set()  # set by `plan`
LIB: list[str] = [""]  # the library being planned, set by `plan`


def import_targets(lib: str, items: dict[str, Item], i: str) -> set[str]:
    """The new modules an old import of ``i`` becomes."""
    if i in PRESERVED_UMBRELLAS:
        return {i}
    return {items[d].new_module for d in _expand_cache(lib, items, i)}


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


def module_closure(modules: list[NewModule], items: dict[str, Item]):
    """A function giving the new modules a new module imports, transitively (through preserved umbrellas)."""
    by_name = {nm.name: nm for nm in modules}
    mclos: dict[str, set[str]] = {}

    def targets(i: str) -> set[str]:
        if i in by_name:
            return {i}
        if i in PRESERVED_UMBRELLAS:
            return {items[d].new_module for d in _expand_cache(LIB[0], items, i)}
        return set()

    def mclosure(n: str) -> set[str]:
        if n not in mclos:
            res: set[str] = set()
            for i in by_name[n].imports:
                for t in targets(i):
                    res |= {t} | mclosure(t)
            mclos[n] = res
        return mclos[n]

    return mclosure


def visible_items(modules: list[NewModule], items: dict[str, Item]) -> dict[str, set[str]]:
    """For each item, the items it sees after merging: earlier items of its module and every item of
    the modules its module imports, transitively."""
    by_name = {nm.name: nm for nm in modules}
    mclosure = module_closure(modules, items)
    out: dict[str, set[str]] = {}
    for nm in modules:
        base: set[str] = set()
        for i in mclosure(nm.name):
            base.update(by_name[i].items)
        earlier: list[str] = []
        for x in nm.items:
            out[x] = base | set(earlier)
            earlier.append(x)
    return out


def duplicate_theorems(modules: list[NewModule], items: dict[str, Item], order: list[str]) -> dict[str, list[tuple[Decl, str]]]:
    """Public theorems declared under the same name by several items.

    Lean accepts importing two modules that both declare a theorem of the same name (it keeps the
    first in import order, which is the order of ``order``), but not two such declarations in one
    module, nor one that redeclares an imported name. After merging, a later copy whose item can
    see an earlier copy is removed; the earlier copy is the one the library used before, so the
    environment is unchanged. When the copies' statements read differently (other binders, say),
    Lean's environment held the statement of the copy imported last; that copy stays public and
    every earlier copy that a later copy would now see is made private to its item under a new
    name, so that item's own uses keep their meaning (refused if another item that named that
    copy cannot see the public one: keep the last copy's item in a module of its own with
    ``--standalone`` instead, so that it does not see the earlier copy). Returns item -> [(declaration, item holding the kept copy, whether the statements read
    the same)].
    Duplicate names that are not theorems are refused.
    """
    pos = {m: k for k, m in enumerate(order)}
    by: dict[str, list[tuple[str, Decl]]] = defaultdict(list)
    for m in order:
        for d in items[m].decls:
            if d.full and not d.private:
                by[".".join(d.full)].append((m, d))
    vis = visible_items(modules, items)
    out: dict[str, list[tuple[Decl, str]]] = defaultdict(list)
    for name, copies in by.items():
        if len({m for m, _ in copies}) < 2:
            continue
        if any(d.kw not in ("theorem", "lemma") for _, d in copies):
            raise ConsolidateError(f"{name} is declared by several items and is not a theorem: {copies}")
        copies.sort(key=lambda c: pos[c[0]])
        if len({statement(items[m], d) for m, d in copies}) > 1:
            # Different statements under one name. On import, Lean keeps the constant of the copy
            # imported last (and records the module of the first), so the library exposed the last
            # copy's statement: that copy stays public and the others become private to their items.
            last = copies[-1][0]
            for k, (m, d) in enumerate(copies[:-1]):
                if any(m in vis[y] for y, _ in copies[k + 1 :]):  # a later copy would see it
                    out[m].append((d, last, False))
            continue
        kept = [copies[0]]
        for m, d in copies[1:]:
            seen = [(k, kd) for k, kd in kept if k in vis[m]]
            if seen:
                out[m].append((d, seen[0][0], True))
            else:
                kept.append((m, d))
    return out


def statement(it: Item, d: Decl) -> str:
    """The tokens of a declaration from its name to its `:=` (or `where`, `|`), space-separated."""
    toks, out, depth = it.toks, [], 0
    for i in range(d.tok, len(toks)):
        t = toks[i]
        if not t.code:
            continue
        if t.text in "([{⟨":
            depth += 1
        elif t.text in ")]}⟩":
            depth -= 1
        nxt = toks[i + 1] if i + 1 < len(toks) else None
        if depth == 0 and ((t.text == ":" and nxt is not None and nxt.text == "=" and nxt.start == t.end)
                           or t.text in ("where", "|")):
            break
        out.append(t.text)
    return " ".join(out)


def doc_of(it: Item, d: Decl) -> Tok | None:
    """The doc comment of a declaration, if any."""
    a, _ = decl_span(it, d)
    for t in it.toks:
        if t.start == a and t.kind == "doc":
            return t
    return None


def modifiers_start(it: Item, d: Decl) -> int:
    """Offset where `private` would go: before the declaration's modifiers (after doc and attributes)."""
    i, start = d.kw_tok - 1, it.toks[d.kw_tok].start
    while i >= 0 and it.toks[i].kind == "ident" and it.toks[i].text in MODIFIERS:
        start = it.toks[i].start
        i -= 1
    return start


def decl_span(it: Item, d: Decl) -> tuple[int, int]:
    """The text of a declaration command: its doc comment, attributes and modifiers, up to the next
    token at column 0 on a later line."""
    toks = it.toks
    i = d.kw_tok - 1
    start = toks[d.kw_tok].start
    while i >= 0:
        t = toks[i]
        if t.kind == "ident" and t.text in MODIFIERS:
            start = t.start
        elif t.kind == "doc":
            start = t.start
            break
        elif t.text == "]":  # an attribute list `@[...]`
            j = i
            while j >= 0 and not (toks[j].text == "[" and j > 0 and toks[j - 1].text == "@"):
                j -= 1
            if j < 0:
                break
            i = j - 1
            start = toks[i].start
            i -= 1
            continue
        else:
            break
        i -= 1
    line_end = it.text.find("\n", toks[d.kw_tok].start)
    end = len(it.text)
    for t in toks[d.kw_tok + 1 :]:
        if t.col == 0 and t.start > line_end:
            end = t.start
            break
    return start, end


def widening_risks(modules: list[NewModule], items: dict[str, Item], hits: list | None = None) -> list[dict]:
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
    mclosure = module_closure(modules, items)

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
            for ti, t in enumerate(items[x].toks):
                if t.kind != "ident" or t.start < items[x].imports_end:
                    continue
                c = t.comps()
                for j, n in enumerate(c):
                    for w, full in index.get(n, ()):
                        if w in widened and c[: j + 1] == full[-(j + 1) :]:
                            if hits is not None:
                                hits.append((x, ti, ".".join(full)))
                            key = (".".join(c[: j + 1]), ".".join(full))
                            if key not in seen:
                                seen.add(key)
                                risks.append({"item": x, "identifier": key[0], "now_visible": key[1], "from": w})
    return risks


def load_ilean_refs(ilean_dir: Path, module: str) -> dict[tuple[int, int], str] | None:
    """(line, UTF-16 column) of each constant reference recorded in a module's ``.ilean`` file
    (written by Lean when the module was built), mapped to the constant's name."""
    f = ilean_dir.joinpath(*module.split(".")).with_suffix(".ilean")
    if not f.is_file():
        return None
    refs = json.loads(f.read_text(encoding="utf-8"))["references"]
    out: dict[tuple[int, int], str] = {}
    for key, info in zip(refs[::2], refs[1::2]):
        if isinstance(key, list) and key and key[0] == 0:  # a constant: [0, module, name]
            for u in info.get("usages", []):
                out[(u[0], u[1])] = key[2]
    return out


def lsp_pos(text: str, offset: int) -> tuple[int, int]:
    line = text.count("\n", 0, offset)
    start = text.rfind("\n", 0, offset) + 1
    return line, len(text[start:offset].encode("utf-16-le")) // 2


def capture_fixes(items: dict[str, Item], hits: list, ilean_dir: Path) -> tuple[dict, list[dict], list[dict]]:
    """Qualify identifiers that a newly visible library declaration would capture.

    For each flagged occurrence, the item's ``.ilean`` from the build of the original tree says
    which constant Lean resolved it to. If that constant is not the capturing declaration, the
    occurrence is rewritten to ``_root_.<constant>`` (followed by any remaining components), which
    resolves exactly as before. Occurrences with no recorded constant (a local name, a binder) are
    left alone, as are references to private constants (which cannot be written absolutely).
    Returns item -> [(start, end, replacement)], the log of rewrites, and the occurrences left.
    """
    edits: dict[str, list[tuple[int, int, str]]] = defaultdict(list)
    log: list[dict] = []
    left: list[dict] = []
    cache: dict[str, dict | None] = {}
    done: set[tuple[str, int]] = set()
    for x, ti, cap in hits:
        if (x, ti) in done:
            continue
        done.add((x, ti))
        it = items[x]
        if x not in cache:
            cache[x] = load_ilean_refs(ilean_dir, x)
        refs = cache[x]
        t = it.toks[ti]
        rec = {"item": x, "identifier": t.text, "captured_by": cap, "line": lsp_pos(it.text, t.start)[0] + 1}
        if refs is None:
            left.append({**rec, "why": "no .ilean for the item"})
            continue
        const = refs.get(lsp_pos(it.text, t.start))
        if const is None or const == cap:
            continue  # not a constant (a local or binder name), or already that declaration
        if isPrivateName(const):
            left.append({**rec, "why": f"resolved to a private constant {const}"})
            continue
        c, cc = t.comps(), split_name(const)
        k = max((k for k in range(len(c)) if c[: k + 1] == cc[-(k + 1) :]), default=None)
        if k is None:
            left.append({**rec, "why": f"resolved to {const}, which the identifier does not name"})
            continue
        new = ".".join(["_root_", *cc, *c[k + 1 :]])
        edits[x].append((t.start, t.end, new))
        log.append({**rec, "was": const, "now": new})
    return edits, log, left


def usage_positions(ilean_dir: Path | None, item: str, const: str) -> set[tuple[int, int]] | None:
    """Start positions of the uses of constant ``const`` recorded in ``item``'s .ilean (None: no .ilean)."""
    f = ilean_dir.joinpath(*item.split(".")).with_suffix(".ilean") if ilean_dir else None
    if f is None or not f.is_file():
        return None
    refs = json.loads(f.read_text(encoding="utf-8"))["references"]
    out: set[tuple[int, int]] = set()
    for k, v in zip(refs[::2], refs[1::2]):
        if isinstance(k, list) and k and k[0] == 0 and k[2] == const:
            out |= {(u[0], u[1]) for u in v.get("usages", [])}
    return out


def refs_to(ilean_dir: Path | None, item: str, module: str, name: str) -> bool:
    """Does ``item``'s .ilean record a reference to constant ``name`` of ``module``?"""
    f = ilean_dir.joinpath(*item.split(".")).with_suffix(".ilean") if ilean_dir else None
    if f is None or not f.is_file():
        return False
    refs = json.loads(f.read_text(encoding="utf-8"))["references"]
    return any(isinstance(k, list) and k[:3] == [0, module, name] for k in refs[::2])


def isPrivateName(n: str) -> bool:
    return n.startswith("_private.")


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


def rename_edits(it: Item, decl: Decl, new: str, usages: set[tuple[int, int]] | None = None
                 ) -> list[tuple[int, int, str]]:
    """Rewrite the declaration's name and its uses in the item. With ``usages`` (the positions where
    Lean recorded a use of the constant, from the item's .ilean), an occurrence is rewritten only if
    Lean resolved it to this constant; otherwise the textual rules of the module docstring apply."""
    full = decl.full
    n = full[-1]
    field_ok = len(decl.rel) >= 2 or usages is not None
    edits = []
    for k, t in enumerate(it.toks):
        if t.kind not in ("ident", "dotident") or t.start < it.imports_end:
            continue
        comps = t.comps()
        hit = None
        if t.kind == "ident":
            cs = comps[1:] if comps[0] == "_root_" else comps
            off = 1 if comps[0] == "_root_" else 0
            for j in range(len(cs)):
                if cs[j] == n and cs[: j + 1] == full[-(j + 1) :] and (off == 0 or j + 1 == len(full)):
                    hit = j + off
                    break
            if hit is not None and usages is not None and k != decl.tok and lsp_pos(it.text, t.start) not in usages:
                hit = None
            if hit is None and field_ok:
                for j in range(1, len(comps)):
                    if comps[j] == n:
                        cstart = t.start + sum(len(c) + 1 for c in comps[:j])
                        if usages is None or lsp_pos(it.text, cstart) in usages:
                            hit = j
                        break
        elif field_ok and comps[0] == n and (usages is None or lsp_pos(it.text, t.start + 1) in usages):
            hit = 0
        if hit is None:
            continue
        comps[hit] = new
        txt = ("." if t.kind == "dotident" else "") + ".".join(comps)
        edits.append((t.start, t.end, txt))
    return edits


# --------------------------------------------------------------------------------------------
def contains_sorry(text: str) -> bool:
    return any(t.kind == "ident" and "sorry" in t.comps() for t in lex(text))


# --------------------------------------------------------------------------------------------
# Driver


@dataclass
class Result:
    map: dict
    summary: str


def consolidate(src: Path, lib: str, *, group_depth: int | None = None, max_lines: int = 0,
                standalone: set[str] | frozenset[str] = frozenset(), header: str | None = None,
                no_merge: set[str] | frozenset[str] = frozenset(), split_by: str = "depth",
                ilean_dir: Path | None = None) -> Result:
    root_imports, items = load_library(src, lib)
    modules, umbrellas = plan(lib, root_imports, items, group_depth=group_depth, max_lines=max_lines,
                              standalone=set(standalone), no_merge=set(no_merge), split_by=split_by)
    hits: list = []
    risks = widening_risks(modules, items, hits)
    cap_edits, cap_log, cap_left = capture_fixes(items, hits, ilean_dir) if ilean_dir else ({}, [], [])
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
    order = sorted(real, key=lambda m: items[m].order)
    drops = duplicate_theorems(modules, items, order)
    vis_all = visible_items(modules, items)
    drop_log: list[dict] = []
    local_log: list[dict] = []
    imported = {d for m in real for d in items[m].deps}
    merged_items = {m for nm in modules if len(nm.items) > 1 for m in nm.items}
    rename_log: list[Rename] = []
    for m in real:
        it = items[m]
        edits: list[tuple[int, int, str]] = []
        if m in merged_items and m not in imported:
            for d in it.decls:  # a private instance must stay invisible to the items now after it
                prev = it.toks[d.kw_tok - 1] if d.kw_tok > 0 else None
                if d.private and d.kw == "instance" and not (prev is not None and prev.text in ("local", "scoped")):
                    edits.append((it.toks[d.kw_tok].start, it.toks[d.kw_tok].start, "local "))
                    local_log.append({"item": m, "instance": ".".join(d.full) or "(anonymous)"})
        dropped_spans = []
        for d, keeper, same in drops.get(m, []):
            name = ".".join(d.full)
            if same:
                a, b = decl_span(it, d)
                dropped_spans.append((a, b, ""))
                drop_log.append({"item": m, "theorem": name, "kept_in": keeper, "action": "omitted"})
            else:  # different statements: this copy becomes private to the item, under another name
                users = [o for o in items if o != m and o != keeper and refs_to(ilean_dir, o, m, name)
                         and keeper not in vis_all[o]] if ilean_dir else []
                if users:
                    raise ConsolidateError(f"{name} of {m} differs from the public copy in {keeper} and is named by "
                                           f"{users}, which will not see the public copy; consider --standalone {keeper}")
                stem = re.sub(r"[^A-Za-z0-9_]", "_", it.stem)
                new = f"{d.full[-1]}_{stem}"
                es = rename_edits(it, d, new, usage_positions(ilean_dir, m, name))
                if not d.private:
                    es.append((modifiers_start(it, d), modifiers_start(it, d), "private "))
                edits += es
                drop_log.append({"item": m, "theorem": name, "kept_in": keeper, "action": f"made private as {new}",
                                 "occurrences": len(es) - 1})
        for d, new, reason in renames.get(m, []):
            us = usage_positions(ilean_dir, m, f"_private.{m}.0.{'.'.join(d.full)}")
            es = [e for e in rename_edits(it, d, new, us) if not any(a <= e[0] < b for a, b, _ in dropped_spans)]
            edits += es
            rename_log.append(Rename(m, ".".join(d.full), new, reason, len(es)))
        edits += dropped_spans
        for e in cap_edits.get(m, []):
            if any(a <= e[0] < b for a, b, _ in dropped_spans) or any(r[0] == e[0] for r in edits):
                cap_left.append({"item": m, "offset": e[0], "why": "overlaps another edit"})
            else:
                edits.append(e)
        spans = sorted(edits)
        for a, b in zip(spans, spans[1:]):
            if a[1] > b[0]:
                raise ConsolidateError(f"{m}: overlapping renames at offset {b[0]}")

    def top_of(nm: NewModule) -> str:
        if nm.group.startswith("!") or nm.group == lib or nm.group not in umbrellas:
            return nm.name
        return nm.group

    by_name = {nm.name: nm for nm in modules}
    top: list[str] = []  # the root follows the old root's order; it covers what the old root covered
    for i in root_imports:
        news = [i] if i in PRESERVED_UMBRELLAS or not lib_prefix(lib, i) else [
            top_of(by_name[t]) for t in sorted(import_targets(lib, items, i), key=list(by_name).index)]
        for t in news:
            if t not in top:
                top.append(t)
    bad = [m for m in real if contains_sorry(items[m].text)]
    if bad:
        raise ConsolidateError(f"input contains an unfinished proof (sorry): {bad}")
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
            umb_old[m] = [m] if m in PRESERVED_UMBRELLAS else sorted(cover)
    mp = {
        "library": lib,
        "root_imports": top,
        "options": {"group_depth": group_depth, "max_lines": max_lines, "standalone": sorted(standalone),
                    "no_merge": sorted(no_merge), "split_by": split_by},
        "modules": {m: items[m].new_module for m in sorted(real)},
        "umbrellas": dict(sorted(umb_old.items())),
        "new_modules": [
            {"name": nm.name, "file": nm.name.replace(".", "/") + ".lean", "items": nm.items,
             "imports": nm.imports, "item_lines": nm.lines, "est_finish": nm.est_finish,
             "is_module": nm.is_module, "import_modifiers": nm.import_mods}
            for nm in modules
        ],
        "new_umbrellas": umbrellas,
        "private_renames": [r.__dict__ for r in rename_log],
        "dropped_duplicate_theorems": drop_log,
        "qualified_captures": cap_log,
        "private_instances_made_local": local_log,
        "captures_left": cap_left,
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
        f"duplicate theorems: {sum(d['action'] == 'omitted' for d in drop_log)} omitted, "
        f"{sum(d['action'] != 'omitted' for d in drop_log)} made private (different statement)",
        f"private instances made local (items nothing imports): {len(local_log)}",
        *([f"captured identifiers qualified with _root_: {len(cap_log)} in {len({r['item'] for r in cap_log})} items; "
           f"flagged occurrences left: {len(cap_left)}"] if ilean_dir else []),
        f"widening risks: {len(risks)} identifiers in {len({r['item'] for r in risks})} items could be captured "
        "by newly visible declarations (see the map's widening_risks)",
        *( [f"note: anonymous private instances (not renamable) in: {', '.join(anon)}"] if anon else []),
    ])
    return Result(mp, summary)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0],
                                 formatter_class=argparse.RawDescriptionHelpFormatter,
                                 epilog="See the module docstring of this script for the full rules.")
    ap.add_argument("--lib", required=True, help="library name: the root is <src>/<lib>.lean, the tree <src>/<lib>/")
    ap.add_argument("--src", type=Path, required=True, help="directory containing <lib>.lean and <lib>/")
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
    ap.add_argument("--ilean-dir", type=Path, metavar="DIR",
                    help="the lib/lean directory of a build of the original tree (e.g. lean/Textbooks/.lake/build/"
                    "lib/lean): its .ilean files say what each identifier resolved to, so identifiers that a newly "
                    "visible library declaration would capture are rewritten to _root_.<what they meant>")
    ap.add_argument("--header-file", type=Path, help="copyright header to use instead of the items' common one")
    ap.add_argument("--map", type=Path, help="write the proposed module map as JSON")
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
                          standalone=standalone, header=header, no_merge=set(a.no_merge), split_by=a.split_by,
                          ilean_dir=a.ilean_dir)
    except ConsolidateError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    print(res.summary)
    if a.map:
        a.map.write_text(json.dumps(res.map, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
