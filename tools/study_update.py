"""Resume an unconditional study update, without publishing or modifying canonical data.

Candidate rows always come from the current Lean-status canonical theory. Saved
inventories supply recipe suggestions only. Search uses the existing full-state
agenda; the bundle exporter reconstructs shared witness proofs and candidate
coverage. Generated proofs become checked only through the pinned Lean verifier.

The default performs no construction expansion. Use --search-steps explicitly to
advance bounded search, and --verify to check or reuse the exact generated bundle.
"""
from __future__ import annotations

import argparse
from contextlib import contextmanager
import fcntl
import hashlib
import json
import math
import os
from pathlib import Path
import re
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "tools"))

from study_inventory import canonical_patterns
from study_certificate_bundle import generate, write_bundle, verify_bundle, environment_digest
from study_interface_check import render as render_interface
from topology_by_example.construct import ConstructionSearch
from topology_by_example.construction_queries import _load_study_inventory, load_recipe_file, parse_recipe
from topology_by_example.content import CONTENT_DIR, evaluate, expr_str, load_content
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.recipe_validation import validate_recipe
from topology_by_example.sparse_studies import SOURCE_NAMES, bundle_source_names, input_digest, json_digest
from topology_by_example.yaml_load import safe_load_yaml

FORMAT = "topology-by-example.study-update.v1"
FILES = ("run.json", "candidates.json", "inventory.json", "recipes.json", "search.json", "summary.txt")


def _sha(path):
    digest = hashlib.sha256()
    with Path(path).open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def _atomic(path, value):
    """Commit a single UTF-8 artifact only after its complete bytes reach disk."""
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    text = value if isinstance(value, str) else json.dumps(value, indent=2, ensure_ascii=False) + "\n"
    temporary = None
    try:
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent,
                                         prefix="." + path.name + ".", delete=False) as handle:
            temporary = Path(handle.name)
            handle.write(text)
            handle.flush()
            os.fsync(handle.fileno())
        temporary.replace(path)
    finally:
        if temporary is not None:
            temporary.unlink(missing_ok=True)


