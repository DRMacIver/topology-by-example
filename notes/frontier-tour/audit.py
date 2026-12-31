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
    r"(?: with \[complementary exclusion\]\(\.\./\.\./content/theorems/([a-z0-9-]+)\.md\))?"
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
            if match[6] and match[3] != "spaces":
                raise ValueError(f"{path.name}:{i}: a complementary exclusion needs a space")
            yield expected, tuple(match[2].split()), match[3], match[4], match[6]
            expected += 1
        if previous == expected:
            raise ValueError(f"no questions in {path.name}")


def check_exclusion(c, key, terms, *, conditional):
    """Check the exact forbidden signs and return the assumptions for the other case."""
    law = c.theorems[key]
    if law.status != "lean" or law.kind != "implication" or law.conditions:
        raise ValueError(f"{key} must be a Lean implication without side conditions")
    if len(law.axioms) != int(conditional):
        raise ValueError(f"{key} needs {int(conditional)} axiom literals, found {law.axioms}")
    forbidden = [literal_str(h) for h in law.hypotheses]
    if law.conclusion:
        forbidden.append(opposite(literal_str(law.conclusion)))
    if sorted(forbidden) != sorted(terms):
        raise ValueError(f"{key} excludes {forbidden}, expected {terms}")
    return tuple(opposite(a) for a in law.axioms)


def audit(snapshot, questions):
    """Verify minimality, Boolean independence and the recorded Lean conclusions."""
    # For each question require a model avoiding every other assignment,
    # even the ones that we ultimately realised by examples.
    gaps = check(snapshot, (q for _, q, *_ in questions), independent_exclusions=True)
    examples = set()
    c = load_content(study_manifests=False)
    if c.problems:
        raise ValueError(c.problems[:10])
    carriers = formal_carriers(c)
    for (number, terms, section, key, exclusion), gap in zip(questions, gaps, strict=True):
        answer = {"number": number, "answer": f"{section}/{key}", **asdict(gap)}
        if section == "theorems":
            check_exclusion(c, key, terms, conditional=False)
        else:
            if key in examples:
                raise ValueError(f"{number}: example {key} already counted")
            examples.add(key)
            if key not in carriers or space_requirements(c, key):
                raise ValueError(f"{key} is not an unconditional space")
            axioms = ()
            if exclusion:
                axioms = check_exclusion(c, exclusion, terms, conditional=True)
                answer["case_split"] = {
                    "witness_if": axioms[0],
                    "exclusion": f"theorems/{exclusion}",
                }
            row = space_row(c, key, axioms=axioms)
            if row.contradictions:
                raise ValueError(f"contradiction on {key}")
            for term in terms:
                if row.known(term.removeprefix("~")) != (not term.startswith("~"), "lean"):
                    raise ValueError(f"{number}: {key} has no checked value for {term}")
        yield answer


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
    exclusions = sum(section == "theorems" for _, _, section, _, _ in questions)
    splits = sum("case_split" in answer for answer in answers)
    examples = len(answers) - exclusions - splits
    for answer in answers:
        print(json.dumps(answer, sort_keys=True))
    summary = f"{len(answers)} questions, {exclusions} exclusions, {examples} examples"
    if splits:
        summary += f", {splits} case split" + ("s" if splits > 1 else "")
    print(summary, file=sys.stderr)


if __name__ == "__main__":
    main()
