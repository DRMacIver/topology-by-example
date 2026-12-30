"""Deterministic generator for metadata, cited-only BibTeX, and data-backed
appendices of Topology by Example 5: Set-Theoretic Universes for Topology.

Reads monograph.yaml, data/sources/index.yaml, content/consistency.yaml,
notes/forcing/universe-*.yaml, topology_by_example.universe_basis,
topology_by_example.universe_matrix, and data/open-problems/solutions/,
emitting pure-ASCII LaTeX/BibTeX files under generated/.
"""
from __future__ import annotations

import argparse
import collections
import datetime as dt
import json
import re
import sys
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.universe_basis import basis
from topology_by_example.universe_matrix import Matrix
from topology_by_example.universes import Universe, load_tables
from topology_by_example.yaml_load import safe_load_yaml

GEN_DIR = MONOGRAPH_DIR / "generated"

# Strict ASCII replacements for LaTeX text/math.
ASCII_MAP = {
    "\u00a0": " ",
    "\u200b": "",
    "\u2013": "--",
    "\u2014": "---",
    "\u2018": "`",
    "\u2019": "'",
    "\u201c": "``",
    "\u201d": "''",
    "\u00e1": r"{\'a}",
    "\u00e0": r"{\`a}",
    "\u00e4": r'{\"a}',
    "\u00e3": r"{\~a}",
    "\u00e5": r"{\aa}",
    "\u00e7": r"{\c{c}}",
    "\u00e9": r"{\'e}",
    "\u00e8": r"{\`e}",
    "\u00ea": r"{\^e}",
    "\u00eb": r'{\"e}',
    "\u00ed": r"{\'\i}",
    "\u00f1": r"{\~n}",
    "\u00f3": r"{\'o}",
    "\u00f6": r'{\"o}',
    "\u00f8": r"{\o}",
    "\u00fa": r"{\'u}",
    "\u00fc": r'{\"u}',
    "\u00fd": r"{\'y}",
    "\u00df": r"{\ss}",
    "\u00c1": r"{\'A}",
    "\u00c4": r'{\"A}',
    "\u00c9": r"{\'E}",
    "\u00d6": r'{\"O}',
    "\u00dc": r'{\"U}',
    "\u0100": r"{\=A}",
    "\u0101": r"{\=a}",
    "\u0107": r"{\'c}",
    "\u010c": r"{\v{C}}",
    "\u010d": r"{\v{c}}",
    "\u011b": r"{\v{e}}",
    "\u012d": r"{\u{\i}}",
    "\u0141": r"{\L}",
    "\u0142": r"{\l}",
    "\u0144": r"{\'n}",
    "\u0151": r"{\H{o}}",
    "\u0159": r"{\v{r}}",
    "\u015a": r"{\'S}",
    "\u015b": r"{\'s}",
    "\u0160": r"{\v{S}}",
    "\u0161": r"{\v{s}}",
    "\u016f": r"{\r{u}}",
    "\u017b": r"{\.Z}",
    "\u017c": r"{\.z}",
    "\u017d": r"{\v{Z}}",
    "\u017e": r"{\v{z}}",
    "\u00a7": r"\S",
    "\u00d7": r"$\times$",
    "\u00bd": r"$_{1/2}$",
    "\u2026": r"\ldots{}",
    "\u2032": r"$'$",
    "\u2070": r"$^0$",
    "\u2080": r"$_0$",
    "\u2081": r"$_1$",
    "\u2082": r"$_2$",
    "\u2083": r"$_3$",
    "\u2084": r"$_4$",
    "\u2115": r"$\mathbb{N}$",
    "\u211a": r"$\mathbb{Q}$",
    "\u211d": r"$\mathbb{R}$",
    "\u2124": r"$\mathbb{Z}$",
    "\u2135": r"$\aleph$",
    "\u2192": r"$\to$",
    "\u21d2": r"$\Rightarrow$",
    "\u21d4": r"$\Leftrightarrow$",
    "\u2200": r"$\forall$",
    "\u2203": r"$\exists$",
    "\u2205": r"$\emptyset$",
    "\u2208": r"$\in$",
    "\u2209": r"$\notin$",
    "\u2212": r"$-$",
    "\u2216": r"$\setminus$",
    "\u221e": r"$\infty$",
    "\u2227": r"$\land$",
    "\u2228": r"$\lor$",
    "\u222a": r"$\cup$",
    "\u2229": r"$\cap$",
    "\u2260": r"$\ne$",
    "\u2264": r"$\le$",
    "\u2265": r"$\ge$",
    "\u2282": r"$\subset$",
    "\u2286": r"$\subseteq$",
    "\u22a2": r"$\vdash$",
    "\u22a8": r"$\models$",
    "\u22c0": r"$\bigwedge$",
    "\u00ac": r"$\neg$",
    "\u00b1": r"$\pm$",
    "\u03b1": r"$\alpha$",
    "\u03b2": r"$\beta$",
    "\u03b3": r"$\gamma$",
    "\u03b4": r"$\delta$",
    "\u03b5": r"$\varepsilon$",
    "\u03ba": r"$\kappa$",
    "\u03bb": r"$\lambda$",
    "\u03bc": r"$\mu$",
    "\u03c0": r"$\pi$",
    "\u03c3": r"$\sigma$",
    "\u03c4": r"$\tau$",
    "\u03c6": r"$\varphi$",
    "\u03c9": r"$\omega$",
    "\u0393": r"$\Gamma$",
    "\u0394": r"$\Delta$",
    "\u039b": r"$\Lambda$",
    "\u03a0": r"$\Pi$",
    "\u03a3": r"$\Sigma$",
    "\u03a8": r"$\Psi$",
    "\u03a9": r"$\Omega$",
    "\u2020": r"$\dagger$",
    "\u25c7": r"$\diamondsuit$",
    "\u2663": r"$\clubsuit$",
    "\u2713": r"\checkmark",
    "\u2133": r"$\mathcal{M}$",
    "\U0001d4b9": r"$\mathcal{D}$",
    "\U0001d4c5": r"$\mathcal{p}$",
    "\U0001d4dc": r"$\mathcal{M}$",
    "\U0001d4dd": r"$\mathcal{N}$",
    "\U0001d4de": r"$\mathcal{O}$",
    "\U0001d51f": r"$\mathfrak{b}$",
    "\U0001d520": r"$\mathfrak{c}$",
    "\U0001d521": r"$\mathfrak{d}$",
    "\U0001d524": r"$\mathfrak{g}$",
    "\U0001d525": r"$\mathfrak{h}$",
    "\U0001d527": r"$\mathfrak{j}$",
    "\U0001d52d": r"$\mathfrak{p}$",
    "\U0001d52f": r"$\mathfrak{r}$",
    "\U0001d530": r"$\mathfrak{s}$",
    "\U0001d531": r"$\mathfrak{t}$",
    "\U0001d532": r"$\mathfrak{u}$",
    "\U0001d49c": r"$\mathcal{A}$",
    "\U0001d4a6": r"$\mathcal{K}$",
    "\U0001d4a9": r"$\mathcal{N}$",
    "\U0001d4aa": r"$\mathcal{O}$",
    "\U0001d4af": r"$\mathcal{T}$",
    "\U0001d4b0": r"$\mathcal{U}$",
    "\U0001d4f6": r"$\mathfrak{m}$",
    "\U0001d51e": r"$\mathfrak{a}$",
}

