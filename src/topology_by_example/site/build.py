"""Build the static site from the canonical layer.

Every page is generated from ``content/`` and the package's computed views of it (derived rows
with derivations, the grid with what the sources say, the slice algorithm's answer for every
row, the status roll-up); templates hold only presentation and the project's description of its
own method. The build fails on any content validation problem, any link in a body that does not
resolve, any reference to an unknown record, any math that does not render, any undefined
template variable, and (after writing) any internal link or anchor that does not resolve.
"""

from __future__ import annotations

import json
import os
import posixpath
import re
import shutil
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable

import yaml
from jinja2 import Environment, PackageLoader, StrictUndefined, TemplateError, select_autoescape
from markupsafe import Markup, escape

from .. import REPO_ROOT, SOURCES_DIR
from ..content import (
    BOOKS,
    CONTENT_DIR,
    STATUSES,
    Cell,
    Content,
    Expr,
    Theorem,
    evaluate,
    grid,
    grid_totals,
    load_content,
    space_row,
    validate_content,
    weakest,
)
from ..slices import (
    Independent,
    Refuted,
    Unresolved,
    Witness,
    check_slice,
    row_str,
    slice_theorems,
    status_rollup,
)
from .check import check_site
from .lean_index import find_comment_line, scan_lean
from .render import Renderer, SiteError

MARKER = ".tbx-site"  # marks an output directory as ours, so a rebuild may clear it
GENERATED_CHECK = "lean/TopologyByExample/Generated/ContentCheck.lean"
PIBASE_SITE = "https://topology.pi-base.org"
MATHLIB_REPO = "https://github.com/leanprover-community/mathlib4"

#: Display notation for operators in witness expressions: an infix symbol by operator id. An
#: operator without one is written as ``Name(arg, ...)``.
INFIX = {"sum": "+", "product": "×"}

STATUS_INFO = {
    "claimed": ("○", "claimed", "Taken from the sources, which are cited; no proof of our own yet."),
    "proved": ("◐", "proved", "A complete prose proof is given here."),
    "lean": ("●", "Lean", "Verified in Lean against Mathlib."),
}

KIND_DIRS = {"property": "properties", "space": "spaces", "theorem": "theorems",
             "operator": "operators", "axiom": "axioms", "slice": "slices"}


@dataclass
class SiteConfig:
    """Build options.

    ``source_base_url``: where links to repository files (Lean sources) point. ``None`` (the
    default) gives relative links from the output directory to the files in this checkout;
    otherwise a URL prefix such as ``https://github.com/<owner>/<repo>/blob/<rev>``, to which
    the repository-relative path is appended (and ``#L<line>`` for a declaration).
    ``featured_slice``: the slice shown on the front page (default: the first, by id).
    """

    source_base_url: str | None = None
    featured_slice: str | None = None
    title: str = "Topology by Example"


@dataclass
class Sources:
    """What the sources say, for the cells and the cross-references (all optional)."""

    refs: Any = None  # content.References
    books: dict | None = None  # content.book_claims()
    book_sources: dict = field(default_factory=dict)  # edition -> sources.Source
    bibliography: list[dict] = field(default_factory=list)
    pinned_notes: dict[str, str] = field(default_factory=dict)  # "space/property" -> note
    pibase_snapshot: dict = field(default_factory=dict)
    mathlib_snapshot: dict = field(default_factory=dict)


def load_sources() -> Sources:
    from ..content import book_claims, load_references
    from ..slices import load_pinned
    from ..sources import load_source

    refs = load_references()
    notes = {d["subject"]: d.get("note", "") for d in load_pinned() if d.get("source") == "grid"}
    bib = yaml.safe_load((SOURCES_DIR / "index.yaml").read_text(encoding="utf-8")) or []
    pbs = SOURCES_DIR / "pi-base" / "snapshot.yaml"
    mls = REPO_ROOT / "data" / "crosswalks" / "steen-seebach--mathlib" / "snapshot.yaml"
    return Sources(
        refs=refs,
        books=book_claims(),
        book_sources={b: load_source(SOURCES_DIR / b) for b in BOOKS},
        bibliography=bib,
        pinned_notes=notes,
        pibase_snapshot=yaml.safe_load(pbs.read_text(encoding="utf-8")) if pbs.is_file() else {},
        mathlib_snapshot=yaml.safe_load(mls.read_text(encoding="utf-8")) if mls.is_file() else {},
    )


