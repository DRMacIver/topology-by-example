"""Compare SAT projections to rule closure on selected constructions, without Lean output."""

from __future__ import annotations

import argparse
from dataclasses import dataclass

from .catalogue_recipes import solution_ids, substitute
from .content import load_content, no_collection, prefetch_space_rows  # noqa: F401 (no_collection: used by callers too)
from .sparse_studies import (
    candidate_theory,
    check_witness,
    conditional_witnesses,
    enumerate_candidates,
    load_witnesses_config,
    prefetch_recipes,
    solution_catalogue,
    solution_id,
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


def replay(
    content,
    study,
    *,
    theory=None,
    candidates: frozenset[int] | None = None,
    prefetched: dict | None = None,
    base_catalogue=None,
):
    """Evaluate every selected recipe, independently of any cached classification.

    ``theory`` is :func:`~.sparse_studies.candidate_theory` of ``content``, which is the same
    for every study: a caller replaying several studies makes it once and passes it.
    ``candidates`` may supply the already-enumerated candidate words from the same theory.
    ``prefetched`` and ``base_catalogue`` may supply shared recipe and solution-catalogue caches
    when replaying several studies against the same content."""
    config = load_witnesses_config(study.sparse.witnesses_path, study.properties)
    if candidates is None:
        candidates = frozenset(
            map(
                word,
                enumerate_candidates(
                    content, study.properties, ambient=study.ambient, theory=theory
                ),
            )
        )
    rows = set()
    prefetch_space_rows(content, content.spaces)
    catalogue = solution_catalogue(content, config["witnesses"], base_catalogue=base_catalogue)
    with no_collection():
        if prefetched is not None:
            checked = prefetched
        else:
            checked = prefetch_recipes(
                content,
                [(w["recipe"], ()) for w in config["witnesses"] if not solution_ids(w["recipe"])]
                + [(e.recipe, e.axioms) for e in study.sparse.conditional_recipes],
            )
        carrier_checked = None
        if catalogue is not None and catalogue.carriers is not None:
            carrier_checked = prefetch_recipes(
                catalogue.carriers,
                [
                    (substitute(content, w["recipe"]), ())
                    for w in config["witnesses"]
                    if solution_ids(w["recipe"]) and not solution_id(w["recipe"])
                ],
            )
        for witness in config["witnesses"]:
            try:
                if carrier_checked is not None and solution_ids(witness["recipe"]) and not solution_id(witness["recipe"]):
                    sub_recipe = substitute(content, witness["recipe"])
                    from .sparse_studies import recipe_pattern
                    if recipe_pattern(
                        catalogue.carriers, study.properties, sub_recipe,
                        ambient=study.ambient, checked=carrier_checked,
                    )[0] != word(witness["pattern"]):
                        raise ValueError("sparse witness pattern does not match its recipe")
                else:
                    check_witness(content, study, witness, checked=checked, catalogue=catalogue)
            except (ValueError, KeyError) as exc:
                raise ValueError(f"{study.id}/{witness['recipe']}: {exc}") from exc
            rows.add(word(witness["pattern"]))
        conditional = frozenset(conditional_witnesses(content, study, checked=checked))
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
