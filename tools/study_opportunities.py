"""Rank explicit hypothetical study obligations from one current saved update.

No construction expansion, candidate enumeration or Lean compilation runs here.
The report separates known inventory outcomes from missing facts and possible
obstructions. A fact bundle would establish its target only if every fact in it
were proved. Different completions of the same recipe are mutually exclusive.
"""
from __future__ import annotations

import argparse
from contextlib import contextmanager
import fcntl
import json
from pathlib import Path
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "tools"))

import study_update
from study_inventory import minimal_frontier
from topology_by_example.construction_knowledge import lean_only_content
from topology_by_example.construction_queries import parse_recipe
from topology_by_example.content import evaluate, established_conditions, expr_str, load_content
from topology_by_example.frontier import Theory
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.recipe_validation import validate_recipe
from topology_by_example.sparse_studies import SOURCE_NAMES, bundle_source_names, input_digest, json_digest

FORMAT = "topology-by-example.study-opportunities.v1"
CONSISTENCY_SCOPE = (
    "Canonical implication clauses with all known result properties and established "
    "result conditions; not every joint operator-transfer constraint or realizability."
)


def _id(kind, statement):
    return kind + "-" + json_digest(statement)


def _literal(prop, value):
    return prop if value else "~" + prop


def parse_property_list(text):
    """Parse a comma-separated list of canonical property identifiers."""
    if not text:
        return ()
    return tuple(token.strip() for token in text.split(",") if token.strip())


def forced_auxiliary_properties(consistent, properties, patterns, auxiliary_properties, *, study):
    """Compute background property literals forced by each selected unresolved row.

    ``consistent`` tests a tuple of signed property facts against the recorded
    canonical implication theory. For each selected row and each auxiliary
    property outside ``properties``, records whether the property is forced
    true, forced false, or left free by the recorded implications.
    """
    properties = list(properties)
    patterns = list(patterns)
    auxiliary_properties = list(auxiliary_properties)
    if (len(set(auxiliary_properties)) != len(auxiliary_properties)
            or any(not isinstance(p, str) or not p for p in auxiliary_properties)):
        raise ValueError("auxiliary_properties must be distinct nonempty identifiers")
    overlap = set(auxiliary_properties) & set(properties)
    if overlap:
        raise ValueError(f"auxiliary_properties must be outside study properties: {sorted(overlap)}")
    forced_true = {aux: [] for aux in auxiliary_properties}
    forced_false = {aux: [] for aux in auxiliary_properties}
    by_row = {}
    for pattern in patterns:
        row_id = study + ":" + pattern
        row_lits = tuple((p, bit == "1") for p, bit in zip(properties, pattern))
        row_forced = []
        for aux in auxiliary_properties:
            can_true = bool(consistent(row_lits + ((aux, True),)))
            can_false = bool(consistent(row_lits + ((aux, False),)))
            if not can_true and not can_false:
                raise ValueError(f"selected candidate row {row_id} is inconsistent with {aux}")
            if can_true and not can_false:
                forced_true[aux].append(row_id)
                row_forced.append(aux)
            elif can_false and not can_true:
                forced_false[aux].append(row_id)
                row_forced.append("~" + aux)
        by_row[row_id] = row_forced
    by_property = []
    for aux in auxiliary_properties:
        true_ids = forced_true[aux]
        false_ids = forced_false[aux]
        forced_count = len(true_ids) + len(false_ids)
        by_property.append({
            "property": aux,
            "forced_true_count": len(true_ids),
            "forced_false_count": len(false_ids),
            "free_count": len(patterns) - forced_count,
            "forced_count": forced_count,
            "forced_true_row_ids": true_ids,
            "forced_false_row_ids": false_ids,
        })
    by_property.sort(key=lambda item: (-item["forced_count"], item["property"]))
    return {
        "auxiliary_properties": auxiliary_properties,
        "row_count": len(patterns),
        "scope": (
            "Forced signed literals under the recorded Lean-verified implication theory "
            "over all selected unresolved rows; free means neither sign is ruled out by "
            "recorded implications alone."
        ),
        "by_property": by_property,
        "by_row": by_row,
    }