def _read(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def _save_run(output, run):
    run.pop("checksum", None)
    run["checksum"] = json_digest(run)
    _atomic(output / "run.json", run)


def _load_run(output):
    if not (output / "run.json").exists():
        return None
    run = _read(output / "run.json")
    if not isinstance(run, dict) or run.get("format") != FORMAT:
        raise ValueError("output directory contains an unrecognized study run")
    payload = {k: v for k, v in run.items() if k != "checksum"}
    if run.get("checksum") != json_digest(payload):
        raise ValueError("run manifest checksum mismatch")
    return run


def _artifact(output, name):
    return {"path": name, "sha256": _sha(output / name)}


def _matches(output, artifact):
    if not isinstance(artifact, dict):
        return False
    name = artifact.get("path")
    if not isinstance(name, str):
        return False
    path = output / name
    return (not Path(name).is_absolute() and path.resolve().is_relative_to(output)
            and path.is_file() and not path.is_symlink() and _sha(path) == artifact.get("sha256"))


def _safe_paths(output, inputs, content_dir, lean_dir):
    """Fixed output names may not alias inputs, canonical records or source code."""
    if output.is_symlink():
        raise ValueError("output directory must not be a symlink")
    output = output.resolve()
    protected = [content_dir.resolve(), lean_dir.resolve()]
    protected += [ROOT / name for name in ("src", "tools", "data", ".git")]
    if any(output.is_relative_to(p) or p.is_relative_to(output) for p in protected):
        raise ValueError("output directory overlaps canonical content, Lean or implementation inputs")
    if any(path.resolve().is_relative_to(output) for path in inputs):
        raise ValueError("input files must be outside the managed output directory")
    for name in (*FILES, ".lock", "bundle", *("bundle/" + n for n in SOURCE_NAMES),
                 "bundle/manifest.json", "bundle/verification.json", "bundle/compiled",
                 "bundle/CurrentInterface.lean", "bundle/CurrentInterface.verify.log", "bundle/.verification.lock",
                 "bundle/dependencies.verify.log",
                 *("bundle/" + Path(n).stem + ".verify.log" for n in SOURCE_NAMES)):
        path = output / name
        if path.is_symlink():
            raise ValueError(f"managed output must not be a symlink: {name}")
    return output


@contextmanager
def _locked(output):
    output.mkdir(parents=True, exist_ok=True)
    with (output / ".lock").open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise ValueError("study output directory is in use by another process") from None
        yield


def _inputs(paths, content_dir, content, lean_dir):
    """Retain exact source/input hashes, not just an opaque status or Git revision."""
    external = {str(path.resolve()): _sha(path) for path in sorted(set(paths))}
    canonical = {p.relative_to(content_dir).as_posix(): _sha(p)
                 for p in sorted(content_dir.rglob("*")) if p.is_file()}
    source_paths = list((ROOT / "src" / "topology_by_example").glob("*.py"))
    source_paths += [ROOT / "tools" / name for name in
                     ("study_update.py", "study_inventory.py", "study_certificate.py",
                      "study_witness_certificate.py", "study_certificate_bundle.py")]
    source_paths += [ROOT / "tools" / name for name in
                     ("study_import_plan.py", "study_interface_check.py", "study_lean_environment.py",
                      "study_lean_imports.lean", "study_generated_lean.py")]
    sources = {p.relative_to(ROOT).as_posix(): _sha(p) for p in sorted(source_paths)}
    result = {"files": external, "content_root": str(content_dir), "content_files": canonical,
              "source_files": sources, "lean_environment_sha256": environment_digest(lean_dir)}
    if content is not None:
        # Tests/clients may provide an already loaded and modified content object.
        result["provided_content_sha256"] = input_digest(content)
    return result


def _validate_spec(spec, content=None):
    if not isinstance(spec, dict) or not isinstance(spec.get("id"), str) or not spec["id"]:
        raise ValueError("spec must contain a nonempty study id")
    properties = spec.get("properties")
    if (not isinstance(properties, list) or not properties
            or any(not isinstance(p, str) for p in properties)
            or len(set(properties)) != len(properties)):
        raise ValueError("study properties must be nonempty distinct property ids")
    if content is not None and any(p not in content.properties for p in properties):
        raise ValueError("unknown study properties")
    for key in ("assume", "assumptions", "axioms"):
        if spec.get(key):
            raise ValueError("study-update currently supports only the unconditional context; "
                             "the sparse bundle exporter does not certify conditional covers")
    if spec.get("witness_file") is not None and not isinstance(spec["witness_file"], str):
        raise ValueError("witness_file must be a path string")


def _summary(run):
    counts = run.get("counts", {})
    return (f"Study {run['context']['study']}: {counts.get('candidate_patterns', 0)} candidates, "
            f"{counts.get('discovered_patterns', 0)} replayed witness patterns, "
            f"{counts.get('generated_patterns', 0)} generated, "
            f"{counts.get('checked_patterns', 0)} checked.\n"
            f"Status: {run['status']}; search: {run.get('search', {}).get('stopped', 'not requested')}.\n"
            "Unresolved candidates are not nonexistence or literature-open claims.\n"
            "Publication is a separate coordinator action; no canonical records were written.\n")


def _bundle_sources(output, manifest=None):
    names = bundle_source_names(manifest) if manifest is not None else SOURCE_NAMES
    return {name: (output / "bundle" / name).read_text(encoding="utf-8") for name in names}


def update(spec_path, output_dir, *, inventory_path=None, recipes_file=None,
           content_dir=CONTENT_DIR, content=None, search_steps=0, max_evaluations=10000,
           max_states=20000, seconds=10.0, limit=10000, verify=False,
           lean_dir=LEAN_DIR, module_prefix=None, progress=None):
    """Materialize or resume one study, returning its atomic run manifest.

    ``search_steps`` is additional work explicitly requested on this invocation;
    each step has its own evaluation/time budget. Zero steps or zero evaluations
    expand no constructions. Interrupted search checkpoints are canonically
    replayed before continuation. ``content`` is an optional already-loaded input
    for callers/tests; ordinary CLI calls load canonical content once.

    Only unconditional certificates are supported. Saved source claims remain
    labelled input evidence and never remove canonical candidates. Recipes are
    retained beyond the chosen representative per study row, while the existing
    search alone performs safe dominance on *all* properties and conditions.
    """
    started = time.monotonic()
    if (type(search_steps) is not int or search_steps < 0 or type(max_evaluations) is not int
            or max_evaluations < 0 or type(max_states) is not int or max_states < 1
            or type(limit) is not int or limit < 1 or seconds < 0 or not math.isfinite(seconds)):
        raise ValueError("invalid budgets: steps/evaluations/seconds must be nonnegative; states/limit positive")
    spec_path = Path(spec_path).resolve()
    content_dir = Path(content.root if content is not None else content_dir).resolve()
    lean_dir = Path(lean_dir).resolve()
    inventory_path = Path(inventory_path).resolve() if inventory_path is not None else None
    recipes_file = Path(recipes_file).resolve() if recipes_file is not None else None
    spec = safe_load_yaml(spec_path.read_text(encoding="utf-8"))
    _validate_spec(spec)
    properties = spec["properties"]
    recipe_paths = [p for p in (spec_path.parent / spec["witness_file"] if spec.get("witness_file") else None,
                               recipes_file) if p is not None]
    input_paths = [spec_path, *recipe_paths, *([inventory_path] if inventory_path is not None else [])]
    output = _safe_paths(Path(output_dir), input_paths, content_dir, lean_dir)
    prefix = module_prefix or "TopologyByExample.Slices.StudyUpdate_" + hashlib.sha256(spec["id"].encode()).hexdigest()[:12]
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*(?:\.[A-Za-z][A-Za-z0-9_]*)*", prefix):
        raise ValueError("module_prefix must be a dotted Lean module name")
    context = {"study": spec["id"], "properties": properties, "assumptions": [], "module_prefix": prefix}
    with _locked(output):
        previous = _load_run(output)
        if previous is None and any((output / name).exists() for name in (*FILES, "bundle") if name != "run.json"):
            raise ValueError("refusing to overwrite unmanaged study output files")
        if previous is not None and previous.get("context") != context:
            raise ValueError("study id, ordered properties or module context changed; use a separate output directory")
        inputs = _inputs(input_paths, content_dir, content, lean_dir)
        digest = json_digest(inputs)
        timings = {"fingerprint": time.monotonic() - started}
        run = dict(previous or {}, format=FORMAT, context=context, inputs=inputs,
                   input_sha256=digest, status="running", phase="loading", timings=timings,
                   reused=False, publication="not-managed")
        run.pop("error", None)
        run["counts"] = dict(run.get("counts", {}), checked_patterns=0)
        run["verification"] = {"status": "not-checked-this-invocation"}
        artifacts = dict(run.get("artifacts", {}))
        run["artifacts"] = artifacts
        stage_cache = dict(run.get("stages", {}))
        run["stages"] = stage_cache
        search = None
        checkpointable = False

        def phase(name):
            run["phase"] = name
            _save_run(output, run)
            if progress:
                progress({"phase": name})
            return time.monotonic()

        def checkpoint_search():
            if search is not None and checkpointable:
                search.save(output / "search.json")
                artifacts["search"] = _artifact(output, "search.json")
                run["search"] = dict(run.get("search", {}), **search.statistics())

        def finish():
            timings["total"] = time.monotonic() - started
            run["phase"] = "complete"
            _atomic(output / "summary.txt", _summary(run))
            artifacts["summary"] = _artifact(output, "summary.txt")
            _save_run(output, run)
            return run

        def check(sources, manifest):
            moment = phase("verifying")
            current = content if content is not None else load_content(content_dir)
            interface = render_interface(current, manifest)
            evidence = verify_bundle(sources, manifest, output / "bundle", lean_dir=lean_dir,
                                     interface_source=interface)
            if evidence.get("status") != "lean-verified":
                raise ValueError("bundle verifier returned no successful Lean evidence")
            if _inputs(input_paths, content_dir, content, lean_dir) != inputs:
                (output / "bundle/verification.json").unlink(missing_ok=True)
                raise ValueError("study inputs changed during verification")
            run["verification"] = evidence
            run["counts"]["checked_patterns"] = manifest["witness_count"]
            run["status"] = "lean-verified"
            artifacts["verification"] = _artifact(output, "bundle/verification.json")
            artifacts["interface"] = _artifact(output, "bundle/CurrentInterface.lean")
            timings["verification"] = time.monotonic() - moment

        try:
            # Hash agreement binds cached candidates to current canonical inputs,
            # rather than trusting the completeness of an imported inventory.
            required = {"candidates", "inventory", "recipes", "search", "bundle_manifest", *SOURCE_NAMES}
            unchanged = (previous is not None and previous.get("input_sha256") == digest
                         and previous.get("phase") == "complete"
                         and previous.get("status") in {"generated-unchecked", "lean-verified"}
                         and previous.get("generation", {}).get("status") == "generated-unchecked"
                         and required <= artifacts.keys()
                         and all(_matches(output, artifacts[key]) for key in required))
            if unchanged and search_steps == 0:
                manifest = _read(output / "bundle" / "manifest.json")
                if (manifest.get("properties") != properties or manifest.get("module_prefix") != prefix
                        or manifest.get("status") != "generated-unchecked"
                        or manifest.get("input_sha256") != run.get("canonical_input_sha256")
                        or manifest.get("witness_count") != run["counts"].get("discovered_patterns")
                        or manifest.get("witness_count") != run["counts"].get("generated_patterns")
                        or manifest.get("candidate_patterns") != _read(output / "candidates.json").get("patterns")):
                    raise ValueError("cached bundle context is invalid")
                if len(manifest["candidate_patterns"]) > limit:
                    raise ValueError("cached candidate count exceeds --limit")
                run["reused"] = True
                run["status"] = "generated-unchecked"
                run["search"] = dict(run.get("search", {}), stopped="not-requested", new_evaluations=0)
                # Matching old evidence is retained as history; only --verify
                # checks current dependency readiness and asserts checked status.
                if previous.get("verification", {}).get("status") == "lean-verified":
                    run["previous_verification"] = previous["verification"]
                if verify:
                    check(_bundle_sources(output), manifest)
                return finish()

            moment = phase("loading")
            original = content if content is not None else load_content(content_dir)
            if original.problems:
                raise ValueError(f"content load errors: {original.problems}")
            _validate_spec(spec, original)
            search = ConstructionSearch(original)
            run["canonical_input_sha256"] = input_digest(original)
            run["search_fingerprint"] = search.digest
            timings["loading"] = time.monotonic() - moment
            moment = phase("projecting")
            projection_key = json_digest({"canonical": input_digest(search.content),
                                          "properties": properties, "sources": inputs["source_files"]})
            candidate_stage = stage_cache.get("candidates", {})
            if (candidate_stage.get("key") == projection_key and
                    _matches(output, candidate_stage.get("artifact"))):
                candidate_data = _read(output / "candidates.json")
                patterns = candidate_data["patterns"]
                projection_reused = True
            else:
                patterns = ["".join("1" if b else "0" for b in row)
                            for row in canonical_patterns(search.content, properties, limit)]
                candidate_data = {"properties": properties, "assumptions": [], "patterns": patterns,
                                  "input_sha256": digest, "evidence": "canonical Lean-status SAT projection; not kernel checked"}
                _atomic(output / "candidates.json", candidate_data)
                projection_reused = False
            if len(patterns) > limit:
                raise ValueError("cached candidate count exceeds --limit")
            if (patterns != sorted(set(patterns)) or any(len(p) != len(properties) or set(p) - {"0", "1"} for p in patterns)):
                raise ValueError("invalid cached canonical candidate table")
            artifacts["candidates"] = _artifact(output, "candidates.json")
            stage_cache["candidates"] = {"key": projection_key, "artifact": artifacts["candidates"], "reused": projection_reused}
            timings["projection"] = time.monotonic() - moment

            moment = phase("replaying")
            provenance = {}
            skipped = []
            stale = []

            def request(text, origin):
                try:
                    expression = parse_recipe(text)
                    name = expr_str(expression)
                    validate_recipe(search.content, expression, ())
                except (ValueError, KeyError) as exc:
                    skipped.append({"recipe": text, "origin": origin, "reason": str(exc)})
                    return
                entry = provenance.setdefault(name, {"recipe": name, "origins": []})
                if origin not in entry["origins"]:
                    entry["origins"].append(origin)

            if previous and _matches(output, artifacts.get("recipes")):
                for entry in _read(output / "recipes.json").get("recipes", []):
                    for origin in entry.get("origins", ["previous-run"]):
                        request(entry["recipe"], origin)
            for sid in sorted(search.content.spaces):
                request(sid, "canonical-space:" + run["canonical_input_sha256"])
            inventory_evidence = None
            if inventory_path is not None:
                loaded = _load_study_inventory(search.content, inventory_path)
                if loaded.properties != tuple(properties):
                    raise ValueError("seed inventory property order differs from the study")
                for recipe in loaded.recipes:
                    request(recipe, "inventory:" + str(inventory_path) + "#sha256=" + inputs["files"][str(inventory_path)])
                skipped.extend(loaded.skipped_recipes)
                stale.extend(loaded.stale_witnesses)
                inventory_evidence = {"path": str(inventory_path), "sha256": _sha(inventory_path),
                                      "counts": loaded.counts, "role": "recipe suggestions only; saved candidates and source claims are not canonical evidence"}
            for path in recipe_paths:
                for recipe in load_recipe_file(path):
                    request(recipe, "recipe-file:" + str(path.resolve()) + "#sha256=" + inputs["files"][str(path.resolve())])
            if (output / "search.json").exists():
                cached = _read(output / "search.json")
                operators_changed = cached.get("operators") != list(search.operators)
                restoration = search.restore(output / "search.json",
                    refresh=cached.get("fingerprint") != search.digest or operators_changed,
                    allow_operator_change=operators_changed)
                skipped.extend(restoration["skipped"])
                run["restoration"] = restoration
            checkpointable = True
            for recipe in provenance:
                search.add_seed(recipe)
            for node in search.active_nodes():
                request(node.text, "search-checkpoint:" + search.digest)
            checkpoint_search()
            timings["replay"] = time.monotonic() - moment

            moment = phase("searching")
            before = search.evaluations
            stopped = "not-requested"
            steps_completed = 0
            queries = [tuple((p, bit == "1") for p, bit in zip(properties, row)) for row in patterns]
            for _ in range(search_steps):
                stopped = search.advance(max_evaluations=max_evaluations, max_states=max_states,
                                         seconds=seconds, queries=queries, stop_when_found=True,
                                         progress=progress)
                steps_completed += 1
                checkpoint_search()
                run["search"].update(stopped=stopped, steps_completed=steps_completed,
                                     new_evaluations=search.evaluations - before)
                _save_run(output, run)
                if stopped in {"queries_answered", "exhausted"}:
                    break
            run["search"] = dict(search.statistics(), stopped=stopped, steps_completed=steps_completed,
                                 new_evaluations=search.evaluations - before,
                                 scope="recorded transfer calculus, not all topological spaces")
            for node in search.active_nodes():
                request(node.text, "construction-search:" + search.digest)
            checkpoint_search()
            timings["search"] = time.monotonic() - moment

            moment = phase("materializing")
            witnesses = {pattern: [] for pattern in patterns}
            incomplete = {}
            for name in sorted(provenance):
                row = evaluate(search.content, parse_recipe(name), ())
                if row.contradictions:
                    raise ValueError(f"contradictory replayed witness: {name}")
                values = {p: d.value for p, d in row.derivations.items() if d.status == "lean"}
                missing = [p for p in properties if p not in values]
                if missing:
                    incomplete[name] = missing
                else:
                    pattern = "".join("1" if values[p] else "0" for p in properties)
                    if pattern not in witnesses:
                        raise ValueError(f"witness absent from current canonical candidates: {name}: {pattern}")
                    witnesses[pattern].append(name)
                    provenance[name]["pattern"] = pattern
                provenance[name]["replayed_input_sha256"] = run["canonical_input_sha256"]
            inventory = {"study": spec["id"], "properties": properties, "assumptions": [],
                         "candidate_count": len(patterns), "canonical_candidate_count": len(patterns),
                         "verified_patterns": sum(bool(names) for names in witnesses.values()),
                         "verified_named_patterns": sum(any(name in search.content.spaces for name in names) for names in witnesses.values()),
                         "witness_recipes": sorted(provenance), "incomplete_witnesses": incomplete,
                         "rows": [{"pattern": p, "id": spec["id"] + ":" + p,
                                   "verified_witnesses": names, "source_supported_witnesses": []}
                                  for p, names in witnesses.items()],
                         "source_refuted_rows": [], "source_evidence": inventory_evidence,
                         "skipped_recipes": skipped, "stale_witness_claims": stale,
                         "evidence": "current Lean-status replay; verification counts are in run.json",
                         "input_sha256": digest}
            _atomic(output / "inventory.json", inventory)
            artifacts["inventory"] = _artifact(output, "inventory.json")
            recipes = {"context": context, "recipes": list(provenance.values()), "skipped": skipped}
            _atomic(output / "recipes.json", recipes)
            artifacts["recipes"] = _artifact(output, "recipes.json")
            run["counts"] = {"candidate_patterns": len(patterns), "discovered_patterns": inventory["verified_patterns"],
                             "generated_patterns": 0, "checked_patterns": 0,
                             "unresolved_patterns": len(patterns) - inventory["verified_patterns"],
                             "seed_recipes": len(provenance), "skipped_recipes": len(skipped)}
            timings["materialization"] = time.monotonic() - moment
            if not inventory["verified_patterns"]:
                run["status"] = "discovered-unexported"
                run["generation"] = {"status": "unsupported", "reason": "existing bundle exporter requires at least one complete witness"}
                # Old files may remain for diagnosis, but cannot be represented
                # as artifacts of this new input or reused by the fast path.
                for key in ("bundle_manifest", "verification", "interface", *SOURCE_NAMES):
                    artifacts.pop(key, None)
                stage_cache.pop("bundle", None)
                run.pop("previous_verification", None)
                (output / "bundle" / "verification.json").unlink(missing_ok=True)
                return finish()

            moment = phase("generating")
            # AllWitnessRows is the shared Lean witness export; a second full
            # witness module would duplicate large proof bodies unnecessarily.
            bundle_key = json_digest({"canonical": run["canonical_input_sha256"], "context": context,
                                      "sources": inputs["source_files"],
                                      "witnesses": {p: names for p, names in witnesses.items() if names}})
            bundle_stage = stage_cache.get("bundle", {})
            prior_manifest_path = output / "bundle" / "manifest.json"
            prior_manifest_data = _read(prior_manifest_path) if prior_manifest_path.is_file() else None
            prior_names = bundle_source_names(prior_manifest_data) if isinstance(prior_manifest_data, dict) and "source_sha256" in prior_manifest_data else SOURCE_NAMES
            bundle_files = ["bundle_manifest", *prior_names]
            if (bundle_stage.get("key") == bundle_key
                    and prior_manifest_data is not None
                    and all(_matches(output, artifacts.get(key)) for key in bundle_files)):
                manifest = prior_manifest_data
                sources = _bundle_sources(output, manifest) if verify else None
                bundle_names = prior_names
                bundle_reused = True
            else:
                prior_plan = None
                if prior_manifest_data is not None and _matches(output, artifacts.get("bundle_manifest")):
                    prior_plan = prior_manifest_data.get("import_plan")
                sources, manifest = generate(original, properties, inventory, module_prefix=prefix,
                                             stable_imports=True, import_plan=prior_plan)
                bundle_names = bundle_source_names(sources)
                if manifest["candidate_patterns"] != patterns:
                    raise ValueError("bundle projection disagrees with current Lean-only candidate projection")
                # Extra recipes can leave every selected witness unchanged.
                # Keep exact prior evidence in that case; verify_bundle still
                # checks environment, dependency readiness and compiled hashes.
                bundle_reused = (
                    all(_matches(output, artifacts.get(key)) for key in ("bundle_manifest", *bundle_names))
                    and prior_manifest_data == manifest
                    and all((output / "bundle" / name).read_bytes() == sources[name].encode("utf-8")
                            for name in bundle_names))
                if not bundle_reused:
                    # Keep historical evidence only as a cache candidate. It is
                    # never current until verify_bundle validates dependencies,
                    # unchanged proof inputs and the fresh-context interface.
                    with tempfile.TemporaryDirectory(prefix=".bundle-", dir=output) as temporary:
                        temporary = Path(temporary)
                        write_bundle(sources, manifest, temporary)
                        (output / "bundle").mkdir(exist_ok=True)
                        # The manifest is installed last; an interrupted write can
                        # never match the full bundle's recorded hashes.
                        for name in (*bundle_names, "manifest.json"):
                            (temporary / name).replace(output / "bundle" / name)
                        for stale in list((output / "bundle").glob("WitnessShard*.lean")) + [output / "bundle" / "WitnessCore.lean"]:
                            if stale.is_file() and stale.name not in bundle_names:
                                stale.unlink()
            for key in list(artifacts):
                if (key == "WitnessCore.lean" or key.startswith("WitnessShard")) and key not in bundle_names:
                    artifacts.pop(key, None)
            for name in bundle_names:
                artifacts[name] = _artifact(output, "bundle/" + name)
            artifacts["bundle_manifest"] = _artifact(output, "bundle/manifest.json")
            artifacts.pop("verification", None)
            artifacts.pop("interface", None)
            stage_cache["bundle"] = {"key": bundle_key, "reused": bundle_reused}
            run["generation"] = {"status": "generated-unchecked", "manifest_sha256": json_digest(manifest),
                                 "witness_export": "bundle/AllWitnessRows.lean"}
            run["counts"]["generated_patterns"] = manifest["witness_count"]
            run["status"] = "generated-unchecked"
            for witness in manifest["witnesses"]:
                provenance[witness["recipe"]]["generated_proof"] = {
                    "manifest_sha256": json_digest(manifest), "proof_index": witness["proof_index"],
                    "module": prefix + ".AllWitnessRows", "status": "generated-unchecked"}
            _atomic(output / "recipes.json", recipes)
            artifacts["recipes"] = _artifact(output, "recipes.json")
            timings["generation"] = time.monotonic() - moment
            if verify:
                check(sources, manifest)
            return finish()
        except BaseException as exc:
            checkpoint_search()
            run["status"] = "interrupted" if isinstance(exc, KeyboardInterrupt) else "failed"
            run["error"] = {"type": type(exc).__name__, "message": str(exc)}
            # A partially written or failed check never carries current success.
            run["counts"]["checked_patterns"] = 0
            run["verification"] = {"status": "not-checked"}
            artifacts.pop("verification", None)
            artifacts.pop("interface", None)
            (output / "bundle/verification.json").unlink(missing_ok=True)
            timings["total"] = time.monotonic() - started
            _save_run(output, run)
            raise
        finally:
            if search is not None:
                search.close()


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spec", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument("--inventory", type=Path, help="recipe seeds only; canonical candidates are recomputed")
    parser.add_argument("--recipes-file", type=Path, help="additional recipe file; spec witness_file is always included")
    parser.add_argument("--content", type=Path, default=CONTENT_DIR)
    parser.add_argument("--search-steps", type=int, default=0, help="additional bounded search steps (default: 0)")
    parser.add_argument("--max-evaluations", type=int, default=10000, help="per search step; 0 expands nothing")
    parser.add_argument("--max-states", type=int, default=20000)
    parser.add_argument("--seconds", type=float, default=10.0, help="per search step")
    parser.add_argument("--limit", type=int, default=10000, help="fail rather than truncate the canonical candidate projection")
    parser.add_argument("--verify", action="store_true", help="run pinned Lean verifier or reuse exact successful evidence")
    parser.add_argument("--lean-dir", type=Path, default=LEAN_DIR)
    parser.add_argument("--module-prefix")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args(argv)
    def progress(info):
        if args.progress:
            print(json.dumps(info), file=sys.stderr, flush=True)
    try:
        result = update(args.spec, args.output_dir, inventory_path=args.inventory,
                        recipes_file=args.recipes_file, content_dir=args.content,
                        search_steps=args.search_steps, max_evaluations=args.max_evaluations,
                        max_states=args.max_states, seconds=args.seconds, limit=args.limit,
                        verify=args.verify, lean_dir=args.lean_dir, module_prefix=args.module_prefix,
                        progress=progress)
        print(json.dumps({key: result[key] for key in
                          ("status", "counts", "reused", "timings", "search")}, ensure_ascii=False))
    except KeyboardInterrupt:
        parser.exit(130, "Interrupted; completed stages and safe search checkpoint retained.\n")
    except (ValueError, KeyError, OSError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
