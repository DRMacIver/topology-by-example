"""Verify the mixed implications and tabulate the covering profiles and examples."""

import argparse
from collections import Counter, defaultdict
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

KEY = dict(zip("ABCDEFGHIJKLMNOPQRST", """
    countably-metacompact metacompact paracompact subparacompact
    submetacompact meta-lindelof compact-open-basis core-compact c-space b-space
    sober well-filtered coherent scott extremally-disconnected baire weakly-lindelof
    quasi-sober alexandrov strongly-paracompact
""".split(), strict=True))

ARROWS = {
    "B": "EF", "C": "B", "D": "E", "E": "A", "G": "H", "I": "H", "J": "GI",
    "K": "R", "R": "L", "S": "J", "T": "C", "CH": "T", "CN": "T", "CO": "T",
    "DI": "T", "DN": "T", "EI": "B", "GI": "J", "HL": "RP", "IL": "N",
    "AFI": "B", "NOR": "P", "EIOP": "T", "ENOP": "T", "AFNOP": "T",
}
PROOFS = {
    ("G", "H"): (
        "locally-compact-implies-core-compact",
        "compact-open-basis-implies-locally-compact",
    ),
    ("I", "H"): (
        "locally-compact-implies-core-compact",
        "c-space-implies-locally-compact",
    ),
    ("CH", "T"): (
        "para-lindelof-locally-relatively-compact-implies-strongly-paracompact",
        "core-compact-paracompact-implies-locally-relatively-compact",
        "paracompact-implies-para-lindelof",
    ),
    ("CN", "T"): (
        "paracompact-weakly-locally-compact-implies-strongly-paracompact",
        "scott-paracompact-implies-weakly-locally-compact",
    ),
    ("CO", "T"): (
        "extremally-disconnected-paracompact-implies-strongly-paracompact",
    ),
    ("DI", "T"): (
        "ultraparacompact-implies-strongly-paracompact",
        "c-space-subparacompact-implies-ultraparacompact",
    ),
    ("DN", "T"): (
        "ultraparacompact-implies-strongly-paracompact",
        "scott-subparacompact-implies-ultraparacompact",
    ),
    ("EI", "B"): (
        "c-space-submetacompact-implies-metacompact",
    ),
    ("GI", "J"): (
        "c-space-compact-open-basis-implies-b-space",
    ),
    ("HL", "R"): (
        "locally-compact-well-filtered-implies-quasi-sober",
        "well-filtered-core-compact-implies-locally-compact",
    ),
    ("NOR", "P"): (
        "quasi-sober-extremally-disconnected-open-components-implies-baire",
        "scott-implies-open-components",
    ),
    ("EIOP", "T"): (
        "extremally-disconnected-paracompact-implies-strongly-paracompact",
        "extremally-disconnected-baire-open-components-submetacompact-implies-paracompact",
        "locally-connected-implies-open-components",
        "c-space-implies-locally-connected",
    ),
    ("ENOP", "T"): (
        "extremally-disconnected-paracompact-implies-strongly-paracompact",
        "extremally-disconnected-baire-open-components-submetacompact-implies-paracompact",
        "scott-implies-open-components",
    ),
    ("AFNOP", "T"): (
        "scott-locally-relatively-compact-implies-strongly-paracompact",
        "scott-countably-paracompact-meta-lindelof-implies-locally-relatively-compact",
        "extremally-disconnected-baire-open-components-countably-metacompact-implies-countably-paracompact",
        "scott-implies-open-components",
    ),
    ("HL", "P"): (
        "locally-compact-well-filtered-implies-baire",
        "well-filtered-core-compact-implies-locally-compact",
    ),
    ("AFI", "B"): (
        "c-space-countably-metacompact-meta-lindelof-implies-metacompact",
    ),
}

# The leading letter is an omission for which the positive set is maximal.
COVERS = {
    "A": ("closed-extension-descending-comb", "Closed extension of the descending comb"),
    "B1": ("left-ray-omega-one", r"Left rays on $\omega_1$"),
    "B2": ("clique-incidence", "Clique incidence space"),
    "B3": ("countable-support-row-incidence", "Row space with countable support"),
    "B4": ("crossed-clique-incidence", "Crossed extension of the clique space"),
    "B5": ("ultrafilter-columns-sparse", "Sparse ultrafilter columns"),
    "C1": ("incidence-star", "Star with continuum many leaves"),
    "C2": ("interlocking-interval", "Interlocking interval"),
    "C3": ("stone-cech-pairs", r"Principal pairs over $\beta\mathbb N$"),
    "C4": ("crossed-columns", "Crossed columns"),
    "D": ("four-point-y-poset", "Four-point Y poset"),
    "E1": ("row-colour-matching", "Matching colours"),
    "E2": ("row-colour-bounded", "Bounded colours"),
    "E3": ("crossed-extension(row-colour-matching)", "Crossed extension of matching colours"),
    "E4": ("ultrafilter-test-layers", "Ultrafilter layers over matching tests"),
    "F1": ("scott-incidence", "Chains tested by words"),
    "F2": ("bounded-row-incidence", "Bounded rows"),
    "F3": ("crossed-word-incidence", "Crossed extension of the word space"),
    "F4": ("ultrafilter-columns-full", "Full ultrafilter columns"),
    "T": ("ultrafilter-fence-fan", "Ultrafilter fan of fences"),
}

