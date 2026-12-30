"""Check the numbered questions against the starting evidence and the current answers."""

from __future__ import annotations

import argparse
from dataclasses import asdict
import json
from pathlib import Path
import re
import sys

from topology_by_example.content import literal_str, load_content, space_requirements, space_row
from topology_by_example.frontier_tour import Snapshot, check, opposite
from topology_by_example.profile_seeds import formal_carriers


HERE = Path(__file__).resolve().parent
ENTRY = re.compile(
    r"(\d+)\. \[`([a-z0-9~ -]+)`\]\(\.\./\.\./content/(theorems|spaces)/([a-z0-9-]+)(/index)?\.md\)"
)


def entries(directory=HERE, first=1):
    """The clickable assignments in the notes are the only list of questions."""
    expected = first
    for path in sorted(directory.glob("[0-9][0-9]-*.md")):
        previous = expected
        for i, line in enumerate(path.read_text().splitlines(), 1):
            if not re.match(r"^\d+\.", line):
                continue
            match = ENTRY.fullmatch(line)
            if match is None or int(match[1]) != expected or bool(match[5]) != (match[3] == "spaces"):
                raise ValueError(f"{path.name}:{i}: expected question {expected} and its answer link")
            yield expected, tuple(match[2].split()), match[3], match[4]
            expected += 1
        if previous == expected:
            raise ValueError(f"no questions in {path.name}")


def audit(snapshot, questions):
    """Verify minimality, Boolean independence and the recorded Lean conclusions."""
    # For each question require a model avoiding every other assignment,
    # even the ones that we ultimately realised by examples.
    gaps = check(snapshot, (q for _, q, _, _ in questions), independent_exclusions=True)
    examples = set()
    c = load_content(study_manifests=False)
    if c.problems:
        raise ValueError(c.problems[:10])
    carriers = formal_carriers(c)
    for (number, terms, section, key), gap in zip(questions, gaps, strict=True):
        if section == "theorems":
            law = c.theorems[key]
            if law.status != "lean" or law.kind != "implication" or law.conditions or law.axioms:
                raise ValueError(f"{key} is not an unconditional Lean implication")
            forbidden = [literal_str(h) for h in law.hypotheses]
            if law.conclusion:
                forbidden.append(opposite(literal_str(law.conclusion)))
            if sorted(forbidden) != sorted(terms):
                raise ValueError(f"{number}: {key} excludes {forbidden}, expected {terms}")
        else:
            if key in examples:
                raise ValueError(f"{number}: example {key} already counted")
            examples.add(key)
            if key not in carriers or space_requirements(c, key):
                raise ValueError(f"{key} is not an unconditional space")
            row = space_row(c, key)
            if row.contradictions:
                raise ValueError(f"contradiction on {key}")
            for term in terms:
                if row.known(term.removeprefix("~")) != (not term.startswith("~"), "lean"):
                    raise ValueError(f"{number}: {key} has no checked value for {term}")
        yield {"number": number, "answer": f"{section}/{key}", **asdict(gap)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("snapshot", type=Path)
    parser.add_argument("--expect", type=int)
    parser.add_argument("--second", action="store_true", help="read the tour beginning at 101")
    args = parser.parse_args()
    questions = list(entries(HERE.with_name("frontier-tour-2"), 101) if args.second else entries())
    if args.expect is not None and len(questions) != args.expect:
        parser.error(f"found {len(questions)} questions, expected {args.expect}")
    answers = list(audit(Snapshot.read(args.snapshot), questions))
    examples = sum(section == "spaces" for _, _, section, _ in questions)
    for answer in answers:
        print(json.dumps(answer, sort_keys=True))
    print(f"{len(answers)} questions, {len(answers) - examples} exclusions, {examples} examples",
          file=sys.stderr)


if __name__ == "__main__":
    main()
