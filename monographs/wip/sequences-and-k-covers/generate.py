"""Verify the three classifications by exact implication checks and shortest sums."""

import argparse
from collections import Counter
from datetime import date
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content
from topology_by_example.monograph_atlas import _allowed, check_laws, checked_atlas, shortest_sums
from topology_by_example.sparse_studies import enumerate_candidates, recipe_pattern
from topology_by_example.monograph_bib import cited_entries
from topology_by_example.yaml_load import safe_load_yaml

KEY = dict(zip("ABCDEFGHIJKLMNOPQRST", """
    alpha-2 alpha-3 alpha-4 markov-k-rothberger
    strategically-k-menger strategically-k-rothberger hemicompact cardinality-at-most-2-to-c
    density-at-most-c baire dim-at-most-one finite-dimensional
    countable-dimensional weakly-infinite-dimensional f-space zero-set-f-space
    cozero-complemented locally-connected open-components strongly-zero-dimensional
""".split(), strict=True))

BASIC = {
    "A": "B", "B": "C", "D": "G", "F": "E", "G": "DF",
    "K": "L", "P": "O", "R": "S", "NO": "P", "OQ": "P",
}
ARROWS = BASIC | {"NT": "K", "OR": "T", "PQ": "T", "ST": "PQ"}
PROOFS = {
    ("ENO", "T"): (
        "strategically-menger-small-f-space-strongly-zero-dimensional",
        "at-most-c-implies-less-than-2-to-c",
        "strategically-k-menger-implies-strategically-menger",
    ),
    ("NP", "T"): (
        "continuum-power-zero-set-f-space-cardinality-at-most-c-implies-strongly-zero-dimensional",
    ),
    ("G", "F"): (
        "markov-k-rothberger-implies-strategically-k-rothberger",
        "hemicompact-implies-markov-k-rothberger",
    ),
    ("NO", "P"): (
        "normal-f-space-implies-zero-set-f-space",
        "weakly-infinite-dimensional-implies-normal",
    ),
    ("NT", "K"): (
        "ultranormal-implies-dim-at-most-one",
        "normal-strongly-zero-dimensional-implies-ultranormal",
        "weakly-infinite-dimensional-implies-normal",
    ),
    ("OQ", "P"): (
        "basically-disconnected-implies-zero-set-f-space",
        "f-space-cozero-complemented-implies-basically-disconnected",
    ),
    ("OR", "T"): (
        "basically-disconnected-implies-strongly-zero-dimensional",
        "f-space-locally-connected-implies-basically-disconnected",
    ),
    ("PQ", "T"): (
        "basically-disconnected-implies-strongly-zero-dimensional",
        "f-space-cozero-complemented-implies-basically-disconnected",
        "zero-set-f-space-implies-f-space",
    ),
    ("ST", "P"): (
        "basically-disconnected-implies-zero-set-f-space",
        "strongly-zero-dimensional-open-components-implies-basically-disconnected",
    ),
    ("ST", "Q"): (
        "basically-disconnected-implies-cozero-complemented",
        "strongly-zero-dimensional-open-components-implies-basically-disconnected",
    ),
    ("OR", "Q"): (
        "basically-disconnected-implies-cozero-complemented",
        "f-space-locally-connected-implies-basically-disconnected",
    ),
    ("NPQ", "K"): (
        "ultranormal-implies-dim-at-most-one",
        "normal-strongly-zero-dimensional-implies-ultranormal",
        "weakly-infinite-dimensional-implies-normal",
        "basically-disconnected-implies-strongly-zero-dimensional",
        "f-space-cozero-complemented-implies-basically-disconnected",
        "zero-set-f-space-implies-f-space",
    ),
    ("ENPT", "K"): (
        "ultranormal-implies-dim-at-most-one",
        "normal-strongly-zero-dimensional-implies-ultranormal",
        "weakly-infinite-dimensional-implies-normal",
        "strategically-menger-small-f-space-strongly-zero-dimensional",
        "at-most-c-implies-less-than-2-to-c",
        "zero-set-f-space-implies-f-space",
        "strategically-k-menger-implies-strategically-menger",
    ),
    ("EOST", "Q"): (
        "basically-disconnected-implies-cozero-complemented",
        "strongly-zero-dimensional-open-components-implies-basically-disconnected",
        "strategically-menger-small-f-space-strongly-zero-dimensional",
        "at-most-c-implies-less-than-2-to-c",
        "strategically-k-menger-implies-strategically-menger",
    ),
    ("NPT", "K"): (
        "ultranormal-implies-dim-at-most-one",
        "normal-strongly-zero-dimensional-implies-ultranormal",
        "weakly-infinite-dimensional-implies-normal",
        "continuum-power-zero-set-f-space-cardinality-at-most-c-implies-strongly-zero-dimensional",
    ),
    ("PST", "Q"): (
        "basically-disconnected-implies-cozero-complemented",
        "strongly-zero-dimensional-open-components-implies-basically-disconnected",
        "continuum-power-zero-set-f-space-cardinality-at-most-c-implies-strongly-zero-dimensional",
    ),
}