def parse_query(properties, text):
    """A conjunction over study coordinates, in their canonical order."""
    values = {}
    for token in text.split(",") if text else ():
        token = token.strip()
        prop = token.removeprefix("~")
        if prop not in properties:
            raise ValueError(f"unknown study query literal: {token!r}")
        value = not token.startswith("~")
        if prop in values and values[prop] != value:
            raise ValueError("contradictory study query")
        values[prop] = value
    return tuple((p, values[p]) for p in properties if p in values)


def _indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def _validate_bounds(frontier_size, max_missing_facts, top):
    if type(frontier_size) is not int or not 0 <= frontier_size <= 4:
        raise ValueError("frontier_size must be between 0 and 4")
    if type(max_missing_facts) is not int or not 0 <= max_missing_facts <= 8:
        raise ValueError("max_missing_facts must be between 0 and 8")
    if type(top) is not int or top < 0:
        raise ValueError("top must be nonnegative")


def rank_opportunities(properties, patterns, witnessed_patterns, partials, *, study,
                       assumptions=(), consistent=None, frontier_size=3,
                       max_missing_facts=3, top=50, query=(), task=None,
                       conditional_patterns=()):
    """Pure reporting core; ``consistent`` tests a tuple of signed full-state facts.

    Each partial is {recipe, values: {property: bool}, conditions: [condition id]}.
    Values may include properties outside the study. No partial state is dropped
    merely because its projected signature agrees with another recipe's state.
    ``consistent=None`` keeps explicitly unchecked suggestions separate from
    those accepted by a caller's consistency filter. It never means satisfiable.
    """
    properties, patterns = list(properties), list(patterns)
    if (not properties or len(set(properties)) != len(properties)
            or any(not isinstance(p, str) for p in properties)):
        raise ValueError("properties must be distinct nonempty identifiers")
    if (patterns != sorted(set(patterns)) or any(not isinstance(p, str)
            or len(p) != len(properties) or set(p) - {"0", "1"} for p in patterns)):
        raise ValueError("candidate patterns must be distinct sorted bit strings")
    _validate_bounds(frontier_size, max_missing_facts, top)
    query = parse_query(properties, ",".join(_literal(p, v) for p, v in query))
    assumptions = tuple(sorted(set(assumptions)))
    witnessed = set(witnessed_patterns)
    conditional = set(conditional_patterns) - witnessed
    if not (witnessed | conditional) <= set(patterns):
        raise ValueError("witnessed pattern outside canonical candidates")
    row_ids = [study + ":" + pattern for pattern in patterns]
    coordinates = {p: i for i, p in enumerate(properties)}
    supports = {(p, v): 0 for p in properties for v in (False, True)}
    for index, pattern in enumerate(patterns):
        for p, bit in zip(properties, pattern):
            supports[p, bit == "1"] |= 1 << index
    all_mask = (1 << len(patterns)) - 1
    witness_mask = sum(1 << i for i, p in enumerate(patterns) if p in witnessed)
    conditional_mask = sum(1 << i for i, p in enumerate(patterns) if p in conditional)
    remaining = all_mask ^ (witness_mask | conditional_mask)

    def support(literals):
        mask = all_mask
        for lit in literals:
            mask &= supports[lit]
        return mask

    def ids(mask):
        return [row_ids[i] for i in _indices(mask)]

    selected = remaining & support(query)
    normalized = {}
    for item in partials:
        name = expr_str(parse_recipe(item["recipe"]))
        values = dict(item["values"])
        conditions = tuple(sorted(set(item.get("conditions", ()))))
        if any(not isinstance(p, str) or type(v) is not bool for p, v in values.items()):
            raise ValueError("partial values must map property identifiers to booleans")
        if any(not isinstance(cid, str) for cid in conditions):
            raise ValueError("partial conditions must be identifiers")
        record = dict(recipe=name, values=values, conditions=conditions)
        if name in normalized and normalized[name] != record:
            raise ValueError("one recipe has inconsistent partial states")
        normalized[name] = record
    partials = [normalized[name] for name in sorted(normalized)]
    strata = []
    for p in properties:
        for v in (False, True):
            mask = supports[p, v]
            strata.append({"literal": _literal(p, v), "candidate_count": mask.bit_count(),
                           "witnessed_count": (mask & witness_mask).bit_count(),
                           "conditionally_resolved_count": (mask & conditional_mask).bit_count(),
                           "unresolved_count": (mask & remaining).bit_count(),
                           "selected_unresolved_count": (mask & selected).bit_count(),
                           "row_ids": ids(mask & remaining)})

    # Frontier witnesses include partial rows of every size, even when a large
    # missing-fact bundle is outside the requested opportunity budget.
    witness_rows = {tuple((p, bit == "1") for p, bit in zip(properties, pattern))
                    for pattern in witnessed | conditional}
    for partial in partials:
        witness_rows.add(tuple((p, partial["values"][p]) for p in properties if p in partial["values"]))
    combinations = minimal_frontier(
        properties, [tuple(bit == "1" for bit in p) for p in patterns],
        [dict(row) for row in sorted(witness_rows)], frontier_size,
    ) if frontier_size else []
    obstruction_tasks = []
    for combo in combinations:
        literals = tuple((text.removeprefix("~"), not text.startswith("~")) for text in combo)
        mask = support(literals) & selected
        if not mask:
            continue
        statement = {"assumptions": list(assumptions), "forbidden_combination": combo}
        obstruction_tasks.append({"id": _id("obstruction", statement), "kind": "obstruction",
                                  "status": "hypothetical", "statement": statement,
                                  "obstruction_clause": [_literal(p, not v) for p, v in literals],
                                  "row_ids": ids(mask), "row_count": mask.bit_count(),
                                  "scope": "Minimal unwitnessed combination relative to all supplied full and partial witnesses; not an established theorem or literature-open question."})

    fact_tasks, bundle_tasks, alternatives = {}, [], {}
    cache = {}
    projected_union = retained_union = singleton_union = 0
    compatible_recipes = admitted_recipes = capped_recipes = rejected = sat_calls = 0
    by_size = {}
    for partial in partials:
        values, name = partial["values"], partial["recipe"]
        known = tuple((p, values[p]) for p in properties if p in values)
        missing = [p for p in properties if p not in values]
        if not missing:
            raise ValueError("partial recipe unexpectedly has a complete study row")
        compatible = selected & support(known)
        if not compatible:
            continue
        compatible_recipes += 1
        projected_union |= compatible
        if len(missing) > max_missing_facts:
            capped_recipes += 1
            continue
        base = tuple(sorted(values.items())) + tuple(("?" + cid, True) for cid in partial["conditions"])
        admitted = 0
        for index in _indices(compatible):
            pattern = patterns[index]
            target = tuple((p, pattern[i] == "1") for p, i in coordinates.items())
            key = (base, target)
            if key not in cache:
                cache[key] = consistent(base + target) if consistent is not None else None
                sat_calls += consistent is not None
            if cache[key] is False:
                rejected += 1
                continue
            missing_literals = [(p, pattern[coordinates[p]] == "1") for p in missing]
            statement = {"recipe": name, "assumptions": list(assumptions),
                         "all_required_facts": [_literal(p, v) for p, v in missing_literals]}
            bundle_id = _id("bundle", statement)
            fact_ids = []
            for p, v in missing_literals:
                fact_statement = {"recipe": name, "property": p, "value": v,
                                  "assumptions": list(assumptions)}
                fact_id = _id("fact", fact_statement)
                entry = fact_tasks.setdefault(fact_id, {"id": fact_id, "kind": "fact", "status": "hypothetical",
                    "statement": fact_statement, "bundle_ids": [], "_rows": 0, "_alone": 0})
                entry["bundle_ids"].append(bundle_id)
                entry["_rows"] |= 1 << index
                if len(missing) == 1:
                    entry["_alone"] |= 1 << index
                fact_ids.append(fact_id)
            bundle_tasks.append({"id": bundle_id, "kind": "bundle", "status": "hypothetical",
                "statement": statement, "fact_ids": fact_ids, "row_ids": [row_ids[index]], "row_count": 1,
                "missing_fact_count": len(missing),
                "consistency": "canonical-implication-consistent" if cache[key] is True else "not-checked",
                "requires_every_fact": True, "mutually_exclusive_group": _id("recipe", {"recipe": name, "assumptions": list(assumptions)})})
            admitted |= 1 << index
        if admitted:
            admitted_recipes += 1
            retained_union |= admitted
            by_size.setdefault(len(missing), {"recipe_count": 0, "bundle_count": 0, "_rows": 0})
            by_size[len(missing)]["recipe_count"] += 1
            by_size[len(missing)]["bundle_count"] += admitted.bit_count()
            by_size[len(missing)]["_rows"] |= admitted
            if len(missing) == 1:
                singleton_union |= admitted
            if admitted.bit_count() > 1:
                alternatives[name] = {"recipe": name, "row_ids": ids(admitted), "row_count": admitted.bit_count(),
                                      "maximum_realized_rows_for_this_recipe": 1}
    facts = []
    for item in fact_tasks.values():
        mask, alone = item.pop("_rows"), item.pop("_alone")
        item.update(row_ids=ids(mask), row_count=mask.bit_count(), sufficient_alone_row_ids=ids(alone),
                    sufficient_alone_row_count=alone.bit_count(), bundle_ids=sorted(set(item["bundle_ids"])),
                    scope="Every linked bundle must be considered in full; participating rows are alternative potential targets, not gains from this fact alone.")
        facts.append(item)
    facts.sort(key=lambda x: (-x["sufficient_alone_row_count"], -x["row_count"], len(x["statement"]["recipe"]), x["id"]))
    bundle_tasks.sort(key=lambda x: (x["missing_fact_count"], len(x["statement"]["recipe"]), x["id"]))
    obstruction_tasks.sort(key=lambda x: (-x["row_count"], len(x["statement"]["forbidden_combination"]), x["id"]))
    all_tasks = {item["id"]: item for item in [*facts, *bundle_tasks, *obstruction_tasks]}
    if task is not None and task not in all_tasks:
        raise ValueError("task not found under the current query and bounds")
    groups = {}
    for fact in facts:
        statement = fact["statement"]
        expression = parse_recipe(statement["recipe"])
        operator = expression[0] if isinstance(expression, tuple) else "named-space"
        literal = _literal(statement["property"], statement["value"])
        item = groups.setdefault((operator, literal), {"operator": operator, "literal": literal,
            "fact_ids": [], "_rows": set(), "_alone": set()})
        item["fact_ids"].append(fact["id"])
        item["_rows"].update(fact["row_ids"])
        item["_alone"].update(fact["sufficient_alone_row_ids"])
    navigation = []
    for item in groups.values():
        item.update(row_ids=sorted(item.pop("_rows")), sufficient_alone_row_ids=sorted(item.pop("_alone")),
                    scope="Navigation group of exact ground facts; no universal transfer theorem is asserted or proposed without hypotheses.")
        item["row_count"] = len(item["row_ids"])
        item["sufficient_alone_row_count"] = len(item["sufficient_alone_row_ids"])
        navigation.append(item)
    navigation.sort(key=lambda x: (-x["sufficient_alone_row_count"], -x["row_count"], x["operator"], x["literal"]))
    for size, item in by_size.items():
        mask = item.pop("_rows")
        item.update(missing_fact_count=size, row_ids=ids(mask), distinct_row_count=mask.bit_count())
    return {
        "study": study, "properties": properties, "assumptions": list(assumptions),
        "query": [_literal(p, v) for p, v in query],
        "bounds": {"frontier_size": frontier_size, "max_missing_facts": max_missing_facts, "top": top},
        "counts": {"candidate_patterns": len(patterns), "witnessed_patterns": len(witnessed),
            "conditionally_resolved_patterns": len(conditional), "priority_resolved_patterns": len(witnessed | conditional),
            "unresolved_patterns": remaining.bit_count(), "selected_unresolved_patterns": selected.bit_count(),
            "partial_recipes": len(partials), "projected_compatible_recipes": compatible_recipes,
            "projected_compatible_row_union": projected_union.bit_count(), "recipes_over_missing_fact_bound": capped_recipes,
            "retained_recipes": admitted_recipes, "rejected_recipe_target_pairs": rejected,
            "consistency_calls": sat_calls, "consistency_cache_entries": len(cache),
            "fact_tasks": len(facts), "bundle_tasks": len(bundle_tasks), "obstruction_tasks": len(obstruction_tasks),
            "potential_row_union": retained_union.bit_count(), "one_fact_row_union": singleton_union.bit_count(),
            "new_checked_patterns": 0},
        "evidence": {"opportunities": "hypothetical", "consistency_scope": CONSISTENCY_SCOPE,
                     "consistency_filter": "applied" if consistent is not None else "not-checked",
                     "frontier_scope": "global canonical candidates and all supplied witnesses, including separately checked consistent contexts when supplied; query only filters displayed target coverage",
                     "strata_scope": "global study strata; query changes selected_unresolved_count only",
                     "union_scope": "distinct alternative candidate rows; not a simultaneously attainable gain",
                     "source_assisted_claims": "not used"},
        "selected_row_ids": ids(selected), "potential_row_ids": ids(retained_union),
        "one_fact_row_ids": ids(singleton_union), "by_missing_fact_count": [by_size[k] for k in sorted(by_size)],
        "strata": strata,
        "facts": facts[:top] if task is None else [],
        "bundles": bundle_tasks[:top] if task is None else [],
        "obstructions": obstruction_tasks[:top] if task is None else [],
        "navigation_groups": navigation[:top] if task is None else [],
        "recipe_alternatives": [alternatives[k] for k in sorted(alternatives)][:top] if task is None else [],
        "omitted": {"facts": max(0, len(facts) - top), "bundles": max(0, len(bundle_tasks) - top),
                    "obstructions": max(0, len(obstruction_tasks) - top),
                    "navigation_groups": max(0, len(navigation) - top),
                    "recipe_alternatives": max(0, len(alternatives) - top)},
        "selected_task": all_tasks.get(task),
    }


