"""Generate the Lean upper bound for the projected finite T0 rows.

The finite-space study projects its 32 coordinates onto 23 (`projected` in
`lean/TopologyByExample/Slices/FiniteT0/WitnessCode.lean`).  The witness modules
`Slices/FiniteT0/Witnesses/Batch*.lean` realise 230 rows.  This tool holds a list of
clauses over the 23 coordinates, each proved valid for all finite T0 spaces in the
`Slices/FiniteT0/UpperBound*` modules, checks that the rows satisfying every clause are
exactly the 230 witness rows, and writes `Slices/FiniteT0/UpperBound.lean`: the clause
list, the witness words and a decision-tree certificate (`Slices.Sparse.Certificate`)
checked by `decide +kernel`, from which at most 230 rows are realised.

    uv run tools/gen_finite_t0_upper_bound.py [--check]
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean" / "TopologyByExample" / "Slices" / "FiniteT0"
OUTPUT = LEAN_DIR / "UpperBound.lean"
VALID = LEAN_DIR / "UpperBoundClauses.lean"
FINAL = LEAN_DIR / "UpperBoundFinal.lean"
CLAUSE_MODULES = ("Basic", "Basic2", "Maps", "Aut", "Homotopy")
N = 23

NAMES = (
    "discrete", "indiscrete", "empty", "size-one", "almost-discrete",
    "uniquely-homogeneous", "rigid", "abelian-homeomorphism-group", "normal",
    "completely-normal", "semiregular", "extremally-disconnected", "dim-at-most-one",
    "connected", "hereditarily-connected", "hyperconnected", "ultraconnected",
    "biconnected", "has-dispersion-point", "fixed-point-property",
    "homeomorphism-fixed-point-property", "h-space", "euler-characteristic-zero",
)

T, F = True, False

# (Lean name, clause as (coordinate, value) literals).  Each clause is proved valid in
# the hand-written modules `Slices/FiniteT0/UpperBound{Basic,Basic2,Maps,Aut,Homotopy}.lean`.
CLAUSES: tuple[tuple[str, tuple[tuple[int, bool], ...]], ...] = (
    ("clause_discrete_almostDiscrete", ((0, F), (4, F))),
    ("clause_discrete_completelyNormal", ((0, F), (9, T))),
    ("clause_discrete_semiregular", ((0, F), (10, T))),
    ("clause_discrete_extremallyDisconnected", ((0, F), (11, T))),
    ("clause_uniquelyHomogeneous_discrete", ((0, T), (5, F))),
    ("clause_indiscrete_uniquelyHomogeneous", ((1, F), (5, T))),
    ("clause_indiscrete_biconnected", ((1, F), (17, T))),
    ("clause_empty_indiscrete", ((1, T), (2, F))),
    ("clause_sizeOne_indiscrete", ((1, T), (3, F))),
    ("clause_empty_dispersion", ((2, F), (18, F))),
    ("clause_empty_eulerZero", ((2, F), (22, T))),
    ("clause_sizeOne_dispersion", ((3, F), (18, T))),
    ("clause_almostDiscrete_completelyNormal", ((4, F), (9, T))),
    ("clause_almostDiscrete_hfpp", ((4, F), (20, T))),
    ("clause_uniquelyHomogeneous_abelian", ((5, F), (7, T))),
    ("clause_rigid_abelian", ((6, F), (7, T))),
    ("clause_hereditarilyConnected_rigid", ((6, T), (14, F))),
    ("clause_normal_dimAtMostOne", ((8, F), (12, T))),
    ("clause_completelyNormal_normal", ((8, T), (9, F))),
    ("clause_ultraconnected_normal", ((8, T), (16, F))),
    ("clause_hereditarilyConnected_completelyNormal", ((9, T), (14, F))),
    ("clause_hyperconnected_extremallyDisconnected", ((11, T), (15, F))),
    ("clause_hyperconnected_connected", ((13, T), (15, F))),
    ("clause_ultraconnected_connected", ((13, T), (16, F))),
    ("clause_biconnected_connected", ((13, T), (17, F))),
    ("clause_fpp_connected", ((13, T), (19, F))),
    ("clause_hereditarilyConnected_hyperconnected", ((14, F), (15, T))),
    ("clause_dispersion_biconnected", ((17, T), (18, F))),
    ("clause_fpp_hfpp", ((19, F), (20, T))),
    ("clause_discrete_hfpp_sizeOne", ((0, F), (3, T), (20, F))),
    ("clause_discrete_abelian_uniquelyHomogeneous", ((0, F), (5, T), (7, F))),
    ("clause_normal_eulerZero_discrete", ((0, T), (8, F), (22, F))),
    ("clause_semiregular_extremallyDisconnected_discrete", ((0, T), (10, F), (11, F))),
    ("clause_extremallyDisconnected_discrete_hSpace", ((0, T), (11, F), (21, T))),
    ("clause_rigid_indiscrete_hfpp", ((1, T), (6, F), (20, T))),
    ("clause_normal_empty_hSpace", ((2, T), (8, F), (21, T))),
    ("clause_extremallyDisconnected_eulerZero_empty", ((2, T), (11, F), (22, F))),
    ("clause_almostDiscrete_semiregular_extremallyDisconnected", ((4, F), (10, T), (11, T))),
    ("clause_almostDiscrete_ultraconnected_dispersion", ((4, F), (16, F), (18, T))),
    ("clause_biconnected_almostDiscrete_extremallyDisconnected", ((4, T), (11, T), (17, F))),
    ("clause_dispersion_rigid_hereditarilyConnected", ((6, F), (14, T), (18, F))),
    ("clause_dispersion_abelian_dimAtMostOne", ((7, F), (12, T), (18, F))),
    ("clause_normal_connected_ultraconnected", ((8, F), (13, F), (16, T))),
    ("clause_completelyNormal_hyperconnected_hereditarilyConnected", ((9, F), (14, T), (15, F))),
    ("clause_biconnected_completelyNormal_dispersion", ((9, T), (17, F), (18, T))),
    ("clause_extremallyDisconnected_connected_hyperconnected", ((11, F), (13, F), (15, T))),
    ("clause_connected_hSpace_fpp", ((13, F), (19, T), (21, F))),
    ("clause_connected_hSpace_eulerZero", ((13, F), (21, F), (22, F))),
    ("clause_normal_dispersion_discrete_almostDiscrete", ((0, T), (4, T), (8, F), (18, F))),
    ("clause_completelyNormal_semiregular_rigid_discrete",
     ((0, T), (6, F), (9, F), (10, F))),
    ("clause_dispersion_dimAtMostOne_abelian_normal", ((7, T), (8, T), (12, F), (18, F))),
    ("clause_completelyNormal_semiregular_abelian_hfpp",
     ((0, T), (7, F), (9, F), (10, F), (20, T))),
)


def witness_words() -> list[int]:
    """The 230 words of the witness modules, in order."""
    words: list[int] = []
    for path in sorted((LEAN_DIR / "Witnesses").glob("Batch*.lean")):
        match = re.search(r"Words : List ℕ :=\s*\[([^\]]*)\]", path.read_text(encoding="utf-8"))
        if match is None:
            raise ValueError(f"no word list in {path}")
        words += [int(x) for x in re.findall(r"\d+", match.group(1))]
    return words


def satisfies(word: int, clause: tuple[tuple[int, bool], ...]) -> bool:
    return any(((word >> i) & 1 == 1) == b for i, b in clause)


def models(clauses) -> list[int]:
    """All words below 2^N satisfying every clause, by bit-parallel big integers."""
    size = 1 << N
    every = (1 << size) - 1

    def lit(i: int, b: bool) -> int:
        mask, width = ((1 << (1 << i)) - 1) << (1 << i), 1 << (i + 1)
        while width < size:
            mask |= mask << width
            width *= 2
        return mask if b else every ^ mask

    masks = {(i, b): lit(i, b) for i in range(N) for b in (False, True)}
    alive = every
    for clause in clauses:
        sat = 0
        for literal in clause:
            sat |= masks[literal]
        alive &= sat
    if alive.bit_count() > 10_000:
        raise ValueError(f"the clauses allow {alive.bit_count()} rows")
    found = []
    while alive:
        low = alive & -alive
        found.append(low.bit_length() - 1)
        alive ^= low
    return found


class Node:
    __slots__ = ("kind", "value", "no", "yes")

    def __init__(self, kind, value, no=None, yes=None):
        self.kind, self.value, self.no, self.yes = kind, value, no, yes


def certificate(clauses, words: list[int]) -> Node:
    """A decision tree: split on coordinates until a clause is falsified or a word is fixed."""
    index = {w: j for j, w in enumerate(words)}

    def build(pos: int, neg: int) -> Node:
        for k, clause in enumerate(clauses):
            if all((neg if b else pos) >> i & 1 for i, b in clause):
                return Node("reject", k)
        if pos | neg == (1 << N) - 1:
            return Node("accept", index[pos])
        free = [i for i in range(N) if not (pos | neg) >> i & 1]
        # Prefer a coordinate whose value some live clause is waiting for; then the most frequent.
        best, score = free[0], (-1, -1)
        for i in free:
            unit = sum(1 for clause in clauses
                       if any(j == i for j, _ in clause)
                       and all((neg if b else pos) >> j & 1 for j, b in clause if j != i))
            freq = sum(1 for clause in clauses for j, _ in clause if j == i
                       and not any(((pos if b else neg) >> j2 & 1) for j2, b in clause))
            if (unit, freq) > score:
                best, score = i, (unit, freq)
        return Node("split", best, build(pos, neg | 1 << best), build(pos | 1 << best, neg))

    return build(0, 0)


def term(node: Node) -> str:
    if node.kind == "reject":
        return f"(.reject {node.value})"
    if node.kind == "accept":
        return f"(.accept {node.value})"
    return f"(.split {node.value} {term(node.no)} {term(node.yes)})"


def count(node: Node) -> int:
    return 1 if node.kind != "split" else 1 + count(node.no) + count(node.yes)


def wrap(items: list[str], indent: str, width: int = 100) -> list[str]:
    lines, line = [], indent
    for k, item in enumerate(items):
        piece = item + ("," if k < len(items) - 1 else "]")
        if len(line) + len(piece) + 1 > width:
            lines.append(line.rstrip())
            line = indent
        line += piece + " "
    lines.append(line.rstrip())
    return lines


def render(words: list[int], tree: Node) -> str:
    k, m = len(CLAUSES), len(words)
    clause_items = ["[" + ", ".join(f"({i}, {'true' if b else 'false'})" for i, b in c) + "]"
                    for _, c in CLAUSES]
    out = [
        "/-",
        "Copyright (c) 2026 David R. MacIver. All rights reserved.",
        "Released under Apache 2.0 license as described in the file LICENSE.",
        "Authors: David R. MacIver",
        "-/",
        "module",
        "",
        "public import TopologyByExample.Slices.FiniteT0.UpperBoundDefs",
        "",
        "/-!",
        "# At most 230 projected finite T₀ rows",
        "",
        f"The {k} clauses of `upperClauses` over the 23 projected coordinates are satisfied by",
        f"exactly {m} rows, those of `allowedWords`. A decision tree on the coordinates",
        "(`upperCertificate`), checked by `decide +kernel`, shows that every row satisfying the",
        "clauses is one of them. Hence, if every clause is valid for finite T₀ spaces, at most",
        f"{m} rows of projected values are realised (`ncard_realisedProjections_le_of_valid`).",
        "",
        "GENERATED by `tools/gen_finite_t0_upper_bound.py`. Do not edit by hand: change the",
        "generator and regenerate.",
        "",
        "The generator was written by Claude (Anthropic's AI model) working under the direction of",
        "David R. MacIver, who reviews it and is responsible for it.",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace TopologyByExample.FinitePoset.UpperBound",
        "",
        "open Slices.Sparse",
        "",
        "/-- The clauses of the upper bound; clause `j` is proved valid by the theorem",
        "`clause_…` listed at position `j` of the generator's table. -/",
        "def upperClauses : List (List (Literal 23)) :=",
    ]
    clause_lines = wrap(clause_items, "  ")
    clause_lines[0] = "  [" + clause_lines[0][2:]
    out += clause_lines
    out += [
        "",
        "/-- The words of the rows allowed by the clauses: bit `i` is coordinate `i`. -/",
        "def allowedWords : List ℕ :=",
    ]
    word_lines = wrap([str(w) for w in words], "  ")
    word_lines[0] = "  [" + word_lines[0][2:]
    out += word_lines
    out += [
        "",
        "/-- The allowed rows. -/",
        "def allowedRows (j : Fin " + str(m) + ") : Slices.Row 23 := fun i ↦",
        "  (allowedWords.getD j 0).testBit i",
        "",
        "/-- The clauses, indexed. -/",
        f"def clauseAt (j : Fin {k}) : List (Literal 23) := upperClauses.getD j []",
        "",
        "/-- The decision tree covering the models of the clauses. -/",
        f"def upperCertificate : Certificate 23 {m} {k} :=",
    ]
    body = term(tree)
    lines, line = [], "  "
    for tok in re.findall(r"\(|\)|[^()\s]+", body):
        piece = tok if tok in "()" else tok
        if line and not line.endswith("(") and tok != ")" and not line.endswith(" "):
            piece = " " + piece
        if len(line) + len(piece) > 100:
            lines.append(line.rstrip())
            line = "    " + piece.lstrip()
        else:
            line += piece
    lines.append(line)
    out += lines
    out += [
        "",
        "theorem upperCertificate_check :",
        "    upperCertificate.checkMask id allowedRows clauseAt 0 0 = true := by",
        "  decide +kernel",
        "",
        "theorem allowedWords_length : allowedWords.length = " + str(m) + " := by decide +kernel",
        "",
        "theorem upperClauses_length : upperClauses.length = " + str(k) + " := by decide +kernel",
        "",
        "/-- **Upper bound, given the clauses.** If every clause of `upperClauses` is valid for",
        f"finite T₀ spaces, at most {m} rows of projected values are realised. -/",
        "theorem ncard_realisedProjections_le_of_valid",
        "    (h : ∀ cl ∈ upperClauses, ClauseValid cl) :",
        f"    realisedProjections.ncard ≤ {m} := by",
        "  refine Slices.Sparse.ncard_le_of_cover _ allowedRows fun r hr ↦ ?_",
        "  refine Certificate.coversMask id allowedRows clauseAt upperCertificate",
        "    upperCertificate_check r fun j ↦ (h _ ?_).satisfies hr",
        "  have hj : j.val < upperClauses.length := by rw [upperClauses_length]; exact j.isLt",
        "  rw [clauseAt, List.getD_eq_getElem _ _ hj]",
        "  exact List.getElem_mem hj",
        "",
        "end TopologyByExample.FinitePoset.UpperBound",
        "",
    ]
    return "\n".join(out)


def proof_header(imports: list[str], title: str, description: str) -> str:
    out = [
        "/-",
        "Copyright (c) 2026 David R. MacIver. All rights reserved.",
        "Released under Apache 2.0 license as described in the file LICENSE.",
        "Authors: David R. MacIver",
        "-/",
        "module",
        "",
    ]
    out += [f"public import TopologyByExample.Slices.FiniteT0.{m}" for m in imports]
    return out + [
        "",
        "/-!",
        "# " + title,
        "",
        description,
        "",
        "Generated by `tools/gen_finite_t0_upper_bound.py`.",
        "The generator was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)",
        "working under the direction of David R. MacIver, who reviews it and is responsible for it.",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace TopologyByExample.FinitePoset.UpperBound",
        "",
    ]


def render_valid() -> str:
    out = proof_header(
        ["UpperBound", *("UpperBound" + m for m in CLAUSE_MODULES)],
        "At most 230 projected finite T₀ rows",
        f"Each of the {len(CLAUSES)} clauses is valid for all finite T₀ spaces. Together with the\n"
        "decision tree this bounds the number of realised projections.",
    )
    out += [
        "open Slices.Sparse",
        "",
        "private theorem forall_cons {P : List (Literal 23) → Prop} {a : List (Literal 23)}",
        "    {l : List (List (Literal 23))} (ha : P a) (hl : ∀ x ∈ l, P x) : ∀ x ∈ a :: l, P x :=",
        "  List.forall_mem_cons.mpr ⟨ha, hl⟩",
        "",
        "/-- Every clause of the upper bound is valid for finite T₀ spaces. -/",
        "theorem upperClauses_valid : ∀ cl ∈ upperClauses, ClauseValid cl :=",
    ]
    for name, _ in CLAUSES:
        out.append(f"  forall_cons {name} <|")
    out.append("  fun _ h ↦ absurd h List.not_mem_nil")
    out += [
        "",
        "/-- **At most 230 projected rows are realised by finite T₀ spaces.** -/",
        "theorem ncard_realisedProjections_le : realisedProjections.ncard ≤ 230 :=",
        "  ncard_realisedProjections_le_of_valid upperClauses_valid",
        "",
        "end TopologyByExample.FinitePoset.UpperBound",
        "",
    ]
    return "\n".join(out)


def render_final() -> str:
    out = proof_header(
        ["UpperBoundClauses", "Witnesses"],
        "Exactly 230 projected finite T₀ rows",
        "The witnesses attain the upper bound given by the exclusion clauses.",
    )
    out += [
        "/-- **Exactly 230 projected rows are realised by finite T₀ spaces.** -/",
        "theorem ncard_realisedProjections : realisedProjections.ncard = 230 :=",
        "  le_antisymm ncard_realisedProjections_le Witnesses.le_ncard_realisedProjections",
        "",
        "end TopologyByExample.FinitePoset.UpperBound",
        "",
    ]
    return "\n".join(out)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="fail if the output is out of date")
    args = parser.parse_args()
    words = witness_words()
    clauses = [c for _, c in CLAUSES]
    for name, clause in CLAUSES:
        bad = [w for w in words if not satisfies(w, clause)]
        if bad:
            sys.exit(f"{name} excludes witness word {bad[0]}")
    allowed = models(clauses)
    if sorted(allowed) != sorted(words) or len(set(words)) != len(words):
        sys.exit(f"the clauses allow {len(allowed)} rows, not the {len(words)} witness rows")
    tree = certificate(clauses, words)
    outputs = {OUTPUT: render(words, tree), VALID: render_valid(), FINAL: render_final()}
    if args.check:
        for path, text in outputs.items():
            if not path.exists() or path.read_text(encoding="utf-8") != text:
                sys.exit(f"{path.relative_to(ROOT)} is out of date")
        return
    for path, text in outputs.items():
        if not path.exists() or path.read_text(encoding="utf-8") != text:
            path.write_text(text, encoding="utf-8")
    print(f"{len(CLAUSES)} clauses, {len(words)} rows, certificate with {count(tree)} nodes")


if __name__ == "__main__":
    main()
