#!/usr/bin/env python3
"""Find declaration-name clashes in the Halbeisen tree (DECISIONS H2), and duplicate statements. Two files
declaring the same full name cannot both be imported by the library root.

  hb_dedupe.py            report name clashes and duplicate statements (exit 1 if any)
  hb_dedupe.py --apply    before the statement freeze only: rename the clashing declaration in the file that
                          comes LATER in the book by appending a prime (Mathlib's convention for a variant),
                          inside that file only; the report says what was renamed. Never run after the freeze.
                          Duplicate statements are only reported, never fixed.

Duplicate statements: two theorems (or `: Prop` definitions: Cited, RelatedResult, Unproved) anywhere in the tree
whose statements are equal after normalisation (whitespace, comments, binder names renamed by order of
appearance, `theorem` statement and `def … : Prop :=` body compared alike) are reported as `DUPSTMT` (exit 1)
when two item files are involved, as `DUPSTMT-GLOSSARY` (informational) when an item restates a glossary lemma. It usually
means an erratum "repair" or a fixer made one item restate another (DECISIONS E1); the coordinator decides.
Private helper declarations are ignored. `--names-only` skips this check.
"""
from __future__ import annotations

import argparse
import collections
import re
import sys

from hb_common import CHAPTERS, HAL, LT, lean_rel, load_items, strip_comments

DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+)?(?:protected\s+)?"
                  r"(?:theorem|lemma|def|abbrev|structure|class|inductive|instance)\s+([^\s(:{\[]+)", re.M)
NS = re.compile(r"^\s*(namespace|end|section)\s*([\w.]*)", re.M)


def full_names(text: str) -> list[str]:
    """Declared names with the enclosing namespaces (sections do not add a prefix)."""
    text = strip_comments(text)
    events = sorted([(m.start(), "ns", m.group(1), m.group(2)) for m in NS.finditer(text)] +
                    [(m.start(), "decl", m.group(1), "") for m in DECL.finditer(text)])
    stack: list[tuple[str, str]] = []
    out = []
    for _, kind, a, b in events:
        if kind == "ns":
            if a in ("namespace", "section"):
                stack.append((a, b))
            elif stack:
                stack.pop()
        else:
            prefix = ".".join(n for k, n in stack if k == "namespace" and n)
            out.append(a if a.startswith("_root_.") else (f"{prefix}.{a}" if prefix else a))
    return out


STMT = re.compile(r"^(?!\s*private\b)\s*(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+)?(?:protected\s+)?"
                  r"(theorem|lemma|def|abbrev)\s+([^\s(:{\[]+)(.*?)(?=:=|\bwhere\b|\n\s*\||\Z)", re.M | re.S)
IDENT = r"[^\W\d][\w'.!?₀-₉ᵢ-ᵪ]*"


def _binders(sig: str) -> list[str]:
    names: list[str] = []
    pats = [r"[({⦃]\s*([^():{}\[\]⦃⦄]+?)\s*:(?!=)",          # (x y : T), {x : T}, ⦃x : T⦄
            r"[∀∃λ]\s*([^,:]+?)\s*[,:]",                       # ∀ x y, ∃ x ∈ S, ∀ x : T,
            r"\bfun\s+(.+?)\s*(?:=>|↦)"]
    for pat in pats:
        for m in re.finditer(pat, sig):
            for tok in m.group(1).replace("(", " ").replace(")", " ").split():
                if not re.fullmatch(IDENT, tok):
                    break                      # stop at ∈, ≥, … (`∀ x ∈ S`)
                if tok != "_" and tok not in names:
                    names.append(tok)
    order = {n: sig.find(n) for n in names}
    return sorted(names, key=lambda n: order[n])


def norm_statement(kind: str, rest: str, after: str) -> str | None:
    """Normalised proposition of a declaration, or None if it is not a theorem or a Prop definition."""
    if kind in ("theorem", "lemma"):
        sig = rest
    else:
        m = re.fullmatch(r"(.*?):\s*Prop\s*", rest, re.S)
        if not m:
            return None
        body = re.split(r"\n(?=\s*\n|\S)", after, maxsplit=1)[0]
        sig = f"{m.group(1)} : {body}"
    sig = " ".join(sig.split())
    for k, n in enumerate(_binders(sig)):
        sig = re.sub(r"(?<![\w.'])" + re.escape(n) + r"(?![\w'])", f"#{k}", sig)
    sig = re.sub(r"(?<![\w.])_(?=[^\W\d_])", "", sig)
    return " ".join(sig.split())


def statements(text: str) -> list[tuple[str, str]]:
    text = strip_comments(text)
    names = full_names(text)
    out = []
    for m in STMT.finditer(text):
        after = text[m.end():].removeprefix(":=")
        key = norm_statement(m.group(1), m.group(3), after)
        if key:
            short = m.group(2)
            full = next((n for n in names if n == short or n.endswith("." + short)), short)
            out.append((full, key))
    return out


def book_rank() -> dict[str, int]:
    rank, k = {}, 0
    for ch in CHAPTERS:
        for it in load_items(ch):
            rel = lean_rel(it["id"], ch)
            if rel:
                rank[rel] = k
                k += 1
    return rank


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--names-only", action="store_true")
    a = ap.parse_args()
    dup = 0 if a.names_only else duplicate_statements()
    where = collections.defaultdict(list)
    for p in sorted(HAL.rglob("*.lean")):
        rel = p.relative_to(LT).as_posix()
        for n in full_names(p.read_text()):
            where[n].append(rel)
    clashes = {n: fs for n, fs in where.items() if len(fs) > 1}
    if not clashes:
        print("DEDUPE OK" if not dup else f"DEDUPE: no name clashes; {dup} duplicate statement group(s) between items")
        return 1 if dup else 0
    rank = book_rank()
    for n, fs in sorted(clashes.items()):
        fs = sorted(fs, key=lambda r: rank.get(r, 10**9))
        print(f"CLASH {n}: {', '.join(fs)}")
        if a.apply:
            short = n.split(".")[-1]
            for later in fs[1:]:
                path = LT / later
                if later.startswith("Halbeisen/Glossary"):
                    print(f"  not renaming in glossary file {later}: fix by hand")
                    continue
                new = short + "'"
                txt = path.read_text()
                path.write_text(re.sub(r"(?<![\w.'])" + re.escape(short) + r"(?![\w'])", new, txt))
                print(f"  renamed {short} -> {new} in {later}")
    return 0 if a.apply and not dup else 1


def duplicate_statements() -> int:
    """Report groups of declarations with the same normalised statement; never fixes anything."""
    by = collections.defaultdict(list)
    for p in sorted(HAL.rglob("*.lean")):
        rel = p.relative_to(LT).as_posix()
        for name, key in statements(p.read_text()):
            by[key].append(f"{name} ({rel})")
    groups = [v for v in by.values() if len(v) > 1]
    serious = 0
    for v in groups:
        items = [x for x in v if "/Glossary" not in x]
        if len(items) > 1:
            serious += 1
            print(f"DUPSTMT {' == '.join(v)}")
        else:   # an item restating a glossary lemma (the book proves a basic fact the glossary also needs)
            print(f"DUPSTMT-GLOSSARY (informational) {' == '.join(v)}")
    return serious


if __name__ == "__main__":
    sys.exit(main())