EXAMPLES = {
    "A": (
        "open-extension(closed-extension(increasing-word-tree))",
        r"Twice extended tree of increasing words",
    ),
    "B": (
        "open-extension(closed-extension(labelled-almost-disjoint-space))",
        r"Twice extended labelled almost-disjoint space",
    ),
    "C": (
        "countable-scott-lattice",
        r"Countable nonsober Scott lattice",
    ),
    "D": (
        "fortissimo-words",
        r"Words over the Fortissimo space",
    ),
    "E": (
        "discrete-ordinal-limit-successors",
        r"Successors of countable limit ordinals",
    ),
    "F": (
        "integer-level-words",
        r"Words over integer levels",
    ),
    "H": (
        "indiscrete-blocks-countably-many-supercontinuum",
        r"Countably many indiscrete blocks of size $2^{2^{\mathfrak c}}$",
    ),
    "I": (
        "open-extension(discrete-power-set-reals)",
        r"Open extension of a discrete set of size $2^{\mathfrak c}$",
    ),
    "J": (
        "binary-prefix",
        r"Binary prefix tree",
    ),
    "K1": (
        "acyclic-higman-order",
        r"The 84-point Higman space",
    ),
    "K2": (
        "circle-cross-octonion-automorphism-group",
        r"Circle times the octonion automorphism group",
    ),
    "K3": (
        "interval-cylinder-remainder",
        r"Half-strip remainder",
    ),
    "L1": (
        "closed-extension-rigid-tree-layer",
        r"Closed extension of the rigid tree layer",
    ),
    "L2": (
        "cube-bouquet",
        r"Convergent bouquet of cubes",
    ),
    "L3": (
        "half-cylinder-sum",
        r"Sum of half-cylinder remainders",
    ),
    "M": (
        "closed-ray-omega-one",
        r"Closed-ray space on the first uncountable ordinal",
    ),
    "N": (
        "khalimsky-line",
        r"Khalimsky line",
    ),
    "O1": (
        "circle",
        r"Circle",
    ),
    "O2": (
        "appert-space",
        r"Appert space",
    ),
    "P1": (
        "two-ultrafilters-with-open-point",
        r"Two ultrafilter spaces with an open point",
    ),
    "P2": (
        "two-half-line-remainders",
        r"Two half-line remainders with an open point",
    ),
    "Q1": (
        "lexicographic-hilbert-cube",
        r"Lexicographically ordered Hilbert cube",
    ),
    "Q2": (
        "single-ultrafilter-with-open-point",
        r"Single ultrafilter space with an open point",
    ),
    "Q3": (
        "beta-half-line-remainder",
        r"Half-line remainder",
    ),
    "R": (
        "finite-support-extension-single-ultrafilter",
        r"Finite support extension of an ultrafilter space",
    ),
    "S": (
        "measure-algebra-stone-space",
        r"Stone space of the Lebesgue measure algebra",
    ),
}


def label(k):
    return k[0] if len(k) == 1 else k[0] + "_" + k[1]


def failures_word(failures):
    return r"\,".join(x for x in KEY if x in failures) or r"\text{---}"


def examples(records, failures, prefix="g"):
    rows = []
    for k, (recipe, name) in records.items():
        # The extensions in the first list are unary. Link to the starting space.
        base = recipe.rsplit("(", 1)[-1].rstrip(")")
        url = "spaces/" + base
        link = rf"\href{{https://topologybyexample.com/{url}.html}}{{{name}}}"
        word = failures_word(failures[k])
        rows.append(rf"\hypertarget{{{prefix}:{k}}}{{\({label(k)}\)}} & {link} & \({word}\) \\")
    return "\n".join(rows) + "\n"


def failures_of(content, key, recipe, axioms=()):
    bits, _ = recipe_pattern(content, tuple(key.values()), recipe, axioms)
    return frozenset(x for i, x in enumerate(key) if not bits & (1 << i))


def extend_by_tracks(patterns, key, expected, content):
    """Add the sign-separated tracks to each previously realised sum."""
    missing = failures_of(content, key, "sign-limit-tracks", ("continuum-power-aleph-one",))
    if missing != set(expected):
        raise ValueError(f"Recheck the properties of the tracks: {missing}")
    return {
        "".join("0" if x in missing else b for x, b in zip(key, pattern, strict=True))
        for pattern in patterns
    } - patterns.keys()