# ---------------------------------------------------------------------------
# The site model


@dataclass
class RowView:
    row: str
    values: list[bool]
    kind: str  # witness / refuted / independent / unresolved
    status: str | None
    theorem: str | None = None
    expression: Expr | None = None
    requires: tuple[str, ...] = ()
    refutation_axioms: tuple[str, ...] = ()
    used_theorems: set[str] = field(default_factory=set)
    forbidden: frozenset[int] = frozenset()  # for a refuted row: the columns the theorem forbids


class Site:
    def __init__(self, c: Content, out_dir: Path, config: SiteConfig, sources: Sources,
                 repo_root: Path = REPO_ROOT):
        self.c = c
        self.out = out_dir.resolve()
        self.config = config
        self.src = sources
        self.repo_root = repo_root.resolve()
        self.lean_decls = scan_lean(self.repo_root)
        self.mathlib_decls = {}
        if sources.refs is not None and sources.refs.mathlib_crosswalk is not None:
            from ..content import mathlib_declarations

            self.mathlib_decls = mathlib_declarations(sources.refs.mathlib_crosswalk)
        self.renderer = Renderer(c.root, self.repo_root, self.content_url, self.source_url)
        self.env = Environment(
            loader=PackageLoader("topology_by_example.site", "templates"),
            autoescape=select_autoescape(["html"]),
            undefined=StrictUndefined,
            trim_blocks=True,
            lstrip_blocks=True,
        )
        self.env.globals.update(site=self, STATUSES=STATUSES, STATUS_INFO=STATUS_INFO)
        self.env.filters["json_script"] = json_script
        self.pages: dict[str, str] = {}
        self._compute()

    # ----- computed views

    def _compute(self) -> None:
        c = self.c
        refs = self.src.refs
        self.cells: list[Cell] = grid(c, refs, self.src.books)
        self.cell = {(x.space, x.property): x for x in self.cells}
        self.property_order = self._property_order()
        self.space_order = self._space_order()
        self.reports = {sid: check_slice(c, s) for sid, s in sorted(c.slices.items())}
        self.rows: dict[str, list[RowView]] = {}
        for sid, s in sorted(c.slices.items()):
            views = []
            for r, res in self.reports[sid].results.items():
                views.append(self._row_view(s, r, res))
            views.sort(key=lambda v: v.row, reverse=True)
            self.rows[sid] = views
        self.rollups = {sid: status_rollup(c, s, self.reports[sid], self.cells) for sid, s in sorted(c.slices.items())}
        featured = self.config.featured_slice or (min(c.slices) if c.slices else None)
        if featured is not None and featured not in c.slices:
            raise SiteError(f"featured slice {featured!r} is not in content/slices/")
        self.featured = featured

    def _property_order(self) -> list[str]:
        out: list[str] = []
        for s in sorted(self.c.slices.values(), key=lambda s: s.id):
            out += [p for p in s.properties if p not in out and p in self.c.properties]
        out += sorted(p for p in self.c.properties if p not in out)
        return out

    def _space_order(self) -> list[str]:
        out: list[str] = []

        def add(sid: str) -> None:
            if sid in out or sid not in self.c.spaces:
                return
            for a in self.c.spaces[sid].args:
                add(a)
            out.append(sid)

        for s in sorted(self.c.slices.values(), key=lambda s: s.id):
            for b in s.base_spaces:
                add(b)
        for sid in sorted(self.c.spaces):
            add(sid)
        return out

    def _row_view(self, s, r: int, res) -> RowView:
        n = len(s.properties)
        rs = row_str(r, n)
        values = [ch == "1" for ch in rs]
        if isinstance(res, Refuted):
            t = self.c.theorems[res.theorem]
            forbidden = frozenset(s.properties.index(p) for p, _ in t.forbidden())
            return RowView(rs, values, "refuted", t.status, theorem=res.theorem,
                           refutation_axioms=res.axioms, forbidden=forbidden)
        if isinstance(res, Witness):
            st, used = self._witness_status(s, res.expression)
            return RowView(rs, values, "witness", st, expression=res.expression, requires=res.requires,
                           used_theorems=used)
        if isinstance(res, Independent):
            st, used = self._witness_status(s, res.witness.expression)
            st = weakest([x for x in (st, self.c.theorems[res.refutation.theorem].status) if x])
            return RowView(rs, values, "independent", st, theorem=res.refutation.theorem,
                           expression=res.witness.expression, requires=res.witness.requires,
                           refutation_axioms=res.refutation.axioms, used_theorems=used)
        assert isinstance(res, Unresolved)
        return RowView(rs, values, "unresolved", None)

    def _witness_status(self, s, e: Expr) -> tuple[str | None, set[str]]:
        """The weakest status of the witness's evaluated values over the slice, and the theorems
        used at its operator nodes."""
        axioms = sorted({a for x in _expr_leaves(e) for a in self.c.spaces[x].requires})
        ev = evaluate(self.c, e, axioms)
        sts = [ev.derivations[p].status for p in s.properties if p in ev.derivations]
        used: set[str] = set()

        def walk(node: Expr) -> None:
            if isinstance(node, str):
                return
            row = evaluate(self.c, node, axioms)
            for d in row.derivations.values():
                if d.theorem:
                    used.add(d.theorem)
            for a in node[1]:
                walk(a)

        walk(e)
        return (weakest(sts) if sts else None), used

    # ----- addressing

    @staticmethod
    def page_path(kind: str, rid: str | None = None) -> str:
        d = KIND_DIRS[kind]
        return f"{d}/index.html" if rid is None else f"{d}/{rid}.html"

    def record(self, kind: str, rid: str):
        table = {"property": self.c.properties, "space": self.c.spaces, "theorem": self.c.theorems,
                 "operator": self.c.operators, "axiom": self.c.axioms, "slice": self.c.slices}[kind]
        if rid not in table:
            raise SiteError(f"reference to unknown {kind} {rid!r}")
        return table[rid]

    def href(self, kind: str, rid: str, fragment: str | None = None) -> str:
        self.record(kind, rid)
        return self.page_path(kind, rid) + (f"#{fragment}" if fragment else "")

    def content_url(self, rel: str) -> str | None:
        parts = rel.split("/")
        if len(parts) == 2 and parts[1].endswith(".md"):
            kind = {v: k for k, v in KIND_DIRS.items()}.get(parts[0])
            rid = parts[1][:-3]
            if kind is None or kind == "space":
                return None
            try:
                return self.href(kind, rid)
            except SiteError:
                return None
        if len(parts) == 3 and parts[0] == "spaces" and parts[2].endswith(".md"):
            sid, stem = parts[1], parts[2][:-3]
            if sid not in self.c.spaces:
                return None
            if stem == "index":
                return self.href("space", sid)
            if stem in self.c.spaces[sid].values:
                return self.href("space", sid, f"p-{stem}")
        return None

    def source_url(self, repo_rel: str, root: str, line: int | None = None) -> str:
        if self.config.source_base_url:
            return self.config.source_base_url.rstrip("/") + "/" + repo_rel + (f"#L{line}" if line else "")
        # relative from the page (at depth given by root) to the checkout
        return root + Path(os.path.relpath(self.repo_root / repo_rel, self.out)).as_posix()

    # ----- names and links (used by templates)

    def name(self, kind: str, rid: str) -> Markup:
        rec = self.record(kind, rid)
        return self.renderer.inline(rec.name, f"{kind} {rid}")

    def link(self, kind: str, rid: str, root: str, fragment: str | None = None, text: Any = None) -> Markup:
        label = self.name(kind, rid) if text is None else text
        return Markup('<a href="{}">{}</a>').format(root + self.href(kind, rid, fragment), label)

    def prop_phrase(self, pid: str, initial: bool = False) -> str:
        """A property's name as it reads inside a sentence: lower-cased when the definition
        itself writes it in lower case (so "first countable", but "Lindelöf", "Hausdorff")."""
        name = self.c.properties[pid].name
        if initial:
            return name[:1].upper() + name[1:]
        low = name[:1].lower() + name[1:]
        return low if low != name and low in self.c.properties[pid].body else name

    def literal_html(self, pid: str, value: bool, root: str, initial: bool = False) -> Markup:
        phrase = self.prop_phrase(pid, initial and value)
        link = Markup('<a href="{}">{}</a>').format(root + self.href("property", pid), phrase)
        if value:
            return link
        return Markup("{} {}").format("Not" if initial else "not", link)

    def statement_html(self, t: Theorem, root: str) -> Markup:
        """The theorem's statement generated from its structured fields."""
        if t.kind == "implication":
            hyps = [self.literal_html(p, v, root, initial=(i == 0)) for i, (p, v) in enumerate(t.hypotheses)]
            joined = _and_list(hyps)
            if t.conclusion is None:
                return Markup("No space is {}.").format(_and_list(
                    [self.literal_html(p, v, root) for p, v in t.hypotheses]))
            verb = "implies" if len(hyps) == 1 else "imply"
            return Markup("{} {} {}.").format(joined, verb, self.literal_html(*t.conclusion, root))
        op = self.c.operators[t.operator]
        vars_ = _variables(op.arity)
        result = self.operator_formula(op.id, vars_)
        if t.rule is not None:
            p = self.literal_html(t.rule_property, True, root)
            args = _and_list([Markup(f"<var>{v}</var>") for v in vars_])
            both = "both " if op.arity == 2 else ("all " if op.arity > 2 else "")
            if t.rule == "iff-all":
                return Markup("{} is {} if and only if {} are {}{}.").format(result, p, args, both, p) if op.arity > 1 \
                    else Markup("{} is {} if and only if {} is.").format(result, p, args)
            return Markup("If {} are {}{}, then so is {}.").format(args, both, p, result) if op.arity > 1 \
                else Markup("If {} is {}, then so is {}.").format(args, p, result)
        parts = []
        for cl in t.clauses:
            neg = [(r, p) for r, p, v in cl if not v]
            pos = [(r, p) for r, p, v in cl if v]

            def subj(role: str) -> Markup:
                return result if role == "result" else Markup(f"<var>{vars_[int(role[3:]) - 1]}</var>")

            hyp = _and_list([Markup("{} is {}").format(subj(r), self.literal_html(p, True, root)) for r, p in neg])
            con = Markup(" or ").join(Markup("{} is {}").format(subj(r), self.literal_html(p, True, root)) for r, p in pos)
            if neg and pos:
                parts.append(Markup("If {}, then {}.").format(hyp, con))
            elif pos:
                parts.append(Markup("{}.").format(con))
            else:
                parts.append(Markup("It is never the case that {}.").format(hyp))
        return Markup(" ").join(parts)

    def operator_formula(self, oid: str, vars_: list[str]) -> Markup:
        op = self.c.operators[oid]
        v = [Markup(f"<var>{x}</var>") for x in vars_]
        if oid in INFIX:
            return Markup(f" {INFIX[oid]} ").join(v)
        return Markup("{}({})").format(op.name, Markup(", ").join(v))

    def expr_html(self, e: Expr, root: str, top: bool = True) -> Markup:
        if isinstance(e, str):
            return self.link("space", e, root)
        op, args = e
        if op in INFIX:
            parts = []
            for a in args:
                if not isinstance(a, str) and a[0] == op and op == "sum":
                    parts.append(self.expr_html(a, root, top=True))  # sums are associative
                else:
                    parts.append(self.expr_html(a, root, top=False))
            inner = Markup(f" {INFIX[op]} ").join(parts)
            return inner if top else Markup("({})").format(inner)
        return Markup("{}({})").format(self.name("operator", op),
                                       Markup(", ").join(self.expr_html(a, root) for a in args))

    def expr_text(self, e: Expr) -> str:
        return re.sub(r"<[^>]+>", "", str(self.expr_html(e, "")))

    # ----- status and values

    def status_html(self, status: str | None, compact: bool = False) -> Markup:
        if status is None:
            return Markup('<span class="status st-none"><span class="st-mark" aria-hidden="true">–</span>'
                          '<span class="st-label{}">no status</span></span>').format(" sr-only" if compact else "")
        mark, label, desc = STATUS_INFO[status]
        cls = " sr-only" if compact else ""
        return Markup('<span class="status st-{0}" title="{1}: {2}"><span class="st-mark" aria-hidden="true">{3}</span>'
                      '<span class="st-label{4}">{1}</span></span>').format(status, label, desc, mark, cls)

    def value_html(self, value: str, compact: bool = False) -> Markup:
        glyph = {"true": "✓", "false": "✗", "independent": "⊥", "unknown": "?"}[value]
        word = {"true": "true", "false": "false", "independent": "independent of ZFC", "unknown": "open"}[value]
        if compact:
            return Markup('<span class="val val-{}"><span aria-hidden="true">{}</span><span class="sr-only">{}</span></span>'
                          ).format(value, glyph, word)
        return Markup('<span class="val val-{}"><span aria-hidden="true">{}</span> {}</span>').format(value, glyph, word)

    def src_value_html(self, value: str) -> Markup:
        if value in ("true", "false", "independent", "unknown"):
            return self.value_html(value, compact=True)
        return Markup('<span class="val val-other">{}</span>').format(value)

    def bool_html(self, b: bool) -> Markup:
        return self.value_html("true" if b else "false", compact=True)

    # ----- Lean references

    def lean_decl_html(self, name: str, root: str) -> Markup:
        loc = self.lean_decls.get(name)
        if loc is not None:
            url = self.source_url(loc.path, root, loc.line)
            return Markup('<a class="lean" href="{}"><code>{}</code></a> <span class="where">({}, line {})</span>').format(
                url, name, loc.path, loc.line)
        d = self.mathlib_decls.get(name)
        if d is not None:
            url = self.mathlib_module_url(d.module)
            if url:
                return Markup('<a class="lean" href="{}"><code>{}</code></a> <span class="where">(Mathlib, <code>{}</code>)</span>'
                              ).format(url, name, d.module)
            return Markup("<code>{}</code> <span class=\"where\">(Mathlib, <code>{}</code>)</span>").format(name, d.module)
        return Markup("<code>{}</code>").format(name)

    def lean_proof_html(self, lean: str | None, root: str, needle: str) -> Markup:
        """How a ``lean``-status item is proved, and where the generated check states it."""
        if lean is None:
            return Markup("")
        what = (Markup("by Lean’s instance search") if lean == "instance"
                else Markup("by {}").format(self.lean_decl_html(lean, root)))
        line = find_comment_line(self.repo_root, GENERATED_CHECK, needle)
        if (self.repo_root / GENERATED_CHECK).is_file():
            url = self.source_url(GENERATED_CHECK, root, line)
            check = Markup('; stated and checked in <a href="{}"><code>{}</code></a>').format(url, GENERATED_CHECK.rsplit("/", 1)[1])
        else:
            check = Markup("")
        return Markup("Proved {}{}.").format(what, check)

    def mathlib_module_url(self, module: str) -> str | None:
        commit = self.src.mathlib_snapshot.get("commit")
        if not commit or not module.startswith("Mathlib"):
            return None
        repo = self.src.mathlib_snapshot.get("repository", MATHLIB_REPO)
        return f"{repo}/blob/{commit}/{module.replace('.', '/')}.lean"

    def lean_module_html(self, module: str, root: str) -> Markup:
        if module.startswith("TopologyByExample"):
            rel = "lean/" + module.replace(".", "/") + ".lean"
            if (self.repo_root / rel).is_file():
                return Markup('<a href="{}"><code>{}</code></a>').format(self.source_url(rel, root), module)
        url = self.mathlib_module_url(module)
        if url:
            return Markup('<a href="{}"><code>{}</code></a>').format(url, module)
        return Markup("<code>{}</code>").format(module)

    # ----- sources

    def bib_entry(self, sid: str) -> dict | None:
        return next((e for e in self.src.bibliography if e.get("id") == sid), None)

    def bib_label(self, sid: str) -> str:
        e = self.bib_entry(sid)
        if e is None:
            return sid
        parts = [e.get("title") or sid]
        if e.get("edition"):
            parts.append(e["edition"][:1].lower() + e["edition"][1:])
        if e.get("year"):
            parts.append(str(e["year"]))
        return ", ".join(parts)

    def bib_citation(self, e: dict) -> Markup:
        authors = ", ".join(e.get("authors") or [])
        bits = [escape(authors) + "," if authors else "", Markup("<cite>{}</cite>").format(e.get("title", e["id"]))]
        tail = ", ".join(str(x) for x in (e.get("edition"), e.get("publisher"), e.get("year")) if x)
        out = Markup(" ").join(b for b in bits if b)
        if tail:
            out += Markup(", {}").format(tail)
        if e.get("isbn"):
            out += Markup(". ISBN {}").format(e["isbn"])
        return out + Markup(".")

    def bib_short(self, sid: str) -> str:
        e = self.bib_entry(sid)
        return f"{e['year']} ed." if e and e.get("year") else sid

    def pibase_url(self, kind: str, uid: str, prop: str | None = None) -> str:
        base = self.src.pibase_snapshot.get("live_site", PIBASE_SITE).rstrip("/")
        path = {"P": "properties", "S": "spaces", "T": "theorems"}[kind]
        return f"{base}/{path}/{uid}" + (f"/properties/{prop}" if prop else "")

    def pibase_name(self, kind: str, uid: str) -> str | None:
        pb = self.src.refs.pibase if self.src.refs is not None else None
        if pb is None:
            return None
        table = {"P": pb.properties, "S": pb.spaces}.get(kind)
        rec = table.get(uid) if table is not None else None
        return rec.name if rec is not None else None

    def book_property(self, edition: str, pid: str):
        s = self.src.book_sources.get(edition)
        return None if s is None else next((p for p in s.properties if p.id == pid), None)

    def book_space(self, edition: str, number: int):
        s = self.src.book_sources.get(edition)
        return None if s is None else next((x for x in s.spaces if x.number == number), None)

    def cell_sources(self, cell: Cell) -> list[dict]:
        """What each source says about a cell, with disagreement flags."""
        out = []
        sp = self.c.spaces[cell.space]
        p = self.c.properties[cell.property]
        for key, v in cell.sources.items():
            flagged = [f for f in cell.flags if f.startswith(key + " ")]
            if key == "pi-base":
                s_uid, p_uid = sp.cross_ids.get("pi-base"), p.cross_ids.get("pi-base")
                how = "asserted" if v.get("asserted") else ("deduced" if v["value"] != "unknown" else "no value")
                out.append({"label": "π-Base", "short": "π-Base", "value": v["value"], "detail": how, "flagged": bool(flagged),
                            "url": self.pibase_url("S", s_uid, p_uid), "flags": flagged})
            else:
                edition, _, num = key.partition("#")
                marks = v.get("marks") or {}
                detail = "Example {}".format(num)
                if marks:
                    detail += "; chart marks " + ", ".join(f"{k}: {m or 'blank'}" for k, m in sorted(marks.items()))
                out.append({"label": self.bib_label(edition), "short": self.bib_short(edition), "value": v["value"],
                            "detail": detail,
                            "flagged": bool(flagged), "url": None, "flags": flagged})
        return out

    # ----- uses

    def theorem_uses(self, tid: str) -> dict:
        refuted = []
        witnessed = []
        for sid, rows in self.rows.items():
            for rv in rows:
                if rv.theorem == tid:
                    refuted.append((sid, rv))
                if tid in rv.used_theorems:
                    witnessed.append((sid, rv))
        derived = [x for x in self.cells if x.derivation is not None and x.derivation.theorem == tid]
        derived.sort(key=lambda x: (self.space_order.index(x.space), self.property_order.index(x.property)))
        return {"refuted": refuted, "witnessed": witnessed, "derived": derived}

    @property
    def grid_totals(self) -> dict:
        return grid_totals(self.cells)

    def cells_for_space(self, sid: str) -> list[Cell]:
        return [self.cell[(sid, p)] for p in self.property_order]

    def spaces_built_with(self, oid: str) -> list[str]:
        return [s for s in self.space_order if self.c.spaces[s].operator == oid]

    def space_uses(self, sid: str) -> dict:
        slices = [x for x in sorted(self.c.slices) if sid in self.c.slices[x].base_spaces]
        built = [s for s in self.space_order if sid in self.c.spaces[s].args]
        rows = []
        for x, views in self.rows.items():
            used = [rv for rv in views if rv.expression is not None and sid in _expr_leaves(rv.expression)]
            if used:
                rows.append((x, used))
        return {"slices": slices, "built": built, "rows": rows}

    def axiom_uses(self, aid: str) -> dict:
        def mentions(lits) -> bool:
            return any(a.lstrip("~") == aid for a in lits)

        return {
            "theorems": sorted(t.id for t in self.c.theorems.values() if mentions(t.axioms)),
            "spaces": [s for s in self.space_order if mentions(self.c.spaces[s].requires)],
            "values": [(s, p) for s in self.space_order for p, v in self.c.spaces[s].values.items()
                       if any(mentions(cs.axioms) for cs in v.cases)],
        }

    def slices_with_property(self, pid: str) -> list:
        return [s for s in sorted(self.c.slices.values(), key=lambda s: s.id) if pid in s.properties]

    def theorems_for_property(self, pid: str) -> list[Theorem]:
        return [t for t in self.sorted_theorems() if pid in t.properties()]

    def sorted_theorems(self) -> list[Theorem]:
        return sorted(self.c.theorems.values(), key=lambda t: (t.kind != "implication", t.operator or "", t.id))

    def slice_transfers(self, sid: str) -> list[Theorem]:
        s = self.c.slices[sid]
        props = set(s.properties)
        ops = {self.c.spaces[x].operator for x in self.rollups[sid]["spaces"] if self.c.spaces[x].operator} | {"sum"}
        return [t for t in self.sorted_theorems()
                if t.kind == "transfer" and t.operator in ops and t.properties() <= props]

    def slice_implications(self, sid: str) -> list[Theorem]:
        s = self.c.slices[sid]
        return sorted(slice_theorems(self.c, s) + slice_theorems(self.c, s, zfc=False), key=lambda t: t.id)

    def base_row(self, sid: str, space: str) -> list[bool | None]:
        r = space_row(self.c, space)
        return [r.get(p) for p in self.c.slices[sid].properties]

    def row_summary(self, sid: str) -> dict:
        rows = self.rows[sid]
        by_kind = {k: sum(1 for r in rows if r.kind == k) for k in ("witness", "refuted", "independent", "unresolved")}
        by_status = {st: sum(1 for r in rows if r.status == st) for st in STATUSES}
        return {"total": len(rows), "by_kind": by_kind, "by_status": by_status}

    def row_result_html(self, sid: str, rv: RowView, root: str) -> Markup:
        if rv.kind == "refuted":
            t = self.c.theorems[rv.theorem]
            return Markup('<span class="res res-refuted">Impossible:</span> {}').format(self.link("theorem", t.id, root))
        if rv.kind == "witness":
            req = ""
            if rv.requires:
                req = Markup(" <span class=\"req\">(assuming {})</span>").format(
                    Markup(", ").join(self.axiom_literal_html(a, root) for a in rv.requires))
            return Markup('<span class="res res-witness">Example:</span> {}{}').format(self.expr_html(rv.expression, root), req)
        if rv.kind == "independent":
            return Markup('<span class="res res-independent">Independent of ZFC:</span> example {} under {}; '
                          'refuted by {} under {}').format(
                self.expr_html(rv.expression, root),
                Markup(", ").join(self.axiom_literal_html(a, root) for a in rv.requires),
                self.link("theorem", rv.theorem, root),
                Markup(", ").join(self.axiom_literal_html(a, root) for a in rv.refutation_axioms))
        return Markup('<span class="res res-unresolved">Unresolved</span>')

    def statement_text(self, t: Theorem) -> str:
        return re.sub(r"<[^>]+>", "", str(self.statement_html(t, ""))).replace("&#39;", "'")

    def axiom_literal_html(self, lit: str, root: str) -> Markup:
        neg = lit.startswith("~")
        aid = lit[1:] if neg else lit
        a = self.record("axiom", aid)
        label = a.abbreviation or a.name
        return Markup("{}{}").format("¬" if neg else "", self.link("axiom", aid, root, text=label))

    def decide_data(self, sid: str, root: str) -> dict:
        s = self.c.slices[sid]
        return {
            "properties": [{"id": p, "name": self.c.properties[p].name} for p in s.properties],
            "rows": {rv.row: {"kind": rv.kind, "status": rv.status,
                              "html": str(self.row_result_html(sid, rv, root)),
                              "status_html": str(self.status_html(rv.status))}
                     for rv in self.rows[sid]},
        }

    # ----- rendering

    def body(self, text: str, path: Path, root: str, shift: int = 0) -> Markup:
        return self.renderer.body(text, path, root, shift)

    def render(self, path: str, template: str, **ctx: Any) -> None:
        if path in self.pages:
            raise SiteError(f"two pages at {path}")
        root = "../" * path.count("/")
        try:
            self.pages[path] = self.env.get_template(template).render(root=root, page_path=path, **ctx)
        except TemplateError as exc:
            raise SiteError(f"{path}: template {template}: {exc.__class__.__name__}: {exc}") from exc

    def build_pages(self) -> None:
        c = self.c
        self.render("index.html", "index.html", slice_id=self.featured)
        self.render("about.html", "about.html")
        self.render("grid.html", "grid.html")
        for kind, table, tmpl in (("property", c.properties, "property.html"), ("space", c.spaces, "space.html"),
                                  ("theorem", c.theorems, "theorem.html"), ("operator", c.operators, "operator.html"),
                                  ("axiom", c.axioms, "axiom.html"), ("slice", c.slices, "slice.html")):
            self.render(self.page_path(kind), f"list_{KIND_DIRS[kind]}.html")
            for rid in table:
                self.render(self.page_path(kind, rid), tmpl, rid=rid, rec=table[rid])

    def write(self) -> list[Path]:
        out = self.out
        if out.exists():
            if not out.is_dir():
                raise SiteError(f"{out} exists and is not a directory")
            if any(out.iterdir()) and not (out / MARKER).is_file():
                raise SiteError(f"{out} is not empty and was not made by this generator (no {MARKER}); refusing to clear it")
            shutil.rmtree(out)
        out.mkdir(parents=True)
        (out / MARKER).write_text("Generated by python -m topology_by_example.site build; cleared on rebuild.\n")
        written = []
        for rel, html in sorted(self.pages.items()):
            p = out / rel
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(html, encoding="utf-8")
            written.append(p)
        static = Path(__file__).parent / "static"
        shutil.copytree(static, out / "static")
        return written


