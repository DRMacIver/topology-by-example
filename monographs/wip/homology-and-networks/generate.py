"""Check the two factors of the classification and typeset the witness atlas."""

import argparse
from collections import Counter
from datetime import date
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content
from topology_by_example.monograph_atlas import checked_atlas
from topology_by_example.monograph_bib import cited_entries
from topology_by_example.yaml_load import safe_load_yaml

ALGEBRA = "ABCDEFGHI"
NETWORKS = "JKLMNOPQRST"
KEY = dict(zip(ALGEBRA + NETWORKS, """
    abelian-fundamental-group torsion-free-fundamental-group finite-fundamental-group
    finitely-generated-fundamental-group aspherical torsion-free-homology trivial-first-homology
    finitely-generated-homology open-components countable-pi-character countable-network
    countable-k-network countable-tightness countable-spread countable-extent
    countable-chain-condition countable-fan-tightness countable-pi-weight
    hereditarily-lindelof hereditarily-separable
""".split(), strict=True))

ARROWS = {
    "C": "D", "H": "I", "AF": "B", "AG": "BC", "AH": "D", "BC": "AG", "CF": "G",
    "ABE": "F", "AEH": "B", "CEF": "B", "CEH": "B",
    "K": "ST", "L": "K", "N": "OP", "Q": "M", "R": "JP", "S": "N", "T": "MN", "JT": "R",
}
PROOFS = {
    ("BC", "A"): ("finite-torsion-free-pi1-implies-abelian-fundamental-group",),
    ("BC", "G"): ("finite-fundamental-group-torsion-free-fundamental-group-implies-trivial-first-homology",),
    ("ABE", "F"): ("aspherical-torsion-free-abelian-homology",),
    ("AEH", "B"): ("aspherical-abelian-fg-homology-torsion-free",),
    ("CEF", "B"): ("aspherical-finite-pi1-torsion-free-homology-torsion-free",),
    ("CEH", "B"): ("aspherical-finite-pi1-fg-homology-torsion-free",),
    ("R", "P"): ("countable-pi-weight-implies-separable", "separable-implies-countable-chain-condition"),
    ("JT", "R"): ("hereditarily-separable-implies-separable",
                  "countable-pi-character-separable-implies-countable-pi-weight"),
}

EXAMPLES = {
    "A1": ("earring-torus", "Pinched Hawaiian earring over a Higman loop"),
    "A2": ("block-alternating-labels", "Blocks of alternating group labels"),
    "A3": ("five-sheet-presentation", "Acyclic presentation complex with a five-sheeted cover"),
    "B1": ("antipodal-sequences", "Antipodal quotient of the nonzero real sequences"),
    "B2": ("antipodal-sign-triples", "Antipodal quotient of the nonzero sign triples"),
    "B3": ("eventual-induced-labels", "Eventually constant induced labels"),
    "C": ("circle", r"The circle $S^1$"),
    "D1": ("circle-tower", "Two-sided tower of circles"),
    "D2": ("aspherical-higman-chain", "Two-sided chain of Higman complexes"),
    "E": ("complex-projective-plane", r"Complex projective plane $\mathbb C P^2$"),
    "F1": ("four-square-torsion-oscillating-wedge", "Four-square wedge with an oscillating cylinder"),
    "F2": ("perfect-prism-three-degree-arc", r"Arc attached to the prism over $B_3\times D$"),
    "H": ("alexandroff-duplicate-odd-even", "Alexandroff duplicate of the odd--even topology"),
    "I": ("arens-square", "Arens square"),
    "J": ("open-extension(boolean-character-group)", r"Open extension of the character group $\Gamma$"),
    "K": ("closed-extension-sorgenfrey-line", "Closed extension of the Sorgenfrey line"),
    "L": ("branch-tip-private", "Private extension of the binary tree with a generic tip"),
    "M": ("closed-extension(sum(telophase, cocountable-reals))", r"$c(\mathcal T\sqcup\R_{\mathrm{cc}})$"),
    "N": ("omega-one-closed-extension", r"Closed extension of $\omega_1$ with its order topology"),
    "O": ("closed-extension-discrete-supercontinuum", r"$c(\mathcal P(\mathcal P(\R))_{\mathrm{discrete}})$"),
    "P": ("countable-power-long-ray", "Countable power of the long ray"),
    "Q": ("countable-star", "Countable star"),
    "R": ("closed-ray-omega-one", r"$\omega_1$ with upper sets open"),
    "S": ("left-ray-omega-one", r"$\omega_1$ with the left ray topology"),
    "T": ("closed-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))",
          r"$c(\R_{\mathrm{Scott}}\sqcup(\omega_1^{\uparrow}\times V))$"),
}


