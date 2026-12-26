"""Check the two factors of the classification and typeset the witness atlas."""

import argparse
from collections import Counter
from datetime import date
from itertools import combinations, product
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import chain_resolvent, load_content
from topology_by_example.monograph_bib import cited_entries
from topology_by_example.sparse_studies import recipe_pattern
from topology_by_example.yaml_load import safe_load_yaml

LOCAL = "ABCDEFGHIJKL"
OTHER = "MNOPQRST"
KEY = dict(zip(LOCAL + OTHER, """
    locally-contractible lc locally-simply-connected lc-one
    weakly-locally-contractible weakly-locally-simply-connected
    semilocally-contractible semilocally-simply-connected
    locally-connected locally-path-connected locally-injectively-path-connected open-path-components
    compact locally-compact first-countable t0 separable paracompact sigma-compact sequential
""".split(), strict=True))

# A letter names the property kept false. S (sigma-compactness) has three maximal examples.
EXAMPLES = {
    "A": ("open-extension(descending-spheres-times-right-interval)", r"$o(D_2\times J)$"),
    "B": ("open-extension(countable-power(sphere))", r"$o((S^2)^{\N})$"),
    "C": ("open-extension(descending-circles-times-right-interval)", r"$o(D_1\times J)$"),
    "D": ("open-extension(countable-power-circle)", r"$o((S^1)^{\N})$"),
    "E": ("descending-spheres-times-right-interval", r"$D_2\times J$"),
    "F": ("descending-circles-times-right-interval", r"$D_1\times J$"),
    "G": ("countable-power(sphere)", r"$(S^2)^{\N}$"),
    "H": ("countable-power-circle", r"$(S^1)^{\N}$"),
    "I": ("comb-space", "Comb space"),
    "J": ("open-extension-cofinite-naturals", r"$o(\N_{\mathrm{cof}})$"),
    "K": ("sierpinski-space", r"Sierpi\'nski space"),
    "L": ("cofinite-naturals", r"$\N_{\mathrm{cof}}$"),
    "M": ("real-line", r"$\R$"),
    "N": ("product(open-extension(closed-extension(rationals)), unit-interval)", r"$o(c(\Q))\times I$"),
    "O": ("cofinite-reals", r"$\R_{\mathrm{cof}}$"),
    "P": ("indiscrete-reals", r"Indiscrete $\R$"),
    "Q": ("product(closed-ray-omega-one, unit-interval)", r"$\omega_1$ with upper sets, times $I$"),
    "R": ("right-order-reals", r"$\R$ with the right order topology"),
    "SN": ("real-power", r"$\R^{\N}$"),
    "SQ": ("discrete-reals", r"Discrete $\R$"),
    "SR": ("everywhere-doubled-line", "Everywhere doubled line"),
    "T": ("stone-cech-extension-cylinder", r"$c(\beta\N)\times I$"),
}

ARROWS = {
    "A": "BCE", "B": "DG", "C": "DF", "D": "HJ", "E": "FG", "F": "HL",
    "G": "HL", "J": "IL", "K": "J", "M": "RS", "O": "T", "NQR": "S",
}
CHAINS = {
    "O": ("first-countable-implies-frechet-urysohn", "frechet-urysohn-implies-sequential"),
    "NQR": (
        "separable-implies-countable-chain-condition",
        "paracompact-countable-chain-condition-implies-lindelof",
        "lindelof-weakly-locally-compact-implies-sigma-compact",
        "locally-compact-implies-weakly-locally-compact",
    ),
}


def check_laws(content):
    """Identify each printed restriction and each use of conjunction with a catalogue law."""
    def theorem(tid):
        t = content.theorems[tid]
        if t.status != "lean" or t.axioms or t.conditions:
            raise ValueError(f"Expected an unconditional law: {tid}")
        return t

    for p in KEY.values():
        t = theorem("sum-" + p)
        if (t.operator, t.rule, t.rule_property) != ("sum", "iff-all", p):
            raise ValueError(f"Disjoint sums must take conjunction for {p}")
    for lhs, rhs in ARROWS.items():
        for y in rhs:
            if lhs in CHAINS:
                for tid in CHAINS[lhs]:
                    theorem(tid)
                forbidden = chain_resolvent(content, CHAINS[lhs])
            else:
                forbidden = theorem(f"{KEY[lhs]}-implies-{KEY[y]}").forbidden()
            if set(forbidden) != {(KEY[x], True) for x in lhs} | {(KEY[y], False)}:
                raise ValueError(f"Wrong implication for {lhs} -> {y}")


def subsets(values):
    for n in range(len(values) + 1):
        yield from combinations(values, n)


