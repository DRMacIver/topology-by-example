"""Compare the two compiled Good surface theorems with catalogue deduction.

Run with uv run from the repository root after building the library.
No existence of surface control or unconditional witness is claimed.
"""

import hashlib
import json
from pathlib import Path
import sys

from topology_by_example.catalogue import chain, claim, prop, run_checks
from topology_by_example.content import Derivation, _implication_ground, load_content, propagate

out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("work/good-manifold-profile")
sid = "good-profile-client"
facts = {
    "t2": True,
    "normal": True,
    "completely-normal": False,
    "injectively-path-connected": True,
    "locally-injectively-path-connected": True,
    "countably-metacompact": False,
}
c = load_content(study_manifests=False)
assert not c.problems, c.problems
study = c.slices["connectedness-separation-covering"]
# The original theorem covers the coordinates through countable metacompactness.
props = study.properties[:study.properties.index("countably-metacompact") + 1]
assert len(props) == 28
clauses = _implication_ground([
    t for t in c.theorems.values()
    if t.kind == "implication" and t.status == "lean" and not t.axioms
], sid)


def closure(omit=None):
    derived, errors = propagate({
        (sid, p): Derivation(value, "lean") for p, value in facts.items() if p != omit
    }, clauses)
    assert not errors, errors
    return {p: d for (_, p), d in derived.items()}


row = closure()
assert all(row[p].status == "lean" for p in props)
minimality = {}
for omitted in facts:
    reduced = closure(omitted)
    missing = [p for p in props if p not in reduced]
    assert missing, omitted
    minimality[omitted] = missing

params = [
    ["hyp", "G", "TopologyByExample.OrdinalCombinatorics.ClubGuessingStarSequence"],
    ["hyp", "S", "TopologyByExample.OrdinalCombinatorics.StationaryLevels"],
    ["hyp", "D", "TopologyByExample.GoodManifold.StageData"],
    ["hyp", "P", "TopologyByExample.GoodManifold.OriginProfile G S"],
    ["hyp", "H", "TopologyByExample.GoodManifold.SurfaceControl D P"],
]


def check(name, keys):
    target = chain("and", (prop(c.properties[p].lean, "D.Space", row[p].value) for p in keys))
    return claim(name, params, target, "TopologyByExample.GoodManifold.SurfaceControl." + name, ["H"])


run_checks([check("study_facts", facts), check("study_profile", props)],
           ["TopologyByExample.Spaces.GoodManifoldPart04"])

used = set()


def collect(p):
    d = row[p]
    if d.theorem is not None:
        used.add(d.theorem)
    for _, premise, _ in d.premises:
        collect(premise)


for p in props:
    collect(p)
inputs = [study.path, *(c.properties[p].path for p in props), *(c.theorems[t].path for t in sorted(used))]
report = {
    "scope": "Conditional profile only. No surface existence or study gain is asserted.",
    "direct_facts": facts,
    "properties": props,
    "profile": {p: row[p].value for p in props},
    "derivations": {p: {"theorem": row[p].theorem, "premises": row[p].premises} for p in props},
    "inclusion_minimality_under_canonical_propagation": minimality,
    "contradictions": [],
    "inputs": [
        {"path": str(p.resolve().relative_to(Path.cwd())), "sha256": hashlib.sha256(p.read_bytes()).hexdigest()}
        for p in inputs
    ],
}
out.mkdir(parents=True, exist_ok=True)
(out / "profile.json").write_text(json.dumps(report, indent=2) + "\n")
print(f"Checked {len(facts)} direct facts and {len(props)} profile entries")