def _conditional_coverage(directory, run_dir, run, inventory, content, lean_dir):
    """Validate separate conditional proofs read-only; never pool their theories."""
    import study_conditional
    directory = Path(directory).resolve()
    with _read_lock(directory):
        study_conditional._managed(directory)
        saved = study_conditional._load(directory / 'run.json', study_conditional.FORMAT)
        props = inventory['properties']
        patterns = [r['pattern'] for r in inventory['rows']]
        zfc = {r['pattern'] for r in inventory['rows'] if r['verified_witnesses']}
        if run['status'] != 'lean-verified':
            raise ValueError('conditional priority requires a checked ZFC study baseline')
        if (saved is None or saved.get('status') != 'complete'
                or saved.get('context') != {'study': inventory['study'], 'properties': props}
                or saved.get('candidate_patterns') != patterns):
            raise ValueError('conditional run must be complete with the same study and candidates')
        evidence = saved.get('zfc_evidence') or {}
        if (evidence.get('path') != str(run_dir) or evidence.get('sha256') != study_update._sha(run_dir / 'run.json')):
            raise ValueError('conditional run has a different or stale ZFC baseline')
        old_inputs = saved['inputs']
        current = study_update._inputs([Path(p) for p in old_inputs['files']],
            Path(old_inputs['content_root']), content if 'provided_content_sha256' in old_inputs else None,
            Path(lean_dir).resolve())
        current['conditional_runner_sha256'] = study_update._sha(Path(study_conditional.__file__))
        current['canonical_input_sha256'] = input_digest(content)
        if current != old_inputs:
            raise ValueError('conditional run inputs are stale; refresh before priority reporting')
        baseline = saved['zfc_replayed_patterns']
        if (not isinstance(baseline, list) or baseline != sorted(set(baseline))
                or not zfc <= set(baseline) <= set(patterns)):
            raise ValueError('conditional replay baseline differs from the current study')
        view = lean_only_content(content)
        contexts = {cid: study_conditional._retained_context(directory, cid, entry,
            view, props, patterns, set(baseline), current, Path(lean_dir).resolve())
            for cid, entry in saved.get('contexts', {}).items()}
        for cid, entry in contexts.items():
            if entry['checked_patterns']:
                entry['consistency'] = study_update._read(directory / cid / 'run.json')['context']['consistency']
        checked = {p for entry in contexts.values() for p in entry['checked_patterns']}
        return {'run_dir': str(directory), 'run_sha256': study_update._sha(directory / 'run.json'),
            'input_files': sorted(current['files']),
            'checked_patterns': sorted(checked - zfc), 'contexts': contexts,
            'scope': 'Only current exact compiled witness evidence with cited relative consistency; no refutations or independence inferred.'}