def label(k):
    return k[0] if len(k) == 1 else k[0] + "_" + k[1]


def example_table(letters, failures):
    lines = []
    for k, (_, name) in EXAMPLES.items():
        if k[0] in letters:
            absent = r"\,".join(x for x in letters if x in failures[k])
            lines.append(rf"\hypertarget{{g:{k}}}{{\({label(k)}\)}} & {name} & \({absent}\) \\")
    return "\n".join(lines) + "\n"


def table(atlas, columns, group):
    """Read down the page then across."""
    def cell(bits):
        digits = r"\,".join(bits[j:j + group] for j in range(0, len(bits), group))
        indices = r"\,".join(rf"\hyperlink{{g:{k}}}{{{label(k)}}}" for k in atlas[bits])
        choice = rf"\({indices}\)" if indices else "---"
        return rf"\texttt{{{digits}}} & {choice}"

    rows, rest = divmod(len(atlas), columns)
    if rest:
        raise ValueError("Rearrange the columns of the atlas")
    profiles = sorted(atlas)
    lines = []
    for i in range(rows):
        patterns = profiles[i::rows]
        if i and i % 5 == 0:
            lines.append(r"\addlinespace[2.5pt]")
        lines.append(" & ".join(map(cell, patterns)) + r" \\")
    return "\n".join(lines) + "\n"


def build_all():
    meta = safe_load_yaml((HERE / "monograph.yaml").read_text())
    content = load_content()
    study = content.slices[meta["slice"]]
    failures, algebra, networks = checked_atlas(
        content, study, KEY, len(ALGEBRA), ARROWS, PROOFS, EXAMPLES
    )
    if len(algebra) != 147 or len(networks) != 64:
        raise ValueError("Update the counts in the text")
    size = len(algebra) * len(networks)

    lengths = Counter(max(1, len(a) + len(b)) for a in algebra.values() for b in networks.values())
    if max(lengths) != 8 or lengths[8] != 24:
        raise ValueError("Check the eight-summand example")
    counts = " & ".join(f"{lengths[n]:,}" for n in range(1, 9))
    stamp = date.fromisoformat(meta["date"])
    macros = {
        "MonographFullTitle": "Topology by Example (WIP): " + meta["title"],
        "MonographTitle": meta["title"],
        "MonographSubtitle": meta["subtitle"],
        "MonographVersion": meta["version"],
        "MonographDate": stamp.strftime("%d %B %Y"),
        "MonographYear": stamp.year,
        "TotalProfiles": f"{size:,}",
        "Impossible": f"{2 ** len(KEY) - size:,}",
    }
    outputs = {
        "meta.tex": "".join(rf"\newcommand{{\{k}}}{{{v}}}" + "\n" for k, v in macros.items()),
        "algebra-examples.tex": example_table(ALGEBRA, failures),
        "networks-examples.tex": example_table(NETWORKS, failures),
        "lengths.tex": "Combinations & " + counts + r" \\" + "\n",
        "algebra.tex": table(algebra, 3, 3),
        "networks.tex": table(networks, 2, 4),
    }
    entries = cited_entries(HERE.name, HERE, ROOT / "monographs" / "preamble.tex", outputs,
                            safe_load_yaml((ROOT / "data/sources/index.yaml").read_text()))
    if entries:
        raise ValueError("Provide BibTeX formatting for the newly cited catalogue sources")
    outputs["references.bib"] = "% The catalogue entry is in extra_refs.bib.\n"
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
