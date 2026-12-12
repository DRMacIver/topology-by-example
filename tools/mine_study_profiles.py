"""Screen exact sparse study profiles and search for witnesses.

    uv run tools/mine_study_profiles.py homeomorphism-groups --require t2,compact -o work/h.json

The output is a research queue. Search misses, hits and exclusions all
require individual mathematical review before publication.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path

from study_sum_search import study_sums
from row_transfers import Theory, load_content, row_catalogue
from topology_by_example.expand_open_problems import ExistingOpenProblemsIndex
from topology_by_example.slices import row_str
from topology_by_example.solution_profile_search import profile_search
from topology_by_example.sparse_studies import recipe_pattern


class ProfileIndex:
    """Represent each literal by a bit mask of matching certificate rows."""

    def __init__(self, properties, patterns):
        self.properties = tuple(properties)
        self.patterns = tuple(patterns)
        self.all_rows = (1 << len(self.patterns)) - 1
        self.masks = {(p, sign): 0 for p in self.properties for sign in (True, False)}
        for i, pattern in enumerate(self.patterns):
            if len(pattern) != len(self.properties) or set(pattern) - {"0", "1"}:
                raise ValueError(f"Invalid profile {pattern!r}")
            for literal in self.literals(pattern):
                self.masks[literal] |= 1 << i

    def literals(self, pattern):
        return [(p, v == "1") for p, v in zip(self.properties, pattern, strict=True)]

    def matching(self, literals):
        mask = self.all_rows
        for literal in literals:
            mask &= self.masks[literal]
        return mask

    def distinguish(self, pattern):
        """Delete redundant literals, preferring to retain rarer ones on ties."""
        query = self.literals(pattern)
        if self.matching(query).bit_count() != 1:
            raise ValueError(f"Profile absent or duplicated: {pattern}")
        for literal in sorted(query, key=lambda x: -self.masks[x].bit_count()):
            rest = [x for x in query if x != literal]
            if self.matching(rest).bit_count() == 1:
                query = rest
        return query


def screen(content, study, required=()):
    """Exclude certified recipes, earlier questions and recorded resolutions."""
    manifest = study.sparse.manifest
    index = ProfileIndex(manifest["properties"], manifest["candidate_patterns"])
    selected = index.matching(required)
    ambient = [(p, True) for p in manifest.get("ambient", ())]
    known = {w["pattern"] for w in manifest["witnesses"]}
    for recipe in study.sparse.conditional_recipes:
        word, _ = recipe_pattern(content, index.properties, recipe.recipe, recipe.axioms,
                                 ambient=tuple(p for p, _ in ambient))
        known.add(row_str(word, len(index.properties)))
    rows, records = row_catalogue(content)
    existing = ExistingOpenProblemsIndex(content).existing_queries
    theory = Theory(content)
    goals, excluded = {}, {}
    try:
        # Allow redundant ambient assumptions to be omitted (e.g. T₂ implies T₀).
        for name, query in existing:
            local = [x for x in query if x not in ambient]
            if not all(x in index.masks for x in local):
                continue
            mask = index.matching(local)
            if mask & selected and mask.bit_count() == 1 and theory.entails(query, ambient):
                excluded[index.patterns[mask.bit_length() - 1]] = name
        for pid, resolution in records.items():
            if resolution == "disproved":
                theory.solver.add_clause([-theory._lit(*x) for x in rows[pid]])
        positives = [pid for pid, value in records.items() if value == "proved"]
        for i, pattern in enumerate(index.patterns):
            if not selected & (1 << i) or pattern in known or pattern in excluded:
                continue
            if not theory.consistent(ambient + index.literals(pattern)):
                excluded[pattern] = "inconsistent with theory and recorded exclusions"
                continue
            query = ambient + index.distinguish(pattern)
            witness = next((pid for pid in positives if theory.entails(rows[pid], query)), None)
            if witness:
                excluded[pattern] = witness
            else:
                goals[pattern] = query
    finally:
        theory.close()
    return goals, excluded


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("study")
    parser.add_argument("--require", default="", help="comma-separated study literals, ~ for false")
    parser.add_argument("--sums", action="store_true",
                        help="close the witness inventory under finite sums (requires iff-all transfers)")
    parser.add_argument("--deeper", type=int, default=12)
    parser.add_argument("-o", "--output", type=Path, required=True)
    args = parser.parse_args()
    content = load_content()
    study = content.slices.get(args.study)
    if not study or not study.sparse:
        parser.error("expected an installed sparse study")
    required = [(p.removeprefix("~"), not p.startswith("~"))
                for p in args.require.split(",") if p]
    if any(p not in study.properties for p, _ in required):
        parser.error("requirements must name properties in the study")
    goals, excluded = screen(content, study, required)
    operators = [k for k, op in content.operators.items() if not op.stub and op.arity in (1, 2)]
    result = profile_search(content, goals, operators=operators, deeper=args.deeper) if goals else {}
    if args.sums and goals:
        found = result["candidates"]
        extras = study_sums(content, study, {k: v["recipe"] for k, v in found.items()},
                            sorted(goals.keys() - found.keys()))
        result["finite_sum_hits"] = len(extras)
        found.update({k: {"recipe": v, "value": True} for k, v in extras.items()})
        for gap in result["near_misses"]:
            gap["targets"] = [k for k in gap["targets"] if k not in extras]
        result["near_misses"] = [gap for gap in result["near_misses"] if gap["targets"]]
    report = dict(study=args.study, unverified=True, queries=goals, excluded=excluded, search=result)
    args.output.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