@contextmanager
def _read_lock(run_dir):
    path = run_dir / ".lock"
    if not path.is_file() or path.is_symlink():
        raise ValueError("study run has no regular lock file")
    with path.open("r") as handle:
        try:
            fcntl.flock(handle, fcntl.LOCK_SH | fcntl.LOCK_NB)
        except BlockingIOError:
            raise ValueError("study update is in progress; report a completed checkpoint") from None
        yield


def _validated_run(run_dir, *, content=None, lean_dir=LEAN_DIR):
    """Validate exact current saved inputs and all recorded artifacts, without compiling."""
    run = study_update._load_run(run_dir)
    if (run is None or run.get("phase") != "complete"
            or run.get("status") not in {"generated-unchecked", "lean-verified", "discovered-unexported"}):
        raise ValueError("study run must be a completed update")
    context, inputs = run["context"], run["inputs"]
    properties = context["properties"]
    if context.get("assumptions"):
        raise ValueError("only unconditional saved study runs are supported")
    content_dir = Path(inputs["content_root"])
    if content is not None and content.root.resolve() != content_dir.resolve():
        raise ValueError("provided content has a different root")
    if "provided_content_sha256" in inputs and content is None:
        raise ValueError("this run requires the same supplied content object")
    current = study_update._inputs([Path(p) for p in inputs["files"]], content_dir,
        content if "provided_content_sha256" in inputs else None, Path(lean_dir).resolve())
    if inputs != current or run.get("input_sha256") != json_digest(current):
        raise ValueError("study run inputs are stale; run study_update before reporting")
    required = {"candidates": "candidates.json", "inventory": "inventory.json", "recipes": "recipes.json", "search": "search.json"}
    if run["status"] != "discovered-unexported":
        required.update({"bundle_manifest": "bundle/manifest.json", **{n: "bundle/" + n for n in SOURCE_NAMES}})
    artifacts = run.get("artifacts", {})
    if any(artifacts.get(k, {}).get("path") != name for k, name in required.items()):
        raise ValueError("study run lacks required artifacts")
    if any(not study_update._matches(run_dir, artifact) for artifact in artifacts.values()):
        raise ValueError("study run artifact is missing or tampered")
    candidates = study_update._read(run_dir / "candidates.json")
    inventory = study_update._read(run_dir / "inventory.json")
    recipes = study_update._read(run_dir / "recipes.json")
    patterns = candidates.get("patterns")
    if (candidates.get("properties") != properties or inventory.get("properties") != properties
            or inventory.get("study") != context["study"] or inventory.get("assumptions") != []
            or inventory.get("input_sha256") != run["input_sha256"] or recipes.get("context") != context
            or not isinstance(patterns, list) or patterns != sorted(set(patterns))
            or any(not isinstance(p, str) or len(p) != len(properties) or set(p) - {"0", "1"} for p in patterns)):
        raise ValueError("saved study artifact context is invalid")
    rows = inventory.get("rows", [])
    if ([row.get("pattern") for row in rows] != patterns
            or any(row.get("id") != context["study"] + ":" + row["pattern"] for row in rows)
            or any(not isinstance(row.get("verified_witnesses"), list)
                   or any(not isinstance(name, str) for name in row["verified_witnesses"]) for row in rows)):
        raise ValueError("inventory does not match the current canonical candidate table")
    witnessed = {row["pattern"] for row in rows if row["verified_witnesses"]}
    counts = run["counts"]
    if (counts.get("candidate_patterns") != len(patterns)
            or counts.get("discovered_patterns") != len(witnessed)
            or inventory.get("verified_patterns") != len(witnessed)):
        raise ValueError("saved run counts disagree with its inventory")
    if "bundle_manifest" in required:
        manifest = study_update._read(run_dir / "bundle/manifest.json")
        bundle_names = bundle_source_names(manifest)
        if (manifest.get("input_sha256") != run.get("canonical_input_sha256")
                or manifest.get("properties") != properties or manifest.get("module_prefix") != context["module_prefix"]
                or manifest.get("candidate_patterns") != patterns
                or {w["pattern"] for w in manifest.get("witnesses", [])} != witnessed
                or run.get("generation", {}).get("manifest_sha256") != json_digest(manifest)
                or any(manifest.get("source_sha256", {}).get(n) != artifacts.get(n, {}).get("sha256") for n in bundle_names)):
            raise ValueError("certificate bundle disagrees with the current inventory")
        if run["status"] == "lean-verified":
            if (artifacts.get("verification", {}).get("path") != "bundle/verification.json"
                    or counts.get("checked_patterns") != len(witnessed)):
                raise ValueError("checked run lacks matching verification evidence")
            evidence = study_update._read(run_dir / "bundle/verification.json")
            from study_certificate_bundle import validate_evidence
            from study_interface_check import render as render_interface
            current_content = content if content is not None else load_content(content_dir)
            interface = render_interface(current_content, manifest)
            sources = {name: (run_dir / "bundle" / name).read_text(encoding="utf-8") for name in bundle_names}
            checked = validate_evidence(sources, manifest, run_dir / "bundle", interface, lean_dir=lean_dir)
            if checked != evidence or run.get("verification") != evidence:
                raise ValueError("checked bundle artifacts or verification identity are stale or tampered")
    return run, inventory, recipes


