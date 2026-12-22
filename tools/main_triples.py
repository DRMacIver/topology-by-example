"""Replay the 297 signed queries from the restricted main-property experiment."""

import argparse
import csv
import json
from collections import Counter
from contextlib import closing
from pathlib import Path

from topology_by_example import REPO_ROOT
from topology_by_example.content import consistency_covered, load_content
from topology_by_example.pair_coverage import (
    Answer, Theory, canonical_rules, conditional_profiles, constructions, coverage,
    link_open_questions, named_profiles, record,
)

STUDY = REPO_ROOT / "notes/sat-sampling/main-68"


def targets(content):
    main = {p for p, prop in content.properties.items() if prop.main}
    result = {}
    seen = set()
    with (STUDY / "narrow/triples.csv").open(encoding="utf8") as stream:
        for row in csv.DictReader(stream):
            label = row["combination"]
            q = tuple((s.removeprefix("~"), not s.startswith("~")) for s in label.split())
            names = {p for p, _ in q}
            if len(q) != 3 or len(names) != 3 or not names <= main or frozenset(q) in seen:
                raise ValueError(f"Invalid or repeated main triple {label}")
            seen.add(frozenset(q))
            result[q] = label
    if len(result) != 297:
        raise ValueError("Expected all 297 original signed triples")
    return result


def status(answer, exact):
    """A single conditional witness cannot settle the unconditional search."""
    if answer.status in {"witness", "witness by cases", "impossible", "impossible by cases"}:
        return answer.status
    if answer.refutations:
        return "conditional exclusion"
    if exact.open_problems:
        return "open"
    return "missing"


def replay(content, labels, recipes):
    """Only named spaces, the specified recipes, catalogue clauses and CH."""
    answers = {q: Answer() for q in labels}
    profiles = dict(named_profiles(content))
    with closing(Theory(*canonical_rules(content))) as theory:
        profiles.update(constructions(content, theory, profiles, recipes))
        record(answers, theory, profiles)
    # CH is the only extra context needed for these queries. Require an
    # explicit consistency entry even when the only change is an implication.
    if consistency_covered(content, ('ch',)):
        with closing(Theory(*canonical_rules(content, ('ch',)))) as theory:
            record(answers, theory, conditional_profiles(content)[('ch',)], 'ch')
    return answers


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--require-complete", action="store_true")
    parser.add_argument("--full-search", action="store_true",
                        help="Also search the pair audit's recipes, solution records and contexts")
    args = parser.parse_args()
    content = load_content(study_manifests=args.full_search)
    if content.problems:
        raise ValueError(content.problems[:10])
    labels = targets(content)
    recipes = set((STUDY / "coverage/recipes.txt").read_text().splitlines())
    if args.full_search:
        recipes.update((REPO_ROOT / "notes/pair-completion/recipes.txt").read_text().splitlines())
        answers = coverage(content, extra=recipes, queries=labels, progress=print)
    else:
        answers = replay(content, labels, recipes)
    # Also look up questions with a known example under a single extra assumption.
    exact = {q: Answer() for q in labels}
    link_open_questions(exact, content.open_problems.values())
    counts = Counter()
    args.out.parent.mkdir(exist_ok=True, parents=True)
    with args.out.open("w", encoding="utf8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(["combination", "status", "examples_by_assumption",
                         "exclusions_by_assumption", "open_problems"])
        for q, label in labels.items():
            answer = answers[q]
            outcome = status(answer, exact[q])
            counts[outcome] += 1
            writer.writerow([label, outcome, json.dumps(answer.examples, sort_keys=True),
                             json.dumps(answer.refutations, sort_keys=True),
                             " ".join(exact[q].open_problems)])
    print(dict(counts))
    if args.require_complete and counts["missing"]:
        raise SystemExit(f"{counts['missing']} triples lack evidence")


if __name__ == "__main__":
    main()
