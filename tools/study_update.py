"""Resume an unconditional study search. Replay selected witnesses and check SAT with --verify."""
from __future__ import annotations

import argparse
from contextlib import contextmanager
import fcntl
import hashlib
import json
import math
import os
from pathlib import Path
import sys
import tempfile
import time
from types import SimpleNamespace

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "tools"))

from study_inventory import canonical_patterns
from topology_by_example.construct import ConstructionSearch
from topology_by_example.construction_queries import (
    _load_study_inventory, fresh_catalogue, load_recipe_file, parse_recipe,
    requested_solutions, study_values, with_solution_seeds,
)
from topology_by_example.content import CONTENT_DIR, evaluate, expr_str, load_content
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.recipe_validation import validate_recipe
from topology_by_example.sparse_studies import (
    check_projection, check_witness, input_digest, json_digest, projection_laws, solution_catalogue,
)
from topology_by_example.yaml_load import safe_load_yaml

FORMAT = "topology-by-example.study-update.v2"
FILES = ("run.json", "candidates.json", "inventory.json", "recipes.json", "search.json", "summary.txt")


_SHA_CACHE: dict[str, tuple[tuple[int, int, int], str]] = {}


def _sha(path):
    p = Path(path)
    key = os.fspath(p)
    st = os.stat(key)
    stamp = (st.st_mtime_ns, st.st_size, st.st_ino)
    hit = _SHA_CACHE.get(key)
    if hit is not None and hit[0] == stamp:
        return hit[1]
    digest = hashlib.sha256()
    with p.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    out = digest.hexdigest()
    if len(_SHA_CACHE) >= 4096:
        _SHA_CACHE.clear()
    _SHA_CACHE[key] = (stamp, out)
    return out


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
    for name in (*FILES, ".lock"):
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


def _inputs(paths, content_dir, content, lean_dir, *, solutions=(), catalogue=None):
    """Retain exact source/input hashes, not just an opaque status or Git revision."""
    external = {str(path.resolve()): _sha(path) for path in sorted(set(paths))}
    canonical = {p.relative_to(content_dir).as_posix(): _sha(p)
                 for p in sorted(content_dir.rglob("*")) if p.is_file()}
    source_paths = list((ROOT / "src" / "topology_by_example").glob("*.py"))
    source_paths += [ROOT / "tools" / name for name in ("study_update.py", "study_inventory.py")]
    sources = {p.relative_to(ROOT).as_posix(): _sha(p) for p in sorted(source_paths)}
    result = {"files": external, "content_root": str(content_dir), "content_files": canonical,
              "source_files": sources}
    result["pin"] = {name: _sha(lean_dir / name) for name in
                     ("lean-toolchain", "lake-manifest.json", "lakefile.toml", "vendor/mathlib/snapshot.json")
                     if (lean_dir/name).is_file()}
    if content is not None:
        # Tests/clients may provide an already loaded and modified content object.
        result["provided_content_sha256"] = input_digest(content)
    if solutions:
        # Proofs live outside content/. Bind the exact signed premises, including
        # missing awards, so a changed statement or award invalidates a saved run.
        rows, records = catalogue
        result["solutions"] = {
            pid: {"facts": [list(lit) for lit in rows[pid]], "declaration": records[pid].lean_declaration}
            if pid in rows and pid in records and records[pid].side == "proved" else None
            for pid in solutions
        }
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
    ambient = spec.get("ambient", [])
    if (not isinstance(ambient, list) or any(not isinstance(p, str) for p in ambient)
            or len(set(ambient)) != len(ambient)
            or (content is not None and any(p not in content.properties for p in ambient))):
        raise ValueError("ambient must be a list of distinct canonical property ids")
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
            f"{counts.get('checked_patterns', 0)} checked.\n"
            f"Status: {run['status']}; search: {run.get('search', {}).get('stopped', 'not requested')}.\n"
            "Unresolved candidates are not nonexistence or literature-open claims.\n"
            "Publication is a separate coordinator action; no canonical records were written.\n")