SPECIAL_TEX = {
    "\\": r"\textbackslash{}",
    "&": r"\&",
    "%": r"\%",
    "#": r"\#",
    "_": r"\_",
    "{": r"\{",
    "}": r"\}",
    "~": r"\textasciitilde{}",
    "^": r"\textasciicircum{}",
}


def bib_ascii(text: str) -> str:
    for u, rep in ASCII_MAP.items():
        text = text.replace(u, rep)
    # Fallback for any remaining non-ASCII character (fail loudly if unexpected).
    if not text.isascii():
        bad = sorted({f"U+{ord(ch):04X} ({ch})" for ch in text if not ch.isascii()})
        raise ValueError(f"Non-ASCII remained in bib_ascii: {bad} in {text[:120]!r}")
    return text


def tex_escape(text: str) -> str:
    """Escape plain text (not math) safely to pure-ASCII LaTeX."""
    out: list[str] = []
    for ch in text:
        if ch in ASCII_MAP:
            out.append(ASCII_MAP[ch])
        elif ch in SPECIAL_TEX:
            out.append(SPECIAL_TEX[ch])
        elif ch.isascii():
            out.append(ch)
        else:
            raise ValueError(f"Unhandled non-ASCII char U+{ord(ch):04X} in {text[:120]!r}")
    return "".join(out)


def tex_mixed(text: str) -> str:
    """Convert text that may contain inline $...$ math and Unicode into pure-ASCII LaTeX."""
    return format_math_text(text)


_UNICODE_COMPOUNDS: list[tuple[str, str]] = [
    ("2^{\u2135\u2080} < 2^{\u2135\u2081}", r"$2^{\aleph_0} < 2^{\aleph_1}$"),
    ("2^{\u2135_0} < 2^{\u2135_1}", r"$2^{\aleph_0} < 2^{\aleph_1}$"),
    ("2^\u2135\u2081 > \U0001d520", r"$2^{\aleph_1} > \mathfrak{c}$"),
    ("2^\U0001d520", r"$2^{\mathfrak{c}}$"),
    ("2^\u2135", r"$2^{\aleph}$"),
    ("\u03b2\u2115\u2216\u2115", r"$\beta\mathbb{N}\setminus\mathbb{N}$"),
    ("\u03b2\u2115", r"$\beta\mathbb{N}$"),
    ("\u2115*", r"$\mathbb{N}^*$"),
    ("\U0001d51f > \u2135\u2081", r"$\mathfrak{b} > \aleph_1$"),
    ("\U0001d521 > \u2135\u2081", r"$\mathfrak{d} > \aleph_1$"),
    ("\U0001d530 = \u2135\u2081", r"$\mathfrak{s} = \aleph_1$"),
    ("\U0001d531 > \u2135\u2081", r"$\mathfrak{t} > \aleph_1$"),
    ("MA(\u2135\u2081)", r"$\mathsf{MA}(\aleph_1)$"),
    ("cov(M) > \u2135\u2081", r"$\operatorname{cov}(\mathcal{M}) > \aleph_1$"),
    ("non(M) > \u2135\u2081", r"$\operatorname{non}(\mathcal{M}) > \aleph_1$"),
    ("\u2135\u2080", r"$\aleph_0$"),
    ("\u2135\u2081", r"$\aleph_1$"),
    ("\u2135\u2082", r"$\aleph_2$"),
    ("\u2135\u2083", r"$\aleph_3$"),
    ("\u03c9\u2081", r"$\omega_1$"),
    ("\u03c9\u2082", r"$\omega_2$"),
    ("\u03b1\u2081", r"$\alpha_1$"),
    ("\u03b1\u2082", r"$\alpha_2$"),
    ("T\u2080", r"$T_0$"),
    ("T\u2081", r"$T_1$"),
    ("dim \u2264 k", r"$\dim \le k$"),
    ("weight \u2264 \u03c4", r"weight $\le \tau$"),
]

_ASCII_MATH_SUBS: list[tuple[str, str]] = [
    (r"2\^aleph_2 <= c", r"$2^{\aleph_2} \le \mathfrak{c}$"),
    (r"\b2\^c\b", r"$2^{\mathfrak{c}}$"),
    (r"d_cl\(omega1\) <= c", r"$d_{\mathrm{cl}}(\omega_1) \le \mathfrak{c}$"),
    (r"\bMA\(aleph_1\)", r"$\\mathsf{MA}(\\aleph_1)$"),
    (r"cov\(M\) = aleph_1 < c", r"$\\operatorname{cov}(\\mathcal{M}) = \\aleph_1 < \\mathfrak{c}$"),
    (r"non\(N\) = aleph_1", r"$\\operatorname{non}(\\mathcal{N}) = \\aleph_1$"),
    (r"cof\(N\) = aleph_1", r"$\\operatorname{cof}(\\mathcal{N}) = \\aleph_1$"),
    (r"cov\(N\) = c\b", r"$\\operatorname{cov}(\\mathcal{N}) = \\mathfrak{c}$"),
    (r"\bs < c and s < aleph_omega\b", r"$\\mathfrak{s} < \\mathfrak{c}$ and $\\mathfrak{s} < \\aleph_\\omega$"),
    (r"\bs < c\b", r"$\\mathfrak{s} < \\mathfrak{c}$"),
    (r"\bs <= aleph_2\b", r"$\\mathfrak{s} \\le \\aleph_2$"),
    (r"\bd <= aleph_2\b", r"$\\mathfrak{d} \\le \\aleph_2$"),
    (r"\bt = c\b", r"$\\mathfrak{t} = \\mathfrak{c}$"),
    (r"\bb = c\b", r"$\\mathfrak{b} = \\mathfrak{c}$"),
    (r"\bc = aleph_2\b", r"$\\mathfrak{c} = \\aleph_2$"),
    (r"\bc >= aleph_3\b", r"$\\mathfrak{c} \\ge \\aleph_3$"),
    (r"\bu < a\b", r"$\\mathfrak{u} < \\mathfrak{a}$"),
    (r"\bt > aleph_1\b", r"$\\mathfrak{t} > \\aleph_1$"),
    (r"\bP_aleph2\b", r"$P_{\\aleph_2}$"),
    (r"\bS_1\(Gamma, Gamma\)", r"$S_1(\\Gamma, \\Gamma)$"),
    (r"\bC_p\(X\)", r"$C_p(X)$"),
    (r"\bC\(omega\*\)", r"$C(\\omega^*)$"),
    (r"\bG_delta\b", r"$G_\\delta$"),
    (r"\bdelta_p\b", r"$\\delta_p$"),
    (r"\bgamma_p\b", r"$\\gamma_p$"),
    (r"Sigma\^0", r"$\\Sigma^0$"),
    (r"beta N \\ N", r"$\\beta\\mathbb{N}\\setminus\\mathbb{N}$"),
    (r"\baleph_1\b", r"$\\aleph_1$"),
    (r"\baleph_2\b", r"$\\aleph_2$"),
    (r"\baleph_omega\b", r"$\\aleph_\\omega$"),
    (r"\bomega_1\b", r"$\\omega_1$"),
    (r"\bomega_2\b", r"$\\omega_2$"),
    (r"\bomega1\b", r"$\\omega_1$"),
    (r"\bomega2\b", r"$\\omega_2$"),
    (r"\bT5\b", r"$T_5$"),
    (r"\bT_0\b", r"$T_0$"),
    (r"\bT_1\b", r"$T_1$"),
    (r"\bF\+", r"$F^+$"),
    (r"\bQ-set\b", r"$Q$-set"),
    (r"\bP-point\b", r"$P$-point"),
    (r"\bQ-point\b", r"$Q$-point"),
    (r"\bD-space\b", r"$D$-space"),
    (r"\bc-Luzin\b", r"$\\mathfrak{c}$-Luzin"),
    (r"\bsigma-centred\b", r"$\\sigma$-centred"),
    (r"\bat most c\b", r"at most $\\mathfrak{c}$"),
    (r"\bcardinality b\b", r"cardinality $\\mathfrak{b}$"),
    (r"\binvariant ni\b", r"invariant $\\mathfrak{ni}$"),
    (r"\bnumber p\b", r"number $\\mathfrak{p}$"),
    (r"<= c\b", r"$\\le \\mathfrak{c}$"),
    (r"\[0,1\]", r"$[0, 1]$"),
    (r"\bdim <= k\b", r"$\\dim \\le k$"),
    (r"\bweight <= \\tau\b", r"weight $\\le \\tau$"),
]

