"""Compare SAT projections to rule closure on selected constructions, without Lean output."""

from __future__ import annotations

import argparse
from dataclasses import dataclass

from .content import load_content, no_collection  # noqa: F401 (no_collection: used by callers too)
from .sparse_studies import (
    candidate_theory,
    check_witness,
    conditional_witnesses,
    enumerate_candidates,
    load_witnesses_config,
    solution_catalogue,
    word,
)


@dataclass(frozen=True)
class Replay:
    """Rows use the study's property order, least significant bit first."""

    candidates: frozenset[int]
    unconditional: frozenset[int]
    conditional: frozenset[int]

    @property
    def missing(self):
        return self.candidates - self.unconditional - self.conditional


def replay(content, study, *, theory=None):
    """Evaluate every selected recipe, independently of any cached classification.

    ``theory`` is :func:`~.sparse_studies.candidate_theory` of ``content``, which is the same
    for every study: a caller replaying several studies makes it once and passes it."""
    config = load_witnesses_config(study.sparse.witnesses_path, study.properties)
    candidates = frozenset(
        map(
            word,
            enumerate_candidates(
                content, study.properties, ambient=study.ambient, theory=theory
            ),
        )
    )
    rows = set()
    catalogue = solution_catalogue(content, config["witnesses"])
    with no_collection():
        for witness in config["witnesses"]:
            try:
                check_witness(content, study, witness, catalogue=catalogue)
            except (ValueError, KeyError) as exc:
                raise ValueError(f"{study.id}/{witness['recipe']}: {exc}") from exc
            rows.add(word(witness["pattern"]))
        conditional = frozenset(conditional_witnesses(content, study))
    outside = (rows | conditional) - candidates
    if outside:
        raise ValueError(
            f"{study.id}: witnesses outside the SAT projection: {sorted(outside)}"
        )
    return Replay(candidates, frozenset(rows), conditional - rows)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("studies", nargs="*", help="defaults to all sparse studies")
    args = parser.parse_args()
    content = load_content(study_manifests=False)
    if content.problems:
        parser.error("\n".join(content.problems))
    studies = {
        s.id: s for s in content.slices.values() if s.sparse and s.sparse.witnesses_path
    }
    theory = candidate_theory(content)
    for key in args.studies or studies:
        if key not in studies:
            parser.error(f"unknown sparse inventory: {key}")
    with no_collection():
        for key in args.studies or studies:
            result = replay(content, studies[key], theory=theory)
            print(
                f"{key}  {len(result.candidates)} candidates  {len(result.unconditional)} unconditional  "
                f"{len(result.conditional)} conditional only  {len(result.missing)} without a recipe",
                flush=True,
            )


if __name__ == "__main__":
    main()
