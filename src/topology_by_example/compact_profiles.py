"""Compact Hausdorff construction theorems with externally discharged study inputs."""

import re

from pysat.solvers import Solver

from .mathlib_crosswalk import LEAN_DIR

MODULE = "TopologyByExample.StudyCertificates.CompactExtraProfiles"
STUDY = "compact-hausdorff"
RESULTS = {
    "ray_profiles": (16448, 16456, 16488),
    "cone_profiles": (134234176, 134234184, 134234216),
    "tree_profiles": (201539468, 201539340, 201539328),
    "product_profile": (1064940,),
}


def claims(c):
    """Check the coordinate order and the four conclusions under StudyInputs."""
    from .catalogue import chain, claim, spaces

    study = c.slices[STUDY]
    if tuple(study.ambient) != ("compact", "t2") or len(study.properties) != 28:
        raise ValueError("unexpected compact Hausdorff study")
    ns = "TopologyByExample.Slices.CompactHausdorff."
    ws = ns + "Witnesses."
    extra = "TopologyByExample.OpenProblems.Solutions.CompactExtraProfiles."
    for i, p in enumerate(study.properties):
        flag = ["apply", ["apply", ws + "studyProperty", "X"], str(i)]
        yield claim(f"compact-inputs/{p}", spaces(level="Type"),
                    ["iff", flag, c.properties[p].lean], "Iff.rfl")
    for theorem, words in RESULTS.items():
        rows = [["apply", ws + "realisedRows", ["apply", extra + "bits", str(w)]] for w in words]
        yield claim("compact-inputs/" + theorem, [["inst", "h", ns + "StudyInputs"]],
                    chain("and", rows), extra + theorem)


def _literal(term: str) -> int:
    match = re.fullmatch(r"([ar]) (\d+)(?: = (true|false))?", term)
    if not match:
        raise ValueError(f"unexpected compact study literal {term!r}")
    kind, index, sign = match.groups()
    i = int(index)
    if i >= (28 if kind == "r" else 24):
        raise ValueError(f"invalid compact study coordinate {i}")
    return (-1 if sign == "false" else 1) * (i + (1 if kind == "r" else 29))


def construction_words(candidates: dict[int, str], witnesses: set[int]) -> set[int]:
    """Replay both premises of StudyInputs on a complete SAT projection.

    All partners must already have unconditional recipes. Compatible is an
    existential conjunction, so each candidate may use different auxiliary
    flags. Do not pass a truncated list of candidates from a DAG search.
    """
    source = (LEAN_DIR / "TopologyByExample/StudyCertificates/CompactLaws.lean").read_text()
    partners = re.findall(r"^  \| \.\w+ => (\d+)$", source, re.M)
    if len(partners) != 12 or not set(map(int, partners)) <= witnesses:
        raise ValueError("missing compact Hausdorff construction partners")
    body = source.split("∃ a : Fin 24 → Prop,", 1)[1].split("/--", 1)[0]
    body = re.sub(r"--[^\n]*", "", body).strip()
    with Solver() as solver:
        for clause in body.split("∧"):
            parts = clause.strip().removeprefix("(").removesuffix(")").split(" → ")
            lits = list(map(_literal, parts))
            solver.add_clause([-i for i in lits[:-1]] + lits[-1:])
        for pattern in candidates.values():
            fixed = [i if b == "1" else -i for i, b in enumerate(pattern, 1)]
            if not solver.solve(assumptions=fixed):
                raise ValueError(f"compact Hausdorff candidate violates Compatible: {pattern}")
    result = set().union(*RESULTS.values())
    if not result <= candidates.keys():
        raise ValueError("compact Hausdorff constructions violate the candidate projection")
    return result