_NAME_DIACRITICS: list[tuple[str, str]] = [
    ("Lindelof", r'Lindel{\"o}f'),
    ("Szentmiklossy", r"Szentmikl{\'o}ssy"),
    ("Dieudonne", r"Dieudonn{\'e}"),
    ("Raikov", r"Ra{\u{\i}}kov"),
    ("Hajnal-Juhasz", r"Hajnal--Juh{\'a}sz"),
    ("Howes-Miscenko", r"Howes--Mi{\v{s}}{\v{c}}enko"),
    ("Nyikos-Soukup-Velickovic", r"Nyikos--Soukup--Veli{\v{c}}kovi{\'c}"),
    ("Arhangel'skii", r"Arhangel'ski{\u{\i}}"),
    ("Frechet-Urysohn", r"Fr{\'e}chet--Urysohn"),
    ("Rudin-Keisler", r"Rudin--Keisler"),
]

_PLACEHOLDER_PREFIX = "\x00TBE"


def _merge_adjacent_math(s: str) -> str:
    """Merge adjacent inline math spans like '$a$$b$' into '$ab$' (never emitting '$$')."""
    prev = None
    while prev != s:
        prev = s
        s = re.sub(r"\$([^$]+)\$\$([^$]+)\$", r"$\1\2$", s)
    return s


def _format_plain_segment(text: str) -> str:
    """Format a segment outside inline $...$ into clean pure-ASCII LaTeX."""
    text = text.replace("`", "")
    # Stash protected replacements so tex_escape doesn't escape backslashes/braces/$.
    stashed: list[str] = []

    def stash(val: str) -> str:
        idx = len(stashed)
        stashed.append(val)
        return f"{_PLACEHOLDER_PREFIX}{idx}\x00"

    for src, dst in _UNICODE_COMPOUNDS:
        if src in text:
            text = text.replace(src, stash(dst))
    for src, dst in _NAME_DIACRITICS:
        if src in text:
            text = text.replace(src, stash(dst))
    for pat, repl in _ASCII_MATH_SUBS:
        # Handle literal replacements safely without regex backref issues.
        text = re.sub(pat, lambda m, r=repl.replace("\\\\", "\\"): stash(r), text)

    escaped = tex_escape(text)
    for idx, val in enumerate(stashed):
        escaped = escaped.replace(f"{_PLACEHOLDER_PREFIX}{idx}\x00", val)
    return _merge_adjacent_math(escaped)


def format_math_text(text: str) -> str:
    """Convert mixed plain/Unicode/inline-$...$ text to clean pure-ASCII LaTeX."""
    text = text.replace("`", "")
    # First normalize full compound strings that may contain raw $...$ or braces.
    if "2^{\u2135_0} < 2^{\u2135_1}" in text:
        text = text.replace("2^{\u2135_0} < 2^{\u2135_1}", "$2^{\\aleph_0} < 2^{\\aleph_1}$")
    parts = text.split("$")
    if len(parts) % 2 == 1 and len(parts) > 1:
        rebuilt: list[str] = []
        for idx, part in enumerate(parts):
            if idx % 2 == 0:
                rebuilt.append(_format_plain_segment(part))
            else:
                rebuilt.append("$" + bib_ascii(part) + "$")
        return _merge_adjacent_math("".join(rebuilt))
    return _format_plain_segment(text)


def load_source_index() -> list[dict]:
    return safe_load_yaml((ROOT / "data" / "sources" / "index.yaml").read_text(encoding="utf-8")) or []


def generate_bib(bib_entries: list[dict]) -> str:
    out = ["% Auto-generated from data/sources/index.yaml (cited entries only)"]
    for e in bib_entries:
        eid = e["id"]
        authors = (
            " and ".join(e.get("authors", []))
            if isinstance(e.get("authors"), list)
            else str(e.get("authors", ""))
        )
        title = bib_ascii(str(e.get("title", "")))
        authors = bib_ascii(authors)
        year = str(e.get("year") or "")
        if e.get("publisher"):
            entry_type = "book"
        elif e.get("journal"):
            entry_type = "article"
        else:
            entry_type = "misc"
        fields = [
            f"  author = {{{authors}}}",
            f"  title = {{{{{title}}}}}",
        ]
        if year:
            fields.append(f"  year = {{{year}}}")
        if e.get("publisher"):
            fields.append(f"  publisher = {{{bib_ascii(str(e['publisher']))}}}")
        if e.get("journal"):
            fields.append(f"  journal = {{{bib_ascii(str(e['journal']))}}}")
        if e.get("volume"):
            fields.append(f"  volume = {{{bib_ascii(str(e['volume']))}}}")
        if e.get("pages"):
            fields.append(f"  pages = {{{bib_ascii(str(e['pages']))}}}")
        if e.get("edition"):
            fields.append(f"  edition = {{{bib_ascii(str(e['edition']))}}}")
        if e.get("url") and entry_type == "misc":
            fields.append(f"  howpublished = {{\\url{{{bib_ascii(str(e['url']))}}}}}")
        out.append(f"@{entry_type}{{{eid},\n" + ",\n".join(fields) + "\n}\n")
    return "\n".join(out)


