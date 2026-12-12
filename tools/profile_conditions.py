"""Probe missing nonemptiness and nontriviality instances for named Lean spaces."""
from dataclasses import replace
from pathlib import Path
import subprocess
import tempfile

from topology_by_example.content import SpaceCondition, established_conditions
from topology_by_example.recipe_validation import ConditionalRecipe, validate_unconditional_recipe


def probe_conditions(content, lean_dir):
    """Return a separate research overlay and exactly the successful closed instance probes."""
    queries = []
    for sid, space in sorted(content.spaces.items()):
        try:
            validate_unconditional_recipe(content, sid)
        except ConditionalRecipe:
            continue
        # A family member can have local witness binders. Use only closed named space types.
        if space.family or not (ty := (space.lean or {}).get("type")):
            continue
        known = established_conditions(content, sid)
        for cid, cls in [("nonempty", "Nonempty"), ("nontrivial", "Nontrivial")]:
            if cid in content.conditions and cid not in known:
                queries.append((sid, cid, f"{cls} ({ty})"))
    preamble = "import TopologyByExample\nopen TopologyByExample TopologicalSpace\n"
    blocks = [f'example : True := by\n  first\n  | have : {prop} := inferInstance\n'
              f'    trace "PROFILE_INSTANCE_{i}"\n    trivial\n  | trivial\n'
              for i, (_, _, prop) in enumerate(queries)]
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "Probe.lean"
        path.write_text(preamble + "".join(blocks))
        result = subprocess.run(["lake", "env", "lean", str(path)], cwd=lean_dir,
                                text=True, capture_output=True)
        if result.returncode:
            raise RuntimeError((result.stdout + result.stderr)[-4000:])
    lines = set(result.stdout.splitlines())
    spaces = dict(content.spaces)
    evidence = {}
    for i, (sid, cid, prop) in enumerate(queries):
        if f"PROFILE_INSTANCE_{i}" in lines:
            s = spaces[sid]
            spaces[sid] = replace(s, conditions={**s.conditions,
                                  cid: SpaceCondition(cid, "lean", "instance")})
            evidence.setdefault(sid, {})[cid] = prop
    return replace(content, spaces=spaces), evidence