DOMAINS = {
    "G": ("right-order-unit-interval", r"Right order topology on $[0,1]$"),
    "H": ("open-extension-many-chains-top-scott", "Chains with common bottom and top"),
    "I": ("open-extension(two-chains-top-scott)", "Open extension of two chains with a top"),
    "K": ("alexandroff-duplicate-odd-even", "Alexandroff duplicate of the odd--even space"),
    "L": ("ordered-sum-1-z-times-integers-r", r"Ordered sum $1+\mathbb Z\cdot\mathbb Z+\omega^*$"),
    "M": ("poset-two-zeros", "Poset with two zeros"),
    "N1": ("measure-algebra-stone-space", "Stone space of the measure algebra"),
    "N2": ("closed-ray-bounded-rationals", r"Closed rays on $[0,1]\cap\mathbb Q$"),
    "O": ("discrete-reals-open-extension", "Open extension of the discrete reals"),
    "P1": ("nat-upper-alexandrov", r"Upper sets on the natural numbers"),
    "P2": ("cofinal-flips-rigid-branches", "Coordinate changes with rigid branches"),
    "P3": ("open-extension-branching-chains-scott", "Branching chains with a least element"),
    "P4": ("open-extension(crossed-columns)", "Open extension of crossed columns"),
    "Q": ("discrete-aleph-omega", r"Discrete space of size $\aleph_\omega$"),
    "R": ("countable-scott-lattice", "Countable nonsober Scott lattice"),
    "S": ("nat-top-scott", r"Scott topology on $\omega+1$"),
}
EXAMPLES = COVERS | DOMAINS
COVER_KEY = "ABCDEFT"
DOMAIN_KEY = "GHIJKLNOPRS"


def label(k):
    return k[0] if len(k) == 1 else k[0] + "_" + k[1]


def failures_word(failures):
    return r"\,".join(x for x in KEY if x in failures) or r"\text{---}"


def examples(records, failures):
    rows = []
    for k, (recipe, name) in records.items():
        if "(" in recipe:
            url = "operators/" + recipe.partition("(")[0]
        else:
            url = "spaces/" + recipe
        link = rf"\href{{https://topologybyexample.com/{url}.html}}{{{name}}}"
        word = failures_word(failures[k])
        rows.append(rf"\hypertarget{{g:{k}}}{{\({label(k)}\)}} & {link} & \({word}\) \\")
    return "\n".join(rows) + "\n"


def count_table(atlas):
    """Check the five compatibility tests and the two free choices."""
    compatible = defaultdict(set)
    for pattern in atlas:
        digits = dict(zip(KEY, pattern, strict=True))
        cover = "".join(digits[x] for x in COVER_KEY)
        domain = "".join(digits[x] for x in DOMAIN_KEY)
        compatible[cover].add(domain)
    domains = set.union(*compatible.values())
    if len(domains) != 98 or sum(map(len, compatible.values())) * 4 != len(atlas):
        raise ValueError("Check the domain count or the two free letters")

    def allows(bits, banned):
        yes = {x for x, b in zip(DOMAIN_KEY, bits, strict=True) if b == "1"}
        return all(not set(xs) <= yes for xs in banned)

    conditions = {
        98: (), 8: ("H", "N", "O"), 32: ("I", "N"),
        76: ("IOP", "NOP"), 52: ("I", "NOP"),
    }
    rows = []
    for cover, ds in sorted(compatible.items(), reverse=True):
        banned = conditions[len(ds)]
        if ds != {s for s in domains if allows(s, banned)}:
            raise ValueError(f"Wrong restrictions for {cover}")
        tests = r",\;".join(banned) or r"\text{none}"
        rows.append(rf"\texttt{{{cover[:3]} {cover[3:]}}} & \({tests}\) & {len(ds)} & {4*len(ds)} \\")
    if len(rows) != 14 or set(map(len, compatible.values())) != set(conditions):
        raise ValueError("Update the grouping of the covering conditions")
    return "\n".join(rows) + "\n"


def build_all():
    meta = safe_load_yaml((HERE / "monograph.yaml").read_text())
    content = load_content()
    study = content.slices[meta["slice"]]
    failures, atlas, _ = checked_atlas(
        content, study, KEY, len(KEY), ARROWS, PROOFS, EXAMPLES
    )
    size = len(atlas)
    if size != 3336 or len(EXAMPLES) != 36:
        raise ValueError("Update the size of the classification")
    longest = {k for k, path in atlas.items() if len(path) == 8}
    if longest != {"00000001100000000000", "00000011110000000000"}:
        raise ValueError("Update the longest examples")
    lengths = Counter(max(1, len(path)) for path in atlas.values())
    if max(lengths) != 8:
        raise ValueError("Update the table of lengths")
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
        "lengths.tex": "Combinations & " + counts + r" \\" + "\n",
        "cover-examples.tex": examples(COVERS, failures),
        "domain-examples.tex": examples(DOMAINS, failures),
        "counts.tex": count_table(atlas),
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