def fmt_clause(clause: frozenset[tuple[str, bool]]) -> str:
    """Format a clause as a clean LaTeX implication."""
    lits = sorted(clause, key=lambda item: (item[1], item[0]))
    *premises, last = lits

    def lit_tex(name: str, sign: bool) -> str:
        code = rf"\law{{{name}}}"
        return code if sign else rf"\neg {code}"

    if not premises:
        return lit_tex(*last)
    prem = r" \land ".join(lit_tex(n, not s) for n, s in premises)
    return rf"${prem} \Rightarrow {lit_tex(*last)}$"


def _collect_forcing_solutions() -> tuple[int, int, int, dict[str, list[tuple[str, str, str, str, str]]]]:
    """Scan data/open-problems/solutions/ for forcing/consistency/independence awards."""
    cat_path = ROOT / "notes" / "open-problems-survey" / "catalogue.json"
    cat_obj = json.loads(cat_path.read_text(encoding="utf-8"))
    entries = cat_obj["problems"] if isinstance(cat_obj, dict) else cat_obj
    cat = {e["id"]: e for e in entries}

    sol_dir = ROOT / "data" / "open-problems" / "solutions"
    basic_fds = {
        "TopologyByExample.Forcing.chIndependentOfZFC",
        "TopologyByExample.Forcing.diamondIndependentOfZFC",
        "TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC",
        "TopologyByExample.Forcing.pfaConsistentRelativeToSupercompact",
        "TopologyByExample.Forcing.axLConsistentWithZFC",
        "TopologyByExample.Forcing.gchIndependentOfZFC",
        "TopologyByExample.Forcing.souslinTreeIndependentOfZFC",
    }
    by_domain: dict[str, list[tuple[str, str, str, str, str]]] = collections.defaultdict(list)
    distinct_with_fd = 0
    paired_splits = 0
    custom_fds: set[str] = set()

    for path in sorted(sol_dir.glob("*.yaml")):
        data = safe_load_yaml(path.read_text(encoding="utf-8"))
        if not isinstance(data, dict):
            continue
        pid = data.get("problem_id", path.stem)
        awards = data.get("awards", [data])
        fds = [a.get("forcing_declaration") for a in awards if isinstance(a, dict) and a.get("forcing_declaration")]
        if not fds:
            continue
        distinct_with_fd += 1
        if len(awards) >= 2:
            paired_splits += 1
        for fd in fds:
            if fd not in basic_fds:
                custom_fds.add(str(fd))
        meta = cat.get(pid, {})
        domain = str(meta.get("domain", "other"))
        title = str(meta.get("title") or meta.get("statement", "")).strip()
        best = next(a for a in awards if isinstance(a, dict) and a.get("forcing_declaration"))
        decl = str(best.get("lean_declaration", ""))
        fd = str(best.get("forcing_declaration", ""))
        res = str(best.get("resolution", ""))
        by_domain[domain].append((pid, title, res, decl, fd))

    return distinct_with_fd, paired_splits, len(custom_fds), by_domain


def _count_forcing_lean_files() -> int:
    forcing_dir = ROOT / "lean" / "TopologyByExample" / "Forcing"
    if not forcing_dir.is_dir():
        return 0
    return sum(1 for p in forcing_dir.rglob("*.lean"))


def generate_meta(
    u: Universe,
    mat: Matrix,
    b_exact_len: int,
    b_further_len: int,
    b_all_len: int,
    cons_count: int,
    distinct_fd: int,
    paired_splits: int,
    custom_fd_count: int,
    forcing_files: int,
) -> str:
    meta = safe_load_yaml((MONOGRAPH_DIR / "monograph.yaml").read_text(encoding="utf-8"))
    d = dt.date.fromisoformat(str(meta["date"]))
    human_date = f"{d.day} {d.strftime('%B %Y')}"
    series = bib_ascii(str(meta.get("series", "Topology by Example")))
    title = bib_ascii(str(meta["title"]))
    subtitle = bib_ascii(str(meta.get("subtitle", "")))
    version = str(meta["version"])
    volume = int(meta["volume"])

    # Compute matrix counts directly from Matrix.
    implied = refuted = indep = indep_sc = one_side = one_side_sc = neither = 0
    for prof in mat.profiles.values():
        for ans in prof.answers.values():
            st = ans.status
            if st == "implied":
                implied += 1
            elif st == "refuted":
                refuted += 1
            elif st == "independent":
                indep += 1
                if ans.conditional:
                    indep_sc += 1
            elif st in ("positive only", "negative only"):
                one_side += 1
                if ans.conditional:
                    one_side_sc += 1
            else:
                neither += 1
    settled = implied + refuted + indep
    total_cells = settled + one_side + neither
    complete_models = sum(len(p.complete) for p in mat.profiles.values())

    return "\n".join([
        "% Auto-generated from monograph.yaml and repository data by generate.py",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{series.upper()} \\textbullet\\ VOLUME {volume}}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{series} {volume}: {title}}}",
        f"\\newcommand{{\\MonographTitle}}{{{title}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{subtitle}}}",
        f"\\newcommand{{\\MonographVersion}}{{{version}}}",
        f"\\newcommand{{\\MonographDate}}{{{human_date}}}",
        f"\\newcommand{{\\MonographYear}}{{{d.year}}}",
        f"\\newcommand{{\\NumExactProfiles}}{{{len(mat.profiles)}}}",
        f"\\newcommand{{\\NumExactBasis}}{{{b_exact_len}}}",
        f"\\newcommand{{\\NumFurtherBasis}}{{{b_further_len}}}",
        f"\\newcommand{{\\NumFullBasis}}{{{b_all_len}}}",
        f"\\newcommand{{\\NumFullAllowed}}{{{u.count(names=u.properties):,}}}",
        f"\\newcommand{{\\NumFurtherAllowed}}{{{u.count(names=mat.further):,}}}",
        f"\\newcommand{{\\NumMatrixTotal}}{{{total_cells:,}}}",
        f"\\newcommand{{\\NumMatrixSettled}}{{{settled:,}}}",
        f"\\newcommand{{\\NumMatrixImplied}}{{{implied}}}",
        f"\\newcommand{{\\NumMatrixRefuted}}{{{refuted}}}",
        f"\\newcommand{{\\NumMatrixIndep}}{{{indep}}}",
        f"\\newcommand{{\\NumMatrixIndepSC}}{{{indep_sc}}}",
        f"\\newcommand{{\\NumMatrixOneSide}}{{{one_side}}}",
        f"\\newcommand{{\\NumMatrixOneSideSC}}{{{one_side_sc}}}",
        f"\\newcommand{{\\NumMatrixNeither}}{{{neither}}}",
        f"\\newcommand{{\\NumCompleteModels}}{{{complete_models}}}",
        f"\\newcommand{{\\NumConsistencyRegimes}}{{{cons_count}}}",
        f"\\newcommand{{\\NumForcingProblems}}{{{distinct_fd:,}}}",
        f"\\newcommand{{\\NumPairedSplits}}{{{paired_splits}}}",
        f"\\newcommand{{\\NumCustomCertificates}}{{{custom_fd_count}}}",
        f"\\newcommand{{\\NumForcingFiles}}{{{forcing_files:,}}}",
        "",
    ])