def verify_inventory(content, inventory, *, catalogue=None):
    """Independently check projected coverage and every signed witness."""
    props = inventory["properties"]
    rows = inventory["rows"]
    patterns = [r["pattern"] for r in rows]
    ambient = inventory.get("ambient", ())
    check_projection(content, props, ambient, patterns, projection_laws(content))
    study = SimpleNamespace(properties=props, ambient=ambient)
    witnesses = [{"recipe": recipe, "pattern": row["pattern"]}
                 for row in rows for recipe in row["verified_witnesses"]]
    if catalogue is None and any('solution(' in w['recipe'] for w in witnesses):
        catalogue = fresh_catalogue(content)
    catalogue = solution_catalogue(content, witnesses, base_catalogue=catalogue)
    for witness in witnesses:
        try:
            check_witness(content, study, witness, catalogue=catalogue)
        except ValueError as exc:
            raise ValueError(f"wrong pattern for {witness['recipe']}: {exc}") from exc
    return sum(bool(r["verified_witnesses"]) for r in rows)


def update(spec_path, output_dir, *, inventory_path=None, recipes_file=None,
           content_dir=CONTENT_DIR, content=None, search_steps=0, max_evaluations=10000,
           max_states=20000, seconds=10.0, limit=10000, verify=False,
           lean_dir=LEAN_DIR, progress=None):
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
    ambient = spec.get("ambient", [])
    recipe_paths = [p for p in (spec_path.parent / spec["witness_file"] if spec.get("witness_file") else None,
                               recipes_file) if p is not None]
    input_paths = [spec_path, *recipe_paths, *([inventory_path] if inventory_path is not None else [])]
    output = _safe_paths(Path(output_dir), input_paths, content_dir, lean_dir)
    context = {"study": spec["id"], "properties": properties, "assumptions": []}
    if ambient:
        context["ambient"] = ambient
    with _locked(output):
        previous = _load_run(output)
        if previous is None and any((output / name).exists() for name in (*FILES, "bundle") if name != "run.json"):
            raise ValueError("refusing to overwrite unmanaged study output files")
        if previous is not None and previous.get("context") != context:
            raise ValueError("study id, ordered properties or module context changed; use a separate output directory")
        try:
            previous_recipes = []
            if previous and _matches(output, previous.get("artifacts", {}).get("recipes")):
                previous_recipes = _read(output / "recipes.json").get("recipes", [])
            supplied = {path: load_recipe_file(path) for path in recipe_paths}
            solutions = set(requested_solutions(
                [entry["recipe"] for entry in previous_recipes]
                + [name for recipes in supplied.values() for name in recipes], inventory_path))
            if previous:
                # The search checkpoint can precede the first recipes.json.
                solutions.update(previous["inputs"].get("solutions", ()))
            solutions = sorted(solutions)
            original = content
            if solutions and original is None:
                original = load_content(content_dir)
            catalogue = fresh_catalogue(original) if solutions else None
            inputs = _inputs(input_paths, content_dir, content, lean_dir, solutions=solutions, catalogue=catalogue)
        except BaseException as exc:
            # Unreadable inputs leave the saved results without current credit.
            if previous is not None:
                _save_run(output, dict(
                    previous, status="interrupted" if isinstance(exc, KeyboardInterrupt) else "failed",
                    error={"type": type(exc).__name__, "message": str(exc)},
                    counts=dict(previous.get("counts", {}), checked_patterns=0),
                    verification={"status": "not-checked"}))
            raise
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

        def check(current, inventory):
            moment = phase("verifying")
            count = verify_inventory(current, inventory, catalogue=catalogue)
            latest = fresh_catalogue(current) if solutions else None
            if _inputs(input_paths, content_dir, content, lean_dir, solutions=solutions, catalogue=latest) != inputs:
                raise ValueError("study inputs changed during verification")
            run["verification"] = {"status": "checked", "method": "SAT and recipe replay"}
            run["counts"]["checked_patterns"] = count
            run["status"] = "checked"
            timings["verification"] = time.monotonic() - moment

        try:
            required = {"candidates", "inventory", "recipes", "search"}
            if (previous and previous.get("input_sha256") == digest and search_steps == 0
                    and previous.get("phase") == "complete" and required <= artifacts.keys()
                    and all(_matches(output, artifacts[key]) for key in required)):
                inventory = _read(output / "inventory.json")
                if len(inventory["rows"]) > limit:
                    raise ValueError("cached candidate count exceeds --limit")
                run["reused"] = True
                run["status"] = "replayed"
                run["search"] = dict(run.get("search", {}), stopped="not-requested", new_evaluations=0)
                if verify:
                    check(original or load_content(content_dir), inventory)
                return finish()

            moment = phase("loading")
            original = original or load_content(content_dir)
            if original.problems:
                raise ValueError(f"content load errors: {original.problems}")
            _validate_spec(spec, original)
            search = ConstructionSearch(with_solution_seeds(original, solutions, catalogue=catalogue))
            run["canonical_input_sha256"] = input_digest(original)
            run["search_fingerprint"] = search.digest
            timings["loading"] = time.monotonic() - moment
            moment = phase("projecting")
            projection_key = json_digest({"canonical": input_digest(search.content),
                                          "context": context, "sources": inputs["source_files"]})
            candidate_stage = stage_cache.get("candidates", {})
            if (candidate_stage.get("key") == projection_key and
                    _matches(output, candidate_stage.get("artifact"))):
                candidate_data = _read(output / "candidates.json")
                patterns = candidate_data["patterns"]
                projection_reused = True
            else:
                patterns = ["".join("1" if b else "0" for b in row)
                            for row in canonical_patterns(search.content, properties, limit, ambient=ambient)]
                candidate_data = {**context, "patterns": patterns,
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

            for entry in previous_recipes:
                for origin in entry.get("origins", ["previous-run"]):
                    request(entry["recipe"], origin)
            for sid in sorted(original.spaces):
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
            for path, recipes in supplied.items():
                for recipe in recipes:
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
            background = tuple((p, True) for p in ambient if p not in properties)
            queries = [background + tuple((p, bit == "1") for p, bit in zip(properties, row))
                       for row in patterns]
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
            if steps_completed:
                checkpoint_search()
            timings["search"] = time.monotonic() - moment

            moment = phase("materializing")
            witnesses = {pattern: [] for pattern in patterns}
            incomplete = {}
            for name in sorted(provenance):
                expression = parse_recipe(name)
                row = evaluate(search.content, expression, ())
                if row.contradictions:
                    raise ValueError(f"contradictory replayed witness: {name}")
                values = study_values(search.content, expression, row, (*properties, *ambient))
                provenance[name]["replayed_input_sha256"] = run["canonical_input_sha256"]
                if any(values.get(p) is False for p in ambient):
                    provenance[name]["outside_ambient"] = True
                    continue
                missing = [p for p in properties if p not in values]
                missing.extend(p for p, _ in background if p not in values)
                if missing:
                    incomplete[name] = missing
                else:
                    pattern = "".join("1" if values[p] else "0" for p in properties)
                    if pattern not in witnesses:
                        raise ValueError(f"witness absent from current canonical candidates: {name}: {pattern}")
                    witnesses[pattern].append(name)
                    provenance[name]["pattern"] = pattern
            inventory = {**context,
                         "candidate_count": len(patterns), "canonical_candidate_count": len(patterns),
                         "verified_patterns": sum(bool(names) for names in witnesses.values()),
                         "verified_named_patterns": sum(any(name in original.spaces for name in names) for names in witnesses.values()),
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
                             "checked_patterns": 0,
                             "unresolved_patterns": len(patterns) - inventory["verified_patterns"],
                             "seed_recipes": len(provenance), "skipped_recipes": len(skipped)}
            timings["materialization"] = time.monotonic() - moment
            run["status"] = "replayed"
            if verify:
                check(original, inventory)
            return finish()
        except BaseException as exc:
            checkpoint_search()
            run["status"] = "interrupted" if isinstance(exc, KeyboardInterrupt) else "failed"
            run["error"] = {"type": type(exc).__name__, "message": str(exc)}
            # A partially written or failed check never carries current success.
            run["counts"]["checked_patterns"] = 0
            run["verification"] = {"status": "not-checked"}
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
    parser.add_argument("--verify", action="store_true", help="check the SAT projection and replay every witness")
    parser.add_argument("--lean-dir", type=Path, default=LEAN_DIR)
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
                        verify=args.verify, lean_dir=args.lean_dir,
                        progress=progress)
        print(json.dumps({key: result[key] for key in
                          ("status", "counts", "reused", "timings", "search")}, ensure_ascii=False))
    except KeyboardInterrupt:
        parser.exit(130, "Interrupted; completed stages and safe search checkpoint retained.\n")
    except (ValueError, KeyError, OSError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
