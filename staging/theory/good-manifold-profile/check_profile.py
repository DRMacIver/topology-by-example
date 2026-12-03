"""Check the conditional Good profile with the real content generator.

Run from the repository root with PYTHONPATH=src:tools. All synthetic space
records and generated Lean checks stay in the temporary directory. The formal
surface data are explicit parameters of the checked examples.
"""

from pathlib import Path
import hashlib
import json
import shutil
import sys
import tempfile

import yaml

from topology_by_example.content import (
    Derivation,
    _implication_ground,
    load_content,
    load_references,
    propagate,
    space_row,
)
from topology_by_example.content_lean import _ValueProver, render


root = Path.cwd()
out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/good-manifold-profile")
out.mkdir(parents=True, exist_ok=True)
scratch_directory = tempfile.TemporaryDirectory(prefix="content-", dir=out)
scratch = Path(scratch_directory.name) / "content"
shutil.copytree(root / "content", scratch)
sid = "good-profile-client"
directory = scratch / "spaces" / sid
directory.mkdir(parents=True, exist_ok=True)
facts = {
    "t2": (True, "(H.study_facts).1"),
    "normal": (True, "(H.study_facts).2.1"),
    "completely-normal": (False, "(H.study_facts).2.2.1"),
    "arc-connected": (True, "(H.study_facts).2.2.2.1"),
    "locally-arc-connected": (True, "(H.study_facts).2.2.2.2.1"),
    "countably-metacompact": (False, "(H.study_facts).2.2.2.2.2"),
}


def record(path, metadata):
    path.write_text("---\n" + yaml.safe_dump(metadata, sort_keys=False) + "---\n")


record(directory / "index.md", {
    "name": "Conditional controlled-surface client",
    "construction": "base",
    "lean": {
        "type": "D.Space",
        "module": "TopologyByExample.Spaces.GoodManifoldStudy",
    },
    "forms": {"subject": "the controlled surface"},
})
for prop, (value, proof) in facts.items():
    record(directory / f"{prop}.md", {
        "value": value,
        "status": "lean",
        "lean": "TopologyByExample.GoodManifold.SurfaceControl.study_facts",
        "lean_proof": proof,
    })
c = load_content(scratch)
assert not c.problems, c.problems
props = yaml.safe_load((root / "notes/connectedness-separation-study/study.yaml").read_text())["properties"]
row = space_row(c, sid, induced=False)
assert not row.contradictions, row.contradictions
assert all(p in row.values for p in props)
assert all(row.derivations[p].status == "lean" for p in props)

clauses = _implication_ground([
    t for t in c.theorems.values()
    if t.kind == "implication" and t.status == "lean" and not t.axioms
], sid)
minimality = {}
for omitted in facts:
    reduced, errors = propagate({
        (sid, p): Derivation(value, "lean")
        for p, (value, _) in facts.items() if p != omitted
    }, clauses)
    assert not errors, errors
    missing = [p for p in props if (sid, p) not in reduced]
    assert missing, omitted
    minimality[omitted] = missing

full = render(c, load_references().mathlib_crosswalk)
(out / "FullContentCheck.lean").write_text(full)
full_lines = full.splitlines()
lines = [
    "import TopologyByExample",
    "import TopologyByExample.Spaces.GoodManifoldStudy",
    "import TopologyByExample.Crosswalk.AssertDecl",
    "open Topology TopologicalSpace TopologyByExample",
    "open TopologyByExample.OrdinalCombinatorics TopologyByExample.GoodManifold",
    "variable {G : ClubGuessingStarSequence} {S : StationaryLevels}",
    "variable {D : StageData} {P : OriginProfile G S} (H : SurfaceControl D P)",
    "include H",
]
for prop, (value, _) in facts.items():
    marker = f"-- {sid}: {prop} = {str(value).lower()}"
    start = full_lines.index(marker)
    lines.extend(full_lines[start:start + 3])
prover = _ValueProver(c, sid)
names = [prover.prove(p) for p in props]
statement = " ∧\n    ".join(prover.lit(p, row.values[p]) for p in props)
lines.append(f"example :\n    {statement} := by")
lines.extend("  " + line for line in prover.lines)
lines.append("  exact ⟨" + ", ".join(names) + "⟩")
lines.append(f"example :\n    {statement} := H.study_profile")
for name in ["study_facts", "study_profile"]:
    lines.append(f"assert_standard_axioms GoodManifold.SurfaceControl.{name}")
(out / "ContentCheck.lean").write_text("\n".join(lines) + "\n")

used = set()


def collect(prop):
    derivation = row.derivations[prop]
    if derivation.theorem is not None:
        used.add(derivation.theorem)
    for _, premise, _ in derivation.premises:
        collect(premise)


for prop in props:
    collect(prop)
inputs = [root / "notes/connectedness-separation-study/study.yaml"]
inputs += [c.properties[p].path for p in props]
inputs += [c.theorems[t].path for t in sorted(used)]
report = {
    "scope": "Conditional profile only; no surface existence or study gain is asserted.",
    "direct_facts": {p: v for p, (v, _) in facts.items()},
    "properties": props,
    "profile": {p: row.values[p] for p in props},
    "derivations": {
        p: {
            "theorem": row.derivations[p].theorem,
            "premises": row.derivations[p].premises,
        } for p in props
    },
    "inclusion_minimality_under_canonical_propagation": minimality,
    "contradictions": row.contradictions,
    "generated_check": str(out / "ContentCheck.lean"),
    "generated_check_sha256": hashlib.sha256((out / "ContentCheck.lean").read_bytes()).hexdigest(),
    "generator": "Real full content renderer and its _ValueProver; targeted generated blocks checked separately.",
    "inputs": [
        {"path": str(p.relative_to(scratch) if p.is_relative_to(scratch) else p.relative_to(root)),
         "sha256": hashlib.sha256(p.read_bytes()).hexdigest()}
        for p in inputs
    ],
}
(out / "profile.json").write_text(json.dumps(report, indent=2) + "\n")
scratch_directory.cleanup()
print(json.dumps({"direct_facts": len(facts), "covered_properties": len(props),
                  "contradictions": row.contradictions,
                  "generated_check": report["generated_check"]}, indent=2))