def report(run_dir, *, content=None, lean_dir=LEAN_DIR, frontier_size=3,
           max_missing_facts=3, top=50, query=None, task=None, conditional_run=None,
           include_auxiliary=False, auxiliary_properties=None):
    """Read one locked current run, replay its partial recipes, and rank missing facts."""
    started = time.monotonic()
    _validate_bounds(frontier_size, max_missing_facts, top)
    run_dir = Path(run_dir).resolve()
    with _read_lock(run_dir):
        run, inventory, recipe_data = _validated_run(run_dir, content=content, lean_dir=lean_dir)
        timings = {"validation": time.monotonic() - started}
        moment = time.monotonic()
        original = content if content is not None else load_content(Path(run["inputs"]["content_root"]))
        if original.problems or input_digest(original) != run["canonical_input_sha256"]:
            raise ValueError("canonical content differs from the saved mathematical input")
        view = lean_only_content(original)
        props = inventory["properties"]
        conditional = (_conditional_coverage(conditional_run, run_dir, run, inventory, original, lean_dir)
                       if conditional_run else None)
        query_literals = parse_query(props, query)
        accepted = {entry["recipe"] for entry in recipe_data["recipes"]}
        incomplete = inventory["incomplete_witnesses"]
        if not isinstance(incomplete, dict) or not set(incomplete) <= accepted:
            raise ValueError("partial inventory recipes lack accepted provenance")
        partials = []
        for name in sorted(incomplete):
            expression = parse_recipe(name)
            if expr_str(expression) != name:
                raise ValueError("saved recipe is not normalized")
            validate_recipe(view, expression, ())
            row = evaluate(view, expression, ())
            if row.contradictions:
                raise ValueError(f"contradictory partial recipe: {name}")
            values = {p: d.value for p, d in row.derivations.items() if d.status == "lean"}
            missing = [p for p in props if p not in values]
            if missing != incomplete[name] or not missing:
                raise ValueError(f"partial recipe differs from saved inventory: {name}")
            partials.append({"recipe": name, "values": values,
                             "conditions": [cid for cid, status in established_conditions(view, name).items() if status == "lean"]})
        timings["replay"] = time.monotonic() - moment
        moment = time.monotonic()
        theory = Theory(view)
        try:
            result = rank_opportunities(props, [r["pattern"] for r in inventory["rows"]],
                [r["pattern"] for r in inventory["rows"] if r["verified_witnesses"]], partials,
                study=inventory["study"], consistent=theory.consistent, frontier_size=frontier_size,
                max_missing_facts=max_missing_facts, top=top, query=query_literals, task=task,
                conditional_patterns=conditional['checked_patterns'] if conditional else ())
            if include_auxiliary or auxiliary_properties is not None:
                if auxiliary_properties is None:
                    aux_list = sorted(p for p in view.properties if p not in set(props))
                else:
                    aux_list = list(auxiliary_properties)
                    unknown = sorted(set(aux_list) - set(view.properties))
                    if unknown:
                        raise ValueError(f"unknown auxiliary properties: {unknown}")
                selected_patterns = [rid.split(":", 1)[1] for rid in result["selected_row_ids"]]
                result["auxiliary_constraints"] = forced_auxiliary_properties(
                    theory.consistent, props, selected_patterns, aux_list, study=inventory["study"],
                )
        finally:
            theory.close()
        timings["ranking"] = time.monotonic() - moment
        result["format"] = FORMAT
        result["provenance"] = {"run_dir": str(run_dir), "run_sha256": study_update._sha(run_dir / "run.json"),
            "input_sha256": run["input_sha256"], "canonical_input_sha256": run["canonical_input_sha256"],
            "reporter_sha256": study_update._sha(Path(__file__)),
            "artifacts": run["artifacts"], "input_run_status": run["status"],
            "recorded_checked_patterns": run["counts"].get("checked_patterns", 0),
            "verification_scope": "Input run evidence only; this report performs no dependency-readiness check or proof compilation."}
        if conditional:
            result['conditional_evidence'] = conditional
            result['provenance']['checked_resolved_patterns'] = run['counts']['checked_patterns'] + len(conditional['checked_patterns'])
        command = [sys.executable, str(Path(__file__).resolve()), "--run-dir", str(run_dir),
                   "--frontier-size", str(frontier_size), "--max-missing-facts", str(max_missing_facts),
                   "--lean-dir", str(Path(lean_dir).resolve())]
        if conditional:
            command += ['--conditional-run', conditional['run_dir']]
        if query:
            command += ["--query", ",".join(result["query"])]
        for entry in [*result["facts"], *result["bundles"], *result["obstructions"],
                      *([result["selected_task"]] if result["selected_task"] else [])]:
            entry["reproduce_argv"] = command + ["--task", entry["id"]]
        timings["total"] = time.monotonic() - started
        result["timings"] = timings
        return result


