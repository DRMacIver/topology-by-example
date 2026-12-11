"""Build the summary and complete profile atlas from the installed Lean certificate."""

import argparse
from collections import Counter
import datetime
from itertools import combinations
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.monograph_bib import cited_entries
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
    cert = ROOT / "content" / "certificates" / meta["slice"] / "manifest.json"
    data = json.loads(cert.read_text())
    if data["properties"] != [
        "t1", "unique-sequential-limits", "kc-space", "kc-square", "t2",
        "compact", "countably-compact", "anticompact", "locally-compact", "coherent",
        "sequential", "frechet-urysohn", "first-countable", "sequentially-discrete", "countable-tightness",
    ]:
        raise ValueError("Update the profile key and projection labels for the changed property order")
    rows = sorted(data["candidate_patterns"])
    recipes = {w["pattern"]: w["recipe"] for w in data["witnesses"]}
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
        "Remaining": len(rows) - len(recipes),
        "Excluded": f"{2 ** len(data['properties']) - len(rows):,}",
    }
    labels = [
        r"$T_1$", "US", "KC", "KC square", "Hausdorff", "Compact", "Countably compact",
        "Anticompact", "Locally compact", "Coherent", "Sequential", r"Fr\'echet--Urysohn",
        "First countable", "Sequentially discrete", "Countable tightness",
    ]

    def projections(patterns, size):
        return {tuple((i, row[i]) for i in indices)
                for indices in combinations(range(len(labels)), size) for row in patterns}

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
        summary.append(rf"\texttt{{{level}}} & {label} & {n} & {k} & {n-k} \\")
        heading = label.replace("$T_1$", r"\texorpdfstring{$T_1$}{T1}")
        atlas.extend([rf"\section{{{heading}}}", r"\begin{longtable}{@{}llp{.67\linewidth}@{}}",
                      r"\toprule Separation & Other ten & Construction \\ \midrule\endhead",
                      r"\bottomrule\endfoot"])
        for p in rows:
            if p[:5] != level:
                continue
            recipe = recipes.get(p)
            entry = (r"\texttt{" + recipe.replace("-", r"-\allowbreak{}") + "}"
                     if recipe else r"\textit{Unresolved}")
            atlas.append(rf"\texttt{{{level}}} & \texttt{{{p[5:10]}\,{p[10:]}}} & {entry} \\")
        atlas.append(r"\end{longtable}")
    outputs = {
        "meta.tex": "".join(rf"\newcommand{{\{k}}}{{{v}}}" + "\n" for k, v in macros.items()),
        "summary.tex": "\n".join(summary) + "\n",
        "implications.tex": "".join(
            source + " & " + ", ".join(targets) + r" \\" + "\n" for source, targets in implications
        ),
        "triples.tex": "\n".join(triples) + "\n",
        "atlas.tex": "\n".join(atlas) + "\n",
    }
    entries = cited_entries(HERE.name, HERE, ROOT / "monographs" / "preamble.tex", outputs,
                            safe_load_yaml((ROOT / "data/sources/index.yaml").read_text()))
    bib = []
    for e in entries:
        bib.append("@article{" + e["id"] + ",")
        bib.append("  author = {" + " and ".join(e["authors"]) + "},")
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
