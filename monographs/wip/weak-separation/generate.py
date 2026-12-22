"""Build the summary and complete profile atlas from the installed Lean certificate."""

import argparse
from collections import Counter
import datetime
from itertools import combinations
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content
from topology_by_example.monograph_bib import cited_entries
from topology_by_example.sparse_studies import conditional_refutations, recipe_pattern
from topology_by_example.yaml_load import safe_load_yaml

LEVELS = {
    "00000": r"Fails $T_1$",
    "10000": r"$T_1$ only",
    "11000": "US but fails KC",
    "11100": "KC but square fails KC",
    "11110": "KC square but non-Hausdorff",
    "11111": "Hausdorff",
}


def build_all():
    meta = safe_load_yaml((HERE / "monograph.yaml").read_text())
    content = load_content()
    data = content.slices[meta["slice"]].sparse.manifest
    if data["properties"] != [
        "t1", "unique-sequential-limits", "kc-space", "kc-square", "t2",
        "compact", "countably-compact", "anticompact", "locally-compact", "coherent",
        "sequential", "frechet-urysohn", "first-countable", "sequentially-discrete", "countable-tightness",
    ]:
        raise ValueError("Update the profile key and projection labels for the changed property order")
    rows = sorted(data["candidate_patterns"])
    recipes = {w["pattern"]: w["recipe"] for w in data["witnesses"]}
    study = content.slices[meta["slice"]]
    diamond = {}
    for record in study.sparse.conditional_recipes:
        if tuple(record.axioms) != ("diamond",):
            raise ValueError("Update the atlas key for an additional axiom")
        word, _ = recipe_pattern(content, study.properties, record.recipe, record.axioms)
        diamond[format(word, "015b")[::-1]] = record.recipe
    if set(diamond) != set(rows) - recipes.keys():
        raise ValueError("The diamond recipes should give exactly the remaining candidates")
    split = set()
    for word, proofs in conditional_refutations(content, study).items():
        if not any(set(t.axioms) == {"pfa", "tower-number-continuum"} for t in proofs):
            raise ValueError("Unexpected exclusion context")
        split.add(format(word, "015b")[::-1])
    if not split <= diamond.keys():
        raise ValueError("A conditional exclusion contradicts an unconditional witness")
    frontier = diamond.keys() - split

    # Each highlighted profile is necessary if the only operation is taking sums.
    pool = recipes.keys() | frontier
    pool_ints = [int(x, 2) for x in pool]
    reducible_ints: set[int] = set()
    for i, x in enumerate(pool_ints):
        for y in pool_ints[i + 1:]:
            m = x & y
            if m != x and m != y:
                reducible_ints.add(m)
    irreducible = {p for p in frontier if int(p, 2) not in reducible_ints}
    seeds = ["110000101100011", "110001101000011", "110001101100011", "111001100100011"]
    if irreducible != set(seeds):
        raise ValueError("Revisit the four generating profiles")
    covered_ints = {int(x, 2) for x in recipes}
    gains = []
    for seed in seeds:
        s_int = int(seed, 2)
        previous = len(covered_ints)
        covered_ints.update([s_int & x for x in covered_ints])
        gains.append(len(covered_ints) - previous)
    if covered_ints != set(pool_ints):
        raise ValueError("The four profiles no longer generate the whole frontier")
    candidates = Counter(p[:5] for p in rows)
    realised = Counter(p[:5] for p in recipes)
    if not candidates.keys() <= LEVELS.keys() or not recipes.keys() <= set(rows):
        raise ValueError("Unexpected separation level or witness outside cover")
    date = datetime.date.fromisoformat(meta["date"])
    macros = {
        "MonographFullTitle": "Topology by Example (WIP): " + meta["title"],
        "MonographTitle": meta["title"],
        "MonographSubtitle": meta["subtitle"],
        "MonographVersion": meta["version"],
        "MonographDate": date.strftime("%d %B %Y"),
        "MonographYear": date.year,
        "Candidates": len(rows),
        "Realised": len(recipes),
        "DiamondCount": len(diamond),
        "SplitCount": len(split),
        "Remaining": len(frontier),
        "Excluded": f"{2 ** len(data['properties']) - len(rows):,}",
    }
    labels = [
        r"$T_1$", "US", "KC", "KC square", "Hausdorff", "Compact", "Countably compact",
        "Anticompact", "Locally compact", "Coherent", "Sequential", r"Fr\'echet--Urysohn",
        "First countable", "Sequentially discrete", "Countable tightness",
    ]

    def projections(patterns, size):
        n = len(labels)
        ints = [int(row, 2) for row in patterns]
        out = set()
        if size == 2:
            for i in range(n):
                si = n - 1 - i
                for j in range(i + 1, n):
                    sj = n - 1 - j
                    seen = 0
                    for x in ints:
                        seen |= 1 << ((((x >> si) & 1) << 1) | ((x >> sj) & 1))
                        if seen == 0xF:
                            break
                    for code in range(4):
                        if seen & (1 << code):
                            out.add(((i, "1" if code & 2 else "0"), (j, "1" if code & 1 else "0")))
            return out
        if size == 3:
            for i in range(n):
                si = n - 1 - i
                for j in range(i + 1, n):
                    sj = n - 1 - j
                    for k in range(j + 1, n):
                        sk = n - 1 - k
                        seen = 0
                        for x in ints:
                            seen |= 1 << ((((x >> si) & 1) << 2) | (((x >> sj) & 1) << 1) | ((x >> sk) & 1))
                            if seen == 0xFF:
                                break
                        for code in range(8):
                            if seen & (1 << code):
                                out.add((
                                    (i, "1" if code & 4 else "0"),
                                    (j, "1" if code & 2 else "0"),
                                    (k, "1" if code & 1 else "0"),
                                ))
            return out
        return {tuple((i, row[i]) for i in indices)
                for indices in combinations(range(n), size) for row in patterns}

    pairs = projections(recipes, 2)
    if pairs != projections(rows, 2):
        raise ValueError("The chapter on pairs requires a complete two-property classification")
    implications = []
    for i, source in enumerate(labels):
        targets = [label for j, label in enumerate(labels) if j != i
                   and all(row[i] == "0" or row[j] == "1" for row in rows)]
        if targets:
            implications.append((source, targets))
    missing = 4 * len(list(combinations(labels, 2))) - len(pairs)
    if sum(len(targets) for _, targets in implications) != missing:
        raise ValueError("Not all missing pairs can be stated as positive implications")
    gaps = sorted(projections(rows, 3) - projections(recipes, 3))
    macros.update(PairYes=len(pairs), PairNo=missing, TripleGaps=len(gaps))
    triples = [r"\begingroup\small\begin{longtable}{@{}lll@{}}",
               r"\toprule First & Second & Third \\ \midrule\endhead", r"\bottomrule\endfoot"]
    for gap in gaps:
        triples.append(" & ".join(("$+$ " if b == "1" else "$-$ ") + labels[i]
                                  for i, b in gap) + r" \\")
    triples.append(r"\end{longtable}\endgroup")
    summary = []
    atlas = []
    for level, label in LEVELS.items():
        n, k = candidates[level], realised[level]
        both = sum(x.startswith(level) for x in split)
        summary.append(rf"\texttt{{{level}}} & {label} & {n} & {k} & {both} & {n-k-both} \\")
        heading = label.replace("$T_1$", r"\texorpdfstring{$T_1$}{T1}")
        atlas.extend([rf"\section{{{heading}}}", r"\begin{longtable}{@{}llp{.67\linewidth}@{}}",
                      r"\toprule Separation & Other ten & Construction \\ \midrule\endhead",
                      r"\bottomrule\endfoot"])
        for p in rows:
            if p[:5] != level:
                continue
            recipe = recipes[p] if p in recipes else diamond[p]
            tag = "" if p in recipes else (r"$\diamondsuit^{*}$ " if p in split else r"$\diamondsuit$ ")
            entry = tag + r"\texttt{" + recipe.replace("-", r"-\allowbreak{}") + "}"
            atlas.append(rf"\texttt{{{level}}} & \texttt{{{p[5:10]}\,{p[10:]}}} & {entry} \\")
        atlas.append(r"\end{longtable}")
    outputs = {
        "meta.tex": "".join(rf"\newcommand{{\{k}}}{{{v}}}" + "\n" for k, v in macros.items()),
        "summary.tex": "\n".join(summary) + "\n",
        "implications.tex": "".join(
            source + " & " + ", ".join(targets) + r" \\" + "\n" for source, targets in implications
        ),
        "triples.tex": "\n".join(triples) + "\n",
        "frontier.tex": "".join(
            rf"\texttt{{{p[:5]}\,{p[5:10]}\,{p[10:]}}} & {gain} \\" + "\n"
            for p, gain in zip(seeds, gains)
        ),
        "atlas.tex": "\n".join(atlas) + "\n",
    }
    entries = cited_entries(HERE.name, HERE, ROOT / "monographs" / "preamble.tex", outputs,
                            safe_load_yaml((ROOT / "data/sources/index.yaml").read_text()))
    bib = []
    for e in entries:
        bib.append("@article{" + e["id"] + ",")
        authors = " and ".join(e["authors"]).replace("ö", r'{\"o}')
        bib.append("  author = {" + authors + "},")
        if e["id"] == "vaughan-1979":
            e = dict(e, journal="Proceedings of the American Mathematical Society",
                     volume=75, pages="339--342", title=e["title"].replace("T2", "$T_2$"))
        for field in ("title", "journal", "year", "volume", "pages"):
            value = str(e[field]).replace("é", r"{\'e}").replace("–", "--")
            bib.append(f"  {field} = {{{{{value}}}}},")
        bib.append("}")
    outputs["references.bib"] = "\n".join(bib) + "\n"
    return outputs


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for filename, text in build_all().items():
        path = HERE / "generated" / filename
        if args.check:
            if path.read_text() != text:
                sys.exit(f"Stale generated file {path}")
        else:
            path.write_text(text)