def atlas(letters, examples):
    """Generate both bounds independently, representing a profile by the properties it fails."""
    rules = [(set(lhs), y) for lhs, rhs in ARROWS.items() for y in rhs if y in letters]
    allowed = {frozenset(f) for f in subsets(letters)
               if all(y not in f or not xs.isdisjoint(f) for xs, y in rules)}
    generators = {k: f for k, f in examples.items() if k[0] in letters}
    for x in letters:
        minimal = {f for f in allowed if x in f and not any(x in g and g < f for g in allowed)}
        actual = {f for k, f in generators.items() if k[0] == x}
        if actual != minimal:
            raise ValueError(f"Wrong maximal examples omitting {x}: {actual} vs {minimal}")

    # Enumerate by increasing length. Taking disjoint sums unions the failures.
    shortest = {}
    for indices in subsets(generators):
        failures = frozenset().union(*(generators[k] for k in indices))
        shortest.setdefault(failures, indices)
    if shortest.keys() != allowed:
        raise ValueError(f"The sums and the implications disagree on {letters}")
    return {"".join("0" if x in f else "1" for x in letters): indices
            for f, indices in shortest.items()}


def label(index):
    return index if len(index) == 1 else "S_{" + index[1] + "}"


def example_table(letters, failures):
    lines = []
    for k, (_, name) in EXAMPLES.items():
        if k[0] in letters:
            absent = r"\,".join(x for x in letters if x in failures[k])
            lines.append(rf"\hypertarget{{g:{k}}}{{\({label(k)}\)}} & {name} & \({absent}\) \\")
    return "\n".join(lines) + "\n"


def table(atlas, columns):
    """Group profiles into equally tall columns by D or by the pair O,T."""
    def cell(bits):
        digits = r"\,".join(bits[j:j + 4] for j in range(0, len(bits), 4))
        indices = r"\,".join(rf"\hyperlink{{g:{k}}}{{{label(k)}}}" for k in atlas[bits])
        choice = rf"\({indices}\)" if indices else "---"
        return rf"\texttt{{{digits}}} & {choice}"

    groups = [sorted(p for p in atlas if tuple(p[i] for i in columns) == value)
              for value in sorted({tuple(p[i] for i in columns) for p in atlas})]
    lines = []
    for i, patterns in enumerate(zip(*groups, strict=True)):
        if i and i % 5 == 0:
            lines.append(r"\addlinespace[2.5pt]")
        lines.append(" & ".join(map(cell, patterns)) + r" \\")
    return "\n".join(lines) + "\n"


def build_all():
    meta = safe_load_yaml((HERE / "monograph.yaml").read_text())
    content = load_content()
    study = content.slices[meta["slice"]]
    if tuple(KEY.values()) != tuple(study.properties) or study.ambient:
        raise ValueError("Update the key for this study")
    check_laws(content)
    failures = {}
    for k, (recipe, _) in EXAMPLES.items():
        mask, _ = recipe_pattern(content, study.properties, recipe)
        failures[k] = frozenset(x for i, x in enumerate(KEY) if not mask & (1 << i))
    local, other = atlas(LOCAL, failures), atlas(OTHER, failures)
    pairs = {a + b for a, b in product(local, other)}
    manifest = study.sparse.manifest
    if len(local) != 56 or len(other) != 114 or pairs != set(manifest["candidate_patterns"]):
        raise ValueError("The 22 implications must give exactly the projected candidates")
    if pairs != {w["pattern"] for w in manifest["witnesses"]}:
        raise ValueError("The study must witness every pair unconditionally")

    lengths = Counter(max(1, len(a) + len(b)) for a in local.values() for b in other.values())
    if max(lengths) != 9 or lengths[9] != 12:
        raise ValueError("Check the nine-summand example")
    counts = " & ".join(f"{lengths[n]:,}" for n in range(1, 10))
    stamp = date.fromisoformat(meta["date"])
    macros = {
        "MonographFullTitle": "Topology by Example (WIP): " + meta["title"],
        "MonographTitle": meta["title"],
        "MonographSubtitle": meta["subtitle"],
        "MonographVersion": meta["version"],
        "MonographDate": stamp.strftime("%d %B %Y"),
        "MonographYear": stamp.year,
        "TotalProfiles": f"{len(pairs):,}",
        "Impossible": f"{2 ** len(KEY) - len(pairs):,}",
    }
    outputs = {
        "meta.tex": "".join(rf"\newcommand{{\{k}}}{{{v}}}" + "\n" for k, v in macros.items()),
        "local-examples.tex": example_table(LOCAL, failures),
        "other-examples.tex": example_table(OTHER, failures),
        "lengths.tex": "Combinations & " + counts + r" \\" + "\n",
        "local.tex": table(local, [LOCAL.index("D")]),
        "other.tex": table(other, [OTHER.index("O"), OTHER.index("T")]),
    }
    entries = cited_entries(HERE.name, HERE, ROOT / "monographs" / "preamble.tex", outputs,
                            safe_load_yaml((ROOT / "data/sources/index.yaml").read_text()))
    if entries:
        raise ValueError("Provide BibTeX formatting for the newly cited catalogue sources")
    outputs["references.bib"] = "% Both references are to the project itself, in extra_refs.bib.\n"
    return outputs


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for filename, text in build_all().items():
        path = HERE / "generated" / filename
        if args.check:
            if not path.is_file() or path.read_text() != text:
                sys.exit(f"Stale generated file {path}")
        else:
            path.write_text(text)
