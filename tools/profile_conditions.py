"""Probe missing nonemptiness and nontriviality instances for named Lean spaces."""
from dataclasses import replace
from topology_by_example import catalogue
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
    claims = [
        catalogue.claim(str(i), [], catalogue.prop(content.conditions[cid].lean,
                        content.spaces[sid].lean["type"]), "inferInstance")
        for i, (sid, cid, _) in enumerate(queries)
    ]
    hits = catalogue.run_checks(claims, catalogue.modules(catalogue.load_mathlib_crosswalk()),
                                "probe", lean_dir)
    spaces = dict(content.spaces)
    evidence = {}
    for i, (sid, cid, prop) in enumerate(queries):
        if str(i) in hits:
            s = spaces[sid]
            spaces[sid] = replace(s, conditions={**s.conditions,
                                  cid: SpaceCondition(cid, "lean", "instance")})
            evidence.setdefault(sid, {})[cid] = prop
    return replace(content, spaces=spaces), evidence