def generate_laws_and_axioms(u: Universe) -> str:
    props_yaml = safe_load_yaml((ROOT / "notes" / "forcing" / "universe-properties.yaml").read_text(encoding="utf-8"))
    princ_yaml = safe_load_yaml((ROOT / "notes" / "forcing" / "universe-principles.yaml").read_text(encoding="utf-8"))
    cons_yaml = safe_load_yaml((ROOT / "content" / "consistency.yaml").read_text(encoding="utf-8"))

    exact_classes = [c for c in props_yaml["classes"] if c.get("tier") == "exact"]
    further_classes = [c for c in props_yaml["classes"] if c.get("tier") == "two-sided"]

    lines = [
        "% Auto-generated by generate.py -- topological laws, principles, and consistency regimes",
        r"\section{The Thirteen Exact Topological Laws}",
        r"\label{sec:app-exact-laws}",
        "",
        r"\begin{longtable}{@{}lp{7.1cm}p{5.5cm}@{}}",
        r"\caption{The thirteen exact topological laws and their equivalent set-theoretic statements (proved in \cref{ch:exact-laws}).}",
        r"\label{tab:app-exact-laws}\\",
        r"\toprule",
        r"Code & Topological Law & Equivalent Set-Theoretic Statement \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Code & Topological Law & Equivalent Set-Theoretic Statement \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for c in exact_classes:
        code = rf"\law{{{c['code']}}}"
        stmt = tex_mixed(str(c["statement"]))
        red = tex_mixed(str(c["reduction"]))
        lines.append(f"{code} & {stmt} & {red} \\\\")
    lines.extend([
        r"\end{longtable}",
        "",
        r"\section{The Fourteen Finer Topological Laws}",
        r"\label{sec:app-further-laws}",
        "",
        r"\begin{longtable}{@{}lp{11.9cm}@{}}",
        r"\caption{The fourteen finer topological laws without known exact set-theoretic translations (studied in \cref{ch:further-laws,ch:extremes-and-matrix,ch:twenty-seven-frontier}).}",
        r"\label{tab:app-further-laws}\\",
        r"\toprule",
        r"Code & Topological Law \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Code & Topological Law \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ])
    for c in further_classes:
        code = rf"\law{{{c['code']}}}"
        stmt = tex_mixed(str(c["statement"]))
        lines.append(f"{code} & {stmt} \\\\")
    lines.extend([
        r"\end{longtable}",
        "",
        r"\section{Auxiliary Set-Theoretic Principles}",
        r"\label{sec:app-principles}",
        "",
        r"\begin{longtable}{@{}lp{11.6cm}@{}}",
        r"\caption{Auxiliary set-theoretic and combinatorial principles referenced across the forcing constructions and conditional implications.}",
        r"\label{tab:app-principles}\\",
        r"\toprule",
        r"Code & Principle \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Code & Principle \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ])
    for p in princ_yaml.get("principles", []):
        code = tex_escape(str(p.get("code", "")))
        name = tex_mixed(str(p.get("name", "")))
        lines.append(f"\\texttt{{{code}}} & {name} \\\\")
    lines.extend([
        r"\end{longtable}",
        "",
        r"\section{Multi-Axiom Joint Consistency Regimes}",
        r"\label{sec:app-consistency-regimes}",
        "",
        rf"Table~\ref{{tab:app-consistency-regimes}} records all {len(cons_yaml)} multi-axiom joint-consistency regimes invoked across the earlier volumes of this series.",
        "",
        r"\begin{longtable}{@{}r>{\small\raggedright\arraybackslash}p{5.5cm}>{\small\raggedright\arraybackslash}p{7.6cm}@{}}",
        r"\caption{Multi-axiom joint-consistency regimes used across \emph{Topology by Example}.}",
        r"\label{tab:app-consistency-regimes}\\",
        r"\toprule",
        r"\# & Joint Axiom Literals & Consistency Summary \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Joint Axiom Literals & Consistency Summary \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ])
    def _fmt_lit(raw: str) -> str:
        s = str(raw)
        if s.startswith("~"):
            body = tex_escape(s[1:]).replace("-", r"-\allowbreak{}")
            return rf"$\neg$\texttt{{{body}}}"
        body = tex_escape(s).replace("-", r"-\allowbreak{}")
        return rf"\texttt{{{body}}}"

    for idx, entry in enumerate(cons_yaml, 1):
        axs = ", ".join(_fmt_lit(a) for a in entry.get("axioms", []))
        note = format_math_text(str(entry.get("note", "")).strip())
        lines.append(f"{idx} & {axs} & {note} \\\\")
    lines.extend([
        r"\end{longtable}",
        "",
    ])
    return "\n".join(lines)


def generate_clause_bases(u: Universe, b_exact, b_further, b_all) -> str:
    # Map known basis clauses to proof section labels in Part I.
    exact_ref = r"\cref{sec:exact-clause-proofs}"
    further_ref = r"\cref{sec:twenty-seven-clause-proofs}"

    def table_block(title: str, label: str, caption: str, clauses: list, proof_ref: str) -> list[str]:
        out = [
            f"\\section{{{title}}}",
            f"\\label{{{label}}}",
            "",
            r"\begin{longtable}{@{}rlp{4.0cm}@{}}",
            f"\\caption{{{caption}}}",
            f"\\label{{tab:{label}}}\\\\",
            r"\toprule",
            r"\# & Implication & Proof Location \\",
            r"\midrule",
            r"\endfirsthead",
            r"\toprule",
            r"\# & Implication & Proof Location \\",
            r"\midrule",
            r"\endhead",
            r"\bottomrule",
            r"\endfoot",
        ]
        for idx, c in enumerate(clauses, 1):
            out.append(f"{idx} & {fmt_clause(c)} & {proof_ref} \\\\")
        out.append(r"\end{longtable}")
        out.append("")
        return out

    lines = [
        "% Auto-generated by generate.py via topology_by_example.universe_basis",
        "",
    ]
    lines.extend(table_block(
        f"The {len(b_exact.clauses)} Generating Implications on the Exact Laws",
        "app-basis-exact",
        f"Minimal generating set of {len(b_exact.clauses)} $\\ZFC$ implications on the exact laws (generating {len(b_exact.primes)} minimal exclusions and leaving {u.count(names=u.exact)} admissible profiles).",
        b_exact.clauses,
        exact_ref,
    ))
    lines.extend(table_block(
        f"The {len(b_further.clauses)} Generating Implications on the Finer Laws",
        "app-basis-further",
        f"Minimal generating set of {len(b_further.clauses)} $\\ZFC$ implications on the finer laws alone (generating {len(b_further.primes)} minimal exclusions and leaving {u.count(names=[p for p in u.properties if p not in u.exact]):,} admissible combinations).",
        b_further.clauses,
        further_ref,
    ))
    lines.extend(table_block(
        f"The {len(b_all.clauses)} Generating Implications on the Full Suite",
        "app-basis-all",
        f"Minimal generating set of {len(b_all.clauses)} $\\ZFC$ implications on the full 27-law suite (generating {len(b_all.primes)} minimal exclusions and leaving {u.count(names=u.properties):,} admissible combinations).",
        b_all.clauses,
        further_ref,
    ))
    return "\n".join(lines)


def generate_universes_101(u: Universe, mat: Matrix) -> str:
    comb = safe_load_yaml((ROOT / "notes" / "forcing" / "universe-combinations.yaml").read_text(encoding="utf-8"))
    order = u.exact
    header_codes = " ".join(order)

    def bits_of(values: dict[str, bool]) -> str:
        return "".join("+" if values[k] else "-" for k in order)

    lines = [
        "% Auto-generated by generate.py from notes/forcing/universe-combinations.yaml",
        "Each of the 101 admissible profiles of the exact topological laws",
        "is listed below with its 13-bit truth-value pattern in the order",
        f"\\texttt{{{header_codes}}}, where \\texttt{{+}} indicates that the law holds",
        "and \\texttt{{-}} indicates that it fails.",
        "",
        r"\section{The Five Special Profiles}",
        r"\label{sec:app-special-profiles}",
        "",
        r"\begin{longtable}{@{}r>{\small\raggedright\arraybackslash}p{4.8cm}l>{\small\raggedright\arraybackslash}p{4.0cm}@{}}",
        r"\caption{The five special profiles outside the sixteen cardinal-characteristic cells.}",
        r"\label{tab:app-special-profiles}\\",
        r"\toprule",
        r"\# & Profile & Truth pattern & Construction \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Profile & Truth pattern & Construction \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    special_by_name = {
        s["lean"].rsplit(".", 1)[-1]: s for s in comb["special"]
    }
    realised_by_name = {
        r["lean"].rsplit(".", 1)[-1]: r for r in comb["realised"]
    }
    idx = 1
    for s in comb["special"]:
        key = s["lean"].rsplit(".", 1)[-1]
        prof = mat.profiles[key]
        bits = bits_of(prof.exact)
        by = tex_escape(", ".join(str(x) for x in s.get("by", [])))
        name = tex_mixed(str(s["name"])).replace("aleph\\_1", r"$\aleph_1$")
        lines.append(f"{idx} & {name} & \\texttt{{{bits}}} & {by} \\\\")
        idx += 1
    lines.extend([
        r"\end{longtable}",
        "",
        r"\section{The Sixteen Six-Element Cells (Ninety-Six Profiles)}",
        r"\label{sec:app-cell-profiles}",
        "",
        r"\begin{longtable}{@{}rlllcp{5.3cm}@{}}",
        r"\caption{The ninety-six cell profiles arranged by cell, cardinal-arithmetic row (\emph{power}, \emph{plain}, or \emph{qset}), and Souslin status (\textsf{T}: Souslin tree; \textsf{S}: Souslin's hypothesis).}",
        r"\label{tab:app-cell-profiles}\\",
        r"\toprule",
        r"\# & Cell & Row & Truth pattern & Tree & Construction \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Cell & Row & Truth pattern & Tree & Construction \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ])
    cell_order = list(comb["cells"].keys())
    row_order = ["power", "plain", "qset"]
    sorted_items = sorted(
        comb["realised"],
        key=lambda r: (cell_order.index(r["cell"]), row_order.index(r["row"]), 0 if r["souslin"] else 1),
    )
    for r in sorted_items:
        key = r["lean"].rsplit(".", 1)[-1]
        prof = mat.profiles[key]
        bits = bits_of(prof.exact)
        tree = r"\textsf{T}" if r["souslin"] else r"\textsf{S}"
        by = tex_escape(", ".join(str(x) for x in r.get("by", [])))
        lines.append(f"{idx} & {r['cell']} & {r['row']} & \\texttt{{{bits}}} & {tree} & \\small {by} \\\\")
        idx += 1
    lines.extend([r"\end{longtable}", ""])
    assert idx == 102, f"Expected 101 profiles, got {idx - 1}"
    return "\n".join(lines)


def _cell_symbol_tex(sym: str) -> str:
    return {
        "\u00b1\u2020": r"$\pm^\dagger$",
        "+\u2020": r"$+^\dagger$",
        "\u2212\u2020": r"$-^\dagger$",
        "-\u2020": r"$-^\dagger$",
        "\u00b1": r"$\pm$",
        "\u2212": r"$-$",
    }.get(sym, sym)


def generate_matrix_and_extrema(u: Universe, mat: Matrix) -> str:
    further = mat.further
    comb = safe_load_yaml((ROOT / "notes" / "forcing" / "universe-combinations.yaml").read_text(encoding="utf-8"))
    # Friendly short label for every exact profile.
    short_label: dict[str, str] = {}
    def _special_label(raw: str) -> str:
        return {
            "CH with a Souslin tree": r"$\CH$, tree",
            "CH with Souslin's hypothesis": r"$\CH$, $\SH$",
            "MA(aleph_1)": r"$\MA(\aleph_1)$",
            "t > aleph_1 with a Souslin tree": r"$\frakt>\aleph_1$, tree",
            "t > aleph_1 with Souslin's hypothesis and no MA(aleph_1)": r"$\frakt>\aleph_1$, $\SH$, $\neg\MA$",
        }.get(raw, tex_mixed(raw).replace("aleph_1", r"$\aleph_1$"))

    for s in comb["special"]:
        key = s["lean"].rsplit(".", 1)[-1]
        short_label[key] = _special_label(str(s["name"]))
    for r in comb["realised"]:
        key = r["lean"].rsplit(".", 1)[-1]
        tree = "T" if r["souslin"] else "S"
        short_label[key] = f"Cell {r['cell']} {r['row']} {tree}"

    cell_order = list(comb["cells"].keys())
    row_order = ["power", "plain", "qset"]
    ordered_keys = [s["lean"].rsplit(".", 1)[-1] for s in comb["special"]] + [
        r["lean"].rsplit(".", 1)[-1]
        for r in sorted(
            comb["realised"],
            key=lambda r: (cell_order.index(r["cell"]), row_order.index(r["row"]), 0 if r["souslin"] else 1),
        )
    ]

    cols = " ".join(rf"\law{{{k}}}" for k in further)
    lines = [
        "% Auto-generated by generate.py via topology_by_example.universe_matrix",
        r"\section{The Profile--Law Matrix}",
        r"\label{sec:app-matrix}",
        "",
        "In Table~\\ref{tab:app-matrix}, symbols record the status of each of the",
        "fourteen finer laws at each of the 101 exact profiles: \\textsf{Y} means",
        "implied by the profile; \\textsf{N} means refuted by the profile; $\\pm$",
        "means both signs are realised by separate models with the exact profile;",
        "$+$ and $-$ denote the sole realised sign so far; and ? means neither",
        "sign is currently witnessed. A dagger ($^\\dagger$) indicates that every",
        "recorded witness for one sign assumes a supercompact cardinal.",
        "",
        r"{\scriptsize\setlength{\tabcolsep}{2.4pt}",
        r"\begin{longtable}{@{}l" + "c" * len(further) + r"@{}}",
        r"\caption{The profile--law matrix of the finer laws over the 101 exact profiles.}",
        r"\label{tab:app-matrix}\\",
        r"\toprule",
        r"Profile & " + " & ".join(rf"\law{{{k}}}" for k in further) + r" \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Profile & " + " & ".join(rf"\law{{{k}}}" for k in further) + r" \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for key in ordered_keys:
        prof = mat.profiles[key]
        lbl = short_label.get(key, tex_escape(key))
        cells = " & ".join(_cell_symbol_tex(prof.answers[k].symbol) for k in further)
        lines.append(f"{lbl} & {cells} \\\\")
    lines.extend([
        r"\end{longtable}}",
        "",
        r"\section{The Complete Models for the Full Suite}",
        r"\label{sec:app-complete-27}",
        "",
        "Each row of Table~\\ref{tab:app-complete-27} records a single model in",
        "which every law in the full 27-law suite is simultaneously decided.",
        "Truth patterns list the exact laws in the order",
        f"\\texttt{{{' '.join(u.exact)}}} followed by the finer laws in",
        f"the order \\texttt{{{' '.join(further)}}}.",
        "",
        r"{\scriptsize\setlength{\tabcolsep}{3.5pt}",
        r"\begin{longtable}{@{}rllcc@{}}",
        r"\caption{Complete simultaneous truth patterns on the full suite realised in a single model.}",
        r"\label{tab:app-complete-27}\\",
        r"\toprule",
        r"\# & Exact Profile & Exact & Finer & Large Card. \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Exact Profile & Exact & Finer & Large Card. \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ])
    cidx = 1
    for key in ordered_keys:
        prof = mat.profiles[key]
        if not prof.complete:
            continue
        exact_bits = "".join("+" if prof.exact[k] else "-" for k in u.exact)
        lbl = short_label.get(key, tex_escape(key))
        for signs, wit in sorted(prof.complete.items()):
            f_bits = "".join("+" if s else "-" for s in signs)
            lc = "supercompact" if wit.supercompact else "none"
            lines.append(f"{cidx} & {lbl} & \\texttt{{{exact_bits}}} & \\texttt{{{f_bits}}} & {lc} \\\\")
            cidx += 1
    lines.extend([
        r"\end{longtable}}",
        "",
        r"\section{The Nine Extremal Universes for the Frontier Laws}",
        r"\label{sec:app-nine-extrema}",
        "",
        "Table~\\ref{tab:app-nine-extrema} lists the seven maximal and two",
        "minimal answer sets for the frontier laws analysed in",
        r"\cref{ch:topological-extremes,ch:extremes-and-matrix}, together with",
        "the counts of affirmed laws among the ten-law core comparison, the",
        "exact laws, and the full frontier laws.",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{The seven maximal (top) and two minimal (bottom) answer sets for the frontier laws.}",
        r"\label{tab:app-nine-extrema}",
        r"{\small\setlength{\tabcolsep}{4.5pt}",
        r"\begin{tabular}{@{}lp{5.1cm}rrr@{}}",
        r"\toprule",
        r"Construction & Affirmative Answers & Core & Exact & Frontier \\",
        r"\midrule",
    ])
    extrema_rows = [
        ("Open colouring and Martin's axiom", "W C R T K O M Hu Me Co", 7, 7, 10),
        ("Mathias and Cohen", "W E R T K O M X Hu Me", 7, 7, 10),
        ("Mathias", "W E Z T K O M X Hu Me", 7, 7, 10),
        ("Hechler", "D E R T K O M X Hu Me", 7, 8, 10),
        ("Laver", "D E Z T K O M X Hu Me", 7, 8, 10),
        ("CH and Souslin's hypothesis", "D E T O BN X Pa", 4, 6, 7),
        ("Closed partition and large meagre uniformity", "D E T O M X Pa", 5, 6, 7),
    ]
    nasty_rows = [
        ("Uniformising tower and a $Q$-set", "D", 1, 1, 1),
        ("Large splitting number and a $Q$-set", "W M Me", 2, 2, 3),
    ]
    for title, codes, s10, s13, s16 in extrema_rows:
        c_tex = " ".join(rf"\law{{{c}}}" for c in codes.split())
        lines.append(f"{title} & {c_tex} & {s10} & {s13} & {s16} \\\\")
    lines.append(r"\midrule")
    for title, codes, s10, s13, s16 in nasty_rows:
        c_tex = " ".join(rf"\law{{{c}}}" for c in codes.split())
        lines.append(f"{title} & {c_tex} & {s10} & {s13} & {s16} \\\\")
    lines.extend([
        r"\bottomrule",
        r"\end{tabular}}",
        r"\end{table}",
        "",
    ])
    return "\n".join(lines)


def generate_provenance_and_lean(
    distinct_fd: int,
    paired_splits: int,
    custom_fd_count: int,
    by_domain: dict[str, list[tuple[str, str, str, str, str]]],
) -> str:
    comb = safe_load_yaml((ROOT / "notes" / "forcing" / "universe-combinations.yaml").read_text(encoding="utf-8"))
    domain_labels = {
        "compacta-homogeneity": "Compact Hausdorff Spaces and Homogeneity",
        "topological-groups": "Topological Groups and Malykhin's Problem",
        "set-theoretic-topology": "Set-Theoretic Topology, Normality, and Moore Spaces",
        "general-ordered-topology": "Ordered Spaces, Covering, and Selection",
        "selection-principles-reals": "Selection Principles and Subsets of the Reals",
        "cp-theory-function-spaces": "Pointwise Function Spaces $C_p(X)$",
        "beta-nat-ultrafilters": r"Ultrafilters and $\beta\N\setminus\N$",
        "cardinal-invariants-partitions": "Cardinal Invariants and Partitions",
        "continua-dimension": "Continua and Dimension Theory",
        "frontier-mined": "Frontier-Mined Classification Problems",
    }

    lines = [
        "% Auto-generated by generate.py -- ONLY appendix containing Lean 4 declarations",
        r"\section{The 101 Exact-Profile Lean~4 Theorems}",
        r"\label{sec:app-lean-101}",
        "",
        "Each of the 101 exact profiles in \\cref{app:101-universes} is realised",
        "by a countable transitive model theorem in Lean~4, indexed below.",
        "",
        r"{\scriptsize\setlength{\tabcolsep}{3pt}",
        r"\begin{longtable}{@{}>{\raggedright\arraybackslash}p{2.9cm}>{\raggedright\arraybackslash}p{10.6cm}@{}}",
        r"\caption{Lean~4 declaration map for all 101 exact profiles.}",
        r"\label{tab:app-lean-101}\\",
        r"\toprule",
        r"Profile & Lean~4 Theorem \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Profile & Lean~4 Theorem \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    def _wrap_decl(name: str) -> str:
        return tex_escape(name).replace(".", r".\allowbreak{}")

    for s in comb["special"]:
        nm = tex_mixed(str(s["name"]))
        lines.append(f"{nm} & \\texttt{{{_wrap_decl(str(s['lean']))}}} \\\\")
    for r in comb["realised"]:
        tree = "T" if r["souslin"] else "S"
        nm = f"Cell {r['cell']} {r['row']} {tree}"
        lines.append(f"{nm} & \\texttt{{{_wrap_decl(str(r['lean']))}}} \\\\")
    lines.extend([
        r"\end{longtable}}",
        "",
        r"\section{Summary of Forcing-Resolved Open Problems by Domain}",
        r"\label{sec:app-op-summary}",
        "",
        f"Across the repository ledger, {distinct_fd:,} distinct open problems carry",
        f"a formal forcing certificate ({paired_splits} with paired two-sided awards),",
        f"supported by {custom_fd_count} distinct custom forcing certificates beyond the",
        "seven basic axioms ($\\CH$, $\\Diam$, $\\MA(\\aleph_1)$, $\\PFA$, $V=L$, $\\GCH$, and",
        "Souslin trees). Table~\\ref{tab:app-op-domains} breaks down the count by domain,",
        "and Table~\\ref{tab:app-op-sample} lists representative flagship entries.",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Forcing-certified open-problem resolutions grouped by catalogue domain.}",
        r"\label{tab:app-op-domains}",
        r"\begin{tabular}{@{}lr@{}}",
        r"\toprule",
        r"Domain & Certified Problems \\",
        r"\midrule",
    ])
    for dom, items in sorted(by_domain.items(), key=lambda kv: -len(kv[1])):
        dl = domain_labels.get(dom, tex_escape(dom))
        lines.append(f"{dl} & {len(items)} \\\\")
    lines.extend([
        r"\midrule",
        f"Total & {distinct_fd:,} \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{longtable}{@{}l>{\small\raggedright\arraybackslash}p{6.2cm}>{\tiny\raggedright\arraybackslash}p{5.8cm}@{}}",
        r"\caption{Selected flagship forcing-resolved open problems and their Lean~4 modules.}",
        r"\label{tab:app-op-sample}\\",
        r"\toprule",
        r"ID & Problem & Lean~4 Declaration (short) \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"ID & Problem & Lean~4 Declaration (short) \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ])
    # Deterministic selection of flagship IDs referenced across Part IV.
    flagship_ids = [
        "TBE-OP-0048", "TBE-OP-0132", "TBE-OP-0378", "TBE-OP-1013",
        "TBE-OP-1333", "TBE-OP-1341", "TBE-OP-2643", "TBE-OP-3450",
        "TBE-OP-4522", "TBE-OP-4818", "TBE-OP-4836", "TBE-OP-4911",
        "TBE-OP-4913", "TBE-OP-5892", "TBE-OP-11589", "TBE-OP-1336",
        "TBE-OP-2183", "TBE-OP-0584",
        "TBE-OP-0239", "TBE-OP-0323", "TBE-OP-0471", "TBE-OP-0483",
        "TBE-OP-0656", "TBE-OP-0663", "TBE-OP-1558", "TBE-OP-1559",
        "TBE-OP-0312", "TBE-OP-0668", "TBE-OP-2856", "TBE-OP-3965",
        "TBE-OP-2782", "TBE-OP-0867", "TBE-OP-3287", "TBE-OP-3929",
        "TBE-OP-0365", "TBE-OP-0380", "TBE-OP-0730", "TBE-OP-0953",
        "TBE-OP-0955", "TBE-OP-0098", "TBE-OP-2116", "TBE-OP-2965",
        "TBE-OP-0040", "TBE-OP-0745", "TBE-OP-0755", "TBE-OP-1400",
        "TBE-OP-2243", "TBE-OP-4781",
        "TBE-OP-0145", "TBE-OP-0156", "TBE-OP-0205", "TBE-OP-0396",
        "TBE-OP-1096", "TBE-OP-1103", "TBE-OP-0076", "TBE-OP-0112",
        "TBE-OP-3757", "TBE-OP-0089", "TBE-OP-0353", "TBE-OP-2173",
        "TBE-OP-0987", "TBE-OP-2149", "TBE-OP-2956", "TBE-OP-3003",
        "TBE-OP-3424", "TBE-OP-3734", "TBE-OP-4274", "TBE-OP-4275",
        "TBE-OP-0346", "TBE-OP-0943", "TBE-OP-0565", "TBE-OP-1783",
        "TBE-OP-0975", "TBE-OP-2139", "TBE-OP-2589",
    ]
    all_by_id = {
        row[0]: row
        for items in by_domain.values()
        for row in items
    }
    def _clean_op_title(raw: str) -> str:
        return format_math_text(raw)

    for pid in flagship_ids:
        if pid not in all_by_id:
            continue
        _, title, _, decl, _ = all_by_id[pid]
        short_decl = decl.removeprefix("TopologyByExample.OpenProblems.").removeprefix("TopologyByExample.")
        lines.append(f"\\texttt{{{pid}}} & {_clean_op_title(title)} & \\texttt{{{_wrap_decl(short_decl)}}} \\\\")
    lines.extend([
        r"\end{longtable}",
        "",
    ])
    return "\n".join(lines)


def build_all() -> dict[str, str]:
    tables = load_tables()
    u = Universe("lean", tables)
    mat = Matrix(u)
    b_exact = basis(u, u.exact)
    b_further = basis(u, mat.further)
    b_all = basis(u, u.properties)
    cons_yaml = safe_load_yaml((ROOT / "content" / "consistency.yaml").read_text(encoding="utf-8"))
    distinct_fd, paired_splits, custom_fd_count, by_domain = _collect_forcing_solutions()
    forcing_files = _count_forcing_lean_files()

    outputs: dict[str, str] = {
        "meta.tex": generate_meta(
            u, mat,
            len(b_exact.clauses), len(b_further.clauses), len(b_all.clauses),
            len(cons_yaml), distinct_fd, paired_splits, custom_fd_count, forcing_files,
        ),
        "laws_and_axioms.tex": generate_laws_and_axioms(u),
        "clause_bases.tex": generate_clause_bases(u, b_exact, b_further, b_all),
        "universes_101.tex": generate_universes_101(u, mat),
        "matrix_and_extrema.tex": generate_matrix_and_extrema(u, mat),
        "provenance_and_lean.tex": generate_provenance_and_lean(
            distinct_fd, paired_splits, custom_fd_count, by_domain
        ),
    }
    outputs["references.bib"] = generate_bib(
        cited_entries(
            MONOGRAPH_DIR.name,
            MONOGRAPH_DIR,
            ROOT / "monographs" / "preamble.tex",
            outputs,
            load_source_index(),
        )
    )
    return outputs


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Verify generated files are up to date")
    args = parser.parse_args()

    try:
        outputs = build_all()
    except BibliographyError as exc:
        print(exc, file=sys.stderr)
        sys.exit(1)

    if args.check:
        stale = []
        for name, content in outputs.items():
            p = GEN_DIR / name
            if not p.is_file() or p.read_text(encoding="utf-8") != content:
                stale.append(name)
        if stale:
            print(f"Stale generated files in {GEN_DIR}: {', '.join(stale)}", file=sys.stderr)
            sys.exit(1)
        return

    GEN_DIR.mkdir(parents=True, exist_ok=True)
    for name, content in outputs.items():
        (GEN_DIR / name).write_text(content, encoding="utf-8")
    print(f"Generated {len(outputs)} files in {GEN_DIR}")


if __name__ == "__main__":
    main()