def json_script(data: Any) -> Markup:
    """JSON safe to embed in a ``<script type="application/json">`` element."""
    text = json.dumps(data, ensure_ascii=False, sort_keys=True)
    return Markup(text.replace("<", "\\u003c").replace(">", "\\u003e").replace("&", "\\u0026"))


def _and_list(items: list[Markup]) -> Markup:
    if len(items) <= 1:
        return Markup("").join(items)
    if len(items) == 2:
        return Markup("{} and {}").format(*items)
    return Markup(", ").join(items[:-1]) + Markup(" and {}").format(items[-1])


def _variables(n: int) -> list[str]:
    names = ["X", "Y", "Z", "W"]
    return names[:n] if n <= len(names) else [f"X{i}" for i in range(1, n + 1)]


def _expr_leaves(e: Expr) -> Iterable[str]:
    if isinstance(e, str):
        yield e
    else:
        for a in e[1]:
            yield from _expr_leaves(a)


@dataclass
class BuildResult:
    out: Path
    pages: list[Path]
    site: Site


def build_site(out_dir: Path | str, content_dir: Path | str = CONTENT_DIR, config: SiteConfig | None = None,
               sources: Sources | None = None, with_sources: bool = True) -> BuildResult:
    """Build the site into ``out_dir``. ``sources`` defaults to the real source layers (or none,
    with ``with_sources=False``, e.g. for a synthetic fixture)."""
    config = config or SiteConfig()
    c = load_content(content_dir)
    if sources is None:
        sources = load_sources() if with_sources else Sources()
    problems = validate_content(c, sources.refs)
    if problems:
        raise SiteError("content is invalid; run `python -m topology_by_example.content check`:\n  "
                        + "\n  ".join(problems))
    site = Site(c, Path(out_dir), config, sources)
    site.build_pages()
    pages = site.write()
    problems = check_site(site.out)
    if problems:
        raise SiteError(f"{len(problems)} problem(s) in the built site:\n  " + "\n  ".join(problems[:50]))
    return BuildResult(site.out, pages, site)


__all__ = ["BuildResult", "SiteConfig", "SiteError", "Sources", "build_site", "load_sources", "grid_totals"]