def _write_report(path, result, lean_dir):
    path = Path(path)
    if path.is_symlink():
        raise ValueError("report output must not be a symlink")
    path = path.resolve()
    run_dir = Path(result["provenance"]["run_dir"])
    run = study_update._load_run(run_dir)
    protected = [run_dir, Path(run["inputs"]["content_root"]), Path(lean_dir).resolve()]
    input_files = set(run['inputs']['files'])
    if result.get('conditional_evidence'):
        protected.append(Path(result['conditional_evidence']['run_dir']))
        input_files.update(result['conditional_evidence']['input_files'])
    if (any(path.is_relative_to(root) for root in protected)
            or (path.is_relative_to(ROOT) and not path.is_relative_to(ROOT / "work"))
            or str(path) in input_files):
        raise ValueError("report output overlaps input or tracked project files; use work/ or an external directory")
    study_update._atomic(path, result)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run-dir", type=Path, required=True)
    parser.add_argument("--conditional-run", type=Path, help="current checked conditional contexts to remove from the completion queue")
    parser.add_argument("--output", type=Path, help="JSON output (default: stdout)")
    parser.add_argument("--frontier-size", type=int, default=3, help="global minimal combinations, 0–4")
    parser.add_argument("--max-missing-facts", type=int, default=3, help="maximum facts in a hypothetical bundle, 0–8")
    parser.add_argument("--top", type=int, default=50, help="maximum entries in each ranked list")
    parser.add_argument("--query", help="select unresolved target rows by signed study literals")
    parser.add_argument("--task", help="select one exact statement/bundle/obstruction id, ignoring --top")
    parser.add_argument("--auxiliary-summary", action="store_true",
                        help="report background properties forced on each selected unresolved row")
    parser.add_argument("--auxiliary-properties",
                        help="comma-separated background canonical property ids to analyse (implies --auxiliary-summary)")
    parser.add_argument("--lean-dir", type=Path, default=LEAN_DIR)
    args = parser.parse_args(argv)
    aux_props = parse_property_list(args.auxiliary_properties) if args.auxiliary_properties else None
    try:
        result = report(args.run_dir, lean_dir=args.lean_dir, frontier_size=args.frontier_size,
                        max_missing_facts=args.max_missing_facts, top=args.top, query=args.query, task=args.task,
                        conditional_run=args.conditional_run,
                        include_auxiliary=args.auxiliary_summary or aux_props is not None,
                        auxiliary_properties=aux_props)
        if args.output:
            _write_report(args.output, result, args.lean_dir)
            print(json.dumps({"counts": result["counts"], "timings": result["timings"], "output": str(args.output)}))
        else:
            print(json.dumps(result, indent=2, ensure_ascii=False))
    except (ValueError, KeyError, OSError, TypeError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