def sign_variant(content, original):
    """Replace weak infinite dimensionality by the bound at the continuum."""
    key = KEY | {"N": "cardinality-at-most-c"}
    upper = {a: b for a, b in ARROWS.items() if "N" not in a}
    upper.update({"N": "HI", "ENO": "T"})
    extra = {"NP": "T"}
    check_laws(content, key, upper, PROOFS)
    check_laws(content, key, extra, PROOFS, axioms=("~continuum-power-aleph-one",))

    pool = {k: v for k, v in EXAMPLES.items() if k not in {"K2", "K3", "L2", "L3"}}
    pool.update({
        "N": ("indiscrete-blocks-countably-many-power-set-reals",
              r"Countably many indiscrete blocks of size $2^{\mathfrak c}$"),
        "P3": ("interval-tracks", "Ultrafilter tracks over the interval"),
        "S": ("single-ultrafilter", "Single ultrafilter space"),
    })
    failures = {k: failures_of(content, key, r) for k, (r, _) in pool.items()}

    if tuple(content.slices["sign-separation-and-cardinality"].properties) != tuple(key.values()):
        raise ValueError("Recheck the sign-separation key")
    if failures_of(content, key, "one-point-space"):
        raise ValueError("Check the neutral element")
    realised = shortest_sums("".join(key), upper | extra, failures)
    possible = set(enumerate_candidates(content, tuple(key.values())))
    added = extend_by_tracks(realised, key, "DEFGQRT", content)
    if added != possible - realised.keys() or len(added) != 96 or len(realised) != 15648:
        raise ValueError("Recheck the independent combinations")
    all_sums = shortest_sums("".join(key), upper, failures | {"T": frozenset("DEFGQRT")})
    if all_sums.keys() != possible:
        raise ValueError("Recheck the sign-separation implications")
    changed = {k: v for k, v in pool.items() if original.get(k) != failures[k] or k in {"N", "S"}}
    return examples(changed, failures, prefix="s")


def cardinal_variant(content, original):
    """Change T to the continuum bound and verify both sides of the count."""
    key = KEY | {"T": "cardinality-at-most-c"}
    props = tuple(key.values())
    upper = BASIC | {"T": "HI", "OR": "Q", "NPQ": "K", "ENPT": "K", "EOST": "Q"}
    extra = {"NPT": "K", "PST": "Q"}
    check_laws(content, key, upper, PROOFS)
    check_laws(content, key, extra, PROOFS, axioms=("~continuum-power-aleph-one",))

    pool = {k: v for k, v in EXAMPLES.items() if k not in {"O2", "S"}}
    pool.update({
        "P3": ("interval-tracks", "Ultrafilter tracks over the interval"),
        "S1": ("single-ultrafilter", "Single ultrafilter space"),
        "T": ("indiscrete-blocks-countably-many-power-set-reals",
              r"Countably many indiscrete blocks of size $2^{\mathfrak c}$"),
    })
    failures = {}
    for k, (recipe, _) in pool.items():
        bits, _ = recipe_pattern(content, props, recipe)
        failures[k] = frozenset(x for i, x in enumerate(key) if not bits & (1 << i))
    identity, _ = recipe_pattern(content, props, "one-point-space")
    if identity != (1 << len(key)) - 1:
        raise ValueError("Check the cardinal bound on the point")
    realised = shortest_sums("".join(key), upper | extra, failures)
    possible = set(enumerate_candidates(content, props))
    allowed = _allowed("".join(key), [(set(a), b) for a, bs in upper.items() for b in bs])
    if possible != {"".join("0" if x in f else "1" for x in key) for f in allowed}:
        raise ValueError("Recheck the cardinal implications")
    if not realised.keys() <= possible or (len(realised), len(possible)) != (20464, 20592):
        raise ValueError("Recheck the bounds for the cardinal variant")
    changed = {k: v for k, v in pool.items() if original.get(k) != failures[k]}
    if changed.keys() != {"H", "I", "K2", "L2", "O1", "Q1", "P3", "S1", "T"}:
        raise ValueError("Check the replacements in the cardinal table")
    added = extend_by_tracks(realised, key, "DEFGNQR", content)
    remaining = possible - realised.keys() - added
    if not added <= possible or len(remaining) != 80 or any(p[13] == "0" for p in remaining):
        raise ValueError("Check the remaining normal combinations")
    return examples(changed, failures, prefix="c")


def build_all():
    meta = safe_load_yaml((HERE / "monograph.yaml").read_text())
    content = load_content()
    study = content.slices[meta["slice"]]
    failures, left, right = checked_atlas(content, study, KEY, 10, ARROWS, PROOFS, EXAMPLES)
    if (len(left), len(right), len(EXAMPLES)) != (128, 162, 26):
        raise ValueError("Update the factorisation")
    size = len(left) * len(right)
    lengths = Counter(max(1, len(x) + len(y)) for x in left.values() for y in right.values())
    if max(lengths) != 9 or lengths[9] != 99:
        raise ValueError("Update the nine-term examples")
    counts = " & ".join(f"{lengths[n]:,}" for n in range(1, 10))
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
        "lengths.tex": "Combinations & " + counts + r" \\" + "\n",
        "first.tex": examples({k: v for k, v in EXAMPLES.items() if k[0] <= "J"}, failures),
        "second.tex": examples({k: v for k, v in EXAMPLES.items() if k[0] > "J"}, failures),
        "cardinal.tex": cardinal_variant(content, failures),
        "sign.tex": sign_variant(content, failures),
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
