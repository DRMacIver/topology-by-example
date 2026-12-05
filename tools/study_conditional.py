"""Resume conditional study witnesses under cited, jointly consistent axiom contexts.

Defaults replay existing recipes and named spaces, with zero new expansion. Each
context has its own full-state search cache and witness-only Lean batch. Generated
or SAT-refuted rows are never counted as checked. This tool neither republishes a
study nor rebuilds the unconditional candidate/classification certificate.
"""
from __future__ import annotations

import argparse
from dataclasses import asdict
import hashlib
import json
import math
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'src'))
sys.path.insert(0, str(ROOT / 'tools'))

from study_certificate_bundle import environment_digest
from study_inventory import canonical_patterns
from study_update import _atomic, _artifact, _inputs, _locked, _matches, _read, _safe_paths, _sha, _validate_spec
from topology_by_example.construct import ConstructionSearch, _defer_sigint, fingerprint
from topology_by_example.construction_knowledge import lean_only_content
from topology_by_example.construction_lean import render_witnesses
from topology_by_example.construction_queries import _load_study_inventory, load_recipe_file, parse_recipe
from topology_by_example.content import (
    CONTENT_DIR, Row, _asserted_facts, axiom_closure, consistency_covered,
    established_conditions, evaluate, expr_str, literal_consistency_cited,
    load_content, space_requirements,
)
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.recipe_validation import ConditionalRecipe, validate_recipe
from topology_by_example.sparse_studies import input_digest, json_digest
from topology_by_example.yaml_load import safe_load_yaml

FORMAT = 'topology-by-example.study-conditional.v1'
CONTEXT_FORMAT = FORMAT + '.context'
SOURCE = 'ConditionalWitnesses.lean'


def _save(path, payload):
    payload.pop('checksum', None)
    payload['checksum'] = json_digest(payload)
    _atomic(path, payload)


def _load(path, format):
    if not path.exists():
        return None
    data = _read(path)
    if (not isinstance(data, dict) or data.get('format') != format
            or data.get('checksum') != json_digest({k: v for k, v in data.items() if k != 'checksum'})):
        raise ValueError(f'invalid or tampered conditional manifest: {path}')
    return data


def _managed(directory):
    """Never follow a symlink when reading or replacing managed artifacts."""
    if directory.is_symlink() or any(p.is_symlink() for p in directory.rglob('*')):
        raise ValueError('conditional output contains a symlink')


def consistency_evidence(content, assumptions):
    """Retain the cited base and its checked implication closure, not a boolean."""
    if isinstance(assumptions, str):
        raise ValueError('a context must be a sequence of axiom literals')
    assumptions = tuple(assumptions)
    if any(not isinstance(a, str) or a.removeprefix('~') not in content.axioms for a in assumptions):
        raise ValueError('unknown axiom in context')
    assumptions = tuple(sorted(set(assumptions)))
    if not assumptions:
        raise ValueError('conditional contexts must be nonempty')
    reach = axiom_closure(content, assumptions)
    if any('~' + a in reach for a in reach if not a.startswith('~')):
        raise ValueError('contradictory axiom context')
    if not consistency_covered(content, assumptions):
        raise ValueError('context has no recorded joint relative consistency')
    # Begin with the same closure for every equivalent input, then remove
    # redundant literals in a fixed order. Even mutually implying singleton
    # inputs now select the same binders across separate invocations.
    reduced = set(reach)
    for a in sorted(reach, reverse=True):
        if reduced - {a} and axiom_closure(content, reduced - {a}) == reach:
            reduced.remove(a)
    assumptions = tuple(sorted(reduced))
    for a in reach:
        if content.axioms[a.removeprefix('~')].lean is None:
            raise ValueError(f'axiom lacks a Lean proposition: {a}')
    bases = []
    for a in sorted(content.axioms):
        for literal in (a, '~' + a):
            if literal_consistency_cited(content, literal):
                record = content.axioms[a]
                bases.append((tuple([literal]), 'axiom', {
                    'axiom': a, 'statement': record.consistency,
                    'references': [asdict(r) for r in record.references]}))
    for record in content.consistency:
        if record.references:
            bases.append((tuple(record.axioms), 'joint-record', {
                'references': [asdict(r) for r in record.references], 'note': record.note}))
    for base, kind, evidence in sorted(bases, key=lambda b: (len(b[0]), b[0])):
        closure = axiom_closure(content, base)
        if (set(assumptions) <= closure
                and not any('~' + a in closure for a in closure if not a.startswith('~'))):
            return {'assumptions': list(assumptions), 'closure': sorted(reach),
                    'consistency': {'kind': kind, 'base': list(base), 'closure': sorted(closure),
                                    **evidence,
                                    'scope': 'cited relative consistency with ZFC; not a Lean consistency proof'}}
    raise ValueError('context has no usable cited joint relative consistency record')


def recorded_contexts(content):
    """Existing cited single literals and recorded joints; no speculative unions."""
    contexts = {(a,) for name in content.axioms for a in (name, '~' + name)
                if literal_consistency_cited(content, a)}
    contexts.update(tuple(sorted(r.axioms)) for r in content.consistency)
    for study in content.slices.values():
        if study.sparse:
            contexts.update(tuple(sorted(r.axioms)) for r in study.sparse.conditional_recipes)
    return sorted(contexts)


def _proof_identity(manifest, lean_dir):
    return {'manifest_sha256': json_digest(manifest),
            'environment_sha256': environment_digest(lean_dir),
            'verifier_sha256': _sha(Path(__file__))}


def _valid_proof_evidence(evidence, manifest, output, lean_dir):
    """Read-only evidence validation shared by reuse and unselected contexts."""
    if not isinstance(evidence, dict):
        return False
    hashes = evidence.get('compiled', {})
    return (evidence.get('status') == 'lean-verified'
            and evidence.get('identity') == _proof_identity(manifest, lean_dir)
            and isinstance(hashes, dict) and 'ConditionalWitnesses.olean' in hashes
            and set(hashes) <= {'ConditionalWitnesses.olean' + suffix for suffix in ('', '.private', '.server')}
            and evidence.get('checks') == [{'module': SOURCE, 'returncode': 0}]
            and all(_matches(output, {'path': name, 'sha256': sha}) for name, sha in hashes.items()))


def verify_witnesses(source, manifest, output, *, lean_dir=LEAN_DIR, runner=None):
    """Check only this witness batch, after a no-build dependency freshness check.

    Reuse requires exact source, manifest, environment and compiled-artifact
    hashes. No status label alone is evidence. Failed checks erase old success.
    ``runner`` is solely the subprocess boundary used by synthetic unit tests.
    """
    output, lean_dir = Path(output).resolve(), Path(lean_dir).resolve()
    _managed(output)
    record = output / 'verification.json'
    try:
        if ((output / SOURCE).read_text(encoding='utf-8') != source
                or _read(output / 'manifest.json') != manifest
                or manifest.get('status') != 'generated-unchecked'
                or manifest.get('source_sha256') != hashlib.sha256(source.encode()).hexdigest()):
            raise ValueError('witness source or manifest is stale or tampered')
        runner = runner or subprocess.run
        imports = sorted(set(re.findall(r'^(?:public )?import ([A-Za-z0-9_.]+)$', source, re.M)))
        if imports:
            cmd = ['lake', '--no-build', '--rehash', '--wfail', 'build', *['+' + m + ':olean' for m in imports]]
            ready = runner(cmd, cwd=lean_dir, capture_output=True, text=True, check=False)
            _atomic(output / 'dependencies.verify.log', ready.stdout + ready.stderr)
            if ready.returncode:
                raise ValueError('canonical Lean dependencies are stale or unavailable; prepare the pinned library once (dependencies.verify.log)')
        identity = _proof_identity(manifest, lean_dir)
        if record.exists():
            old = _read(record)
            if _valid_proof_evidence(old, manifest, output, lean_dir):
                return dict(old, reused=True)
        record.unlink(missing_ok=True)
        with tempfile.TemporaryDirectory(prefix='.conditional-check-', dir=output) as scratch:
            scratch = Path(scratch)
            proof = scratch / SOURCE
            proof.write_text(source, encoding='utf-8')
            target = proof.with_suffix('.olean')
            cmd = ['lake', 'env', 'lean', '--error=warning', '-R', str(scratch), '-o', str(target), str(proof)]
            result = runner(cmd, cwd=lean_dir, capture_output=True, text=True, check=False)
            _atomic(output / 'witnesses.verify.log', result.stdout + result.stderr)
            if result.returncode or not target.is_file():
                raise ValueError('Lean witness verification failed; see witnesses.verify.log')
            compiled = {}
            for artifact in sorted(scratch.glob('ConditionalWitnesses.olean*')):
                if artifact.name not in {'ConditionalWitnesses.olean' + suffix for suffix in ('', '.private', '.server')}:
                    continue
                artifact.replace(output / artifact.name)
                compiled[artifact.name] = _sha(output / artifact.name)
        evidence = {'status': 'lean-verified', 'identity': identity, 'compiled': compiled,
                    'checks': [{'module': SOURCE, 'returncode': 0}]}
        _atomic(record, evidence)
        return dict(evidence, reused=False)
    except BaseException:
        record.unlink(missing_ok=True)
        raise


def _recipe_requests(content, properties, recipe_paths, inventory_path, assumptions):
    requests, skipped = {}, []

    def add(recipe, origin):
        name = expr_str(parse_recipe(recipe))
        requests.setdefault(name, set()).add(origin)

    canonical_origin = 'canonical-space:' + input_digest(content)
    for sid in sorted(content.spaces):
        add(sid, canonical_origin)
    if inventory_path:
        loaded = _load_study_inventory(content, inventory_path, assume=assumptions)
        if loaded.properties != tuple(properties):
            raise ValueError('inventory property order differs from the study')
        origin = 'inventory:' + str(inventory_path) + '#sha256=' + _sha(inventory_path)
        for recipe in loaded.recipes:
            add(recipe, origin)
        skipped.extend(loaded.skipped_recipes)
    for path in recipe_paths:
        origin = 'recipe-file:' + str(path) + '#sha256=' + _sha(path)
        for recipe in load_recipe_file(path):
            add(recipe, origin)
    closure = axiom_closure(content, assumptions)
    for study in content.slices.values():
        if study.sparse:
            for entry in study.sparse.conditional_recipes:
                if set(entry.axioms) <= closure:
                    add(entry.recipe, 'sparse-study:' + study.id)
    valid = {}
    for recipe, origins in requests.items():
        try:
            validate_recipe(content, parse_recipe(recipe), assumptions)
        except ConditionalRecipe as exc:
            skipped.append({'recipe': recipe, 'reason': str(exc)})
            continue
        valid[recipe] = origins
    return valid, skipped


def _patterns(content, properties, requests, assumptions, candidates):
    witnesses, partial = {}, {}
    for recipe in sorted(requests):
        row = evaluate(content, parse_recipe(recipe), assumptions)
        if row.contradictions:
            raise ValueError(f'contradictory recipe in context {assumptions}: {recipe}')
        values = {p: d.value for p, d in row.derivations.items() if d.status == 'lean'}
        missing = [p for p in properties if p not in values]
        if missing:
            partial[recipe] = missing
            continue
        pattern = ''.join('1' if values[p] else '0' for p in properties)
        if pattern not in candidates:
            raise ValueError(f'witness is outside canonical candidate projection: {recipe}')
        witnesses.setdefault(pattern, []).append(recipe)
    return witnesses, partial


def _baseline_rows(content, recipes):
    """Index already replayed ZFC rows; the table is private to this invocation."""
    named = {}

    def dependencies(expression, visiting=frozenset()):
        if isinstance(expression, str):
            if expression in named:
                return named[expression]
            if expression in visiting:
                raise ValueError('cyclic baseline recipe dependency')
            space = content.spaces[expression]
            result = {expression}
            for arg in space.args:
                result.update(dependencies(arg, visiting | {expression}))
            named[expression] = frozenset(result)
            return named[expression]
        return frozenset().union(*(dependencies(a, visiting) for a in expression[1]))

    entries = []
    for recipe in sorted(recipes):
        expression = parse_recipe(recipe)
        validate_recipe(content, expression, ())
        name = expr_str(expression)
        kind = True if isinstance(expression, str) else 'expression'
        row = content._rows.get((name, (), kind))
        # No cold evaluation is hidden in preparing this optimization.
        if row is not None and not row.contradictions:
            entries.append((name, kind, dependencies(expression), row))
    return {'content': content, 'fingerprint': fingerprint(content), 'entries': entries}


def _prime_rows(search, baseline):
    """Reuse full ZFC derivations only when every relevant deduction input agrees.

    New guarded rules conservatively disable this optimization. Existing family
    facts, conditions, case identities and transitive named dependencies all
    participate; unknown coordinates are preserved. Proof export still cold
    reconstructs in its own content view with explicit axiom binders.
    """
    started = time.monotonic()
    result = {'eligible_rows': 0, 'primed_rows': 0, 'changed_named_spaces': [], 'status': 'disabled'}
    if baseline is None:
        return dict(result, reason='no replayed ZFC baseline', seconds=time.monotonic() - started)
    source, target = baseline['content'], search.content
    expected = baseline['fingerprint']
    if fingerprint(source) != expected or fingerprint(target) != expected:
        return dict(result, reason='recorded inputs or evaluator fingerprint differ', seconds=time.monotonic() - started)
    enabled = [t.id for t in target.theorems.values()
               if t.kind in {'implication', 'transfer', 'characterisation'} and t.axioms
               and set(t.axioms) <= set(search.assume)]
    if enabled:
        return dict(result, reason='newly enabled guarded rules', rules=enabled, seconds=time.monotonic() - started)
    names = set().union(*(dependencies for _, _, dependencies, _ in baseline['entries']))
    changed = {sid for sid in names
        if space_requirements(source, sid)
        or _asserted_facts(source.spaces[sid], (), source) != _asserted_facts(target.spaces[sid], search.assume, target)
        or established_conditions(source, sid) != established_conditions(target, sid)}
    for name, kind, dependencies, row in baseline['entries']:
        if dependencies & changed:
            continue
        result['eligible_rows'] += 1
        key = (name, search.assume, kind)
        if key not in target._rows:
            # Derivation values are frozen dataclasses; mutable row containers
            # remain private to the destination, including contradiction lists.
            target._rows[key] = Row(row.subject, dict(row.derivations), list(row.contradictions))
            result['primed_rows'] += 1
    return dict(result, status='primed', changed_named_spaces=sorted(changed), seconds=time.monotonic() - started)


def _priority_jobs(search, properties, baseline_patterns):
    """A finite prefix using newly available required-axiom named spaces.

    This does not claim exhaustive coverage of spaces with changed guarded facts.
    Sums are tried first; both binary orientations remain separate evaluations.
    Complete ingredients with a new study pattern precede known-pattern ones.
    """
    available = []
    for sid in sorted(search.content.spaces):
        try:
            validate_recipe(search.content, sid, search.assume)
        except ConditionalRecipe:
            continue
        available.append(sid)
    ingredients = [sid for sid in available if space_requirements(search.content, sid)]

    def rank(sid):
        row = evaluate(search.content, sid, search.assume)
        values = {p: d.value for p, d in row.derivations.items() if d.status == 'lean'}
        if all(p in values for p in properties):
            pattern = ''.join('1' if values[p] else '0' for p in properties)
            return (0 if pattern not in baseline_patterns else 2, sid)
        return (1, sid)

    ingredients.sort(key=rank)
    jobs = {}
    for op in sorted(search.operators, key=lambda op: (op != 'sum', op)):
        arity = search.content.operators[op].arity
        for ingredient in ingredients:
            if arity == 1:
                jobs.setdefault(expr_str((op, (ingredient,))), None)
            else:
                for reverse in (False, True):
                    for partner in available:
                        args = (partner, ingredient) if reverse else (ingredient, partner)
                        jobs.setdefault(expr_str((op, args)), None)
    return list(jobs), ingredients


def _priority_state(search, properties, baseline, directory):
    jobs, ingredients = _priority_jobs(search, properties, baseline)
    key = json_digest({'search_fingerprint': search.digest, 'assumptions': search.assume,
                       'properties': properties, 'baseline': sorted(baseline), 'jobs': jobs,
                       'algorithm_sha256': _sha(Path(__file__))})
    previous = _load(directory / 'priority.json', FORMAT + '.priority')
    state = {'format': FORMAT + '.priority', 'key': key, 'cursor': 0, 'evaluations': 0,
             'skipped_known': 0, 'recipes': [], 'ingredients': ingredients, 'job_count': len(jobs)}
    if previous and previous.get('key') == key:
        if (type(previous.get('cursor')) is not int or not 0 <= previous['cursor'] <= len(jobs)
                or type(previous.get('evaluations')) is not int or previous['evaluations'] < 0
                or type(previous.get('skipped_known')) is not int or previous['skipped_known'] < 0
                or previous['evaluations'] + previous['skipped_known'] != previous['cursor']
                or previous.get('ingredients') != ingredients or previous.get('job_count') != len(jobs)
                or not isinstance(previous.get('recipes'), list)
                or len(previous['recipes']) != previous['evaluations']
                or len(set(previous['recipes'])) != len(previous['recipes'])
                or not set(previous['recipes']) <= set(jobs[:previous['cursor']])):
            raise ValueError('invalid priority checkpoint')
        state = previous
    return jobs, state


def _advance_priority(search, requests, jobs, state, *, max_evaluations, max_states, seconds):
    started, used = time.monotonic(), 0
    stopped = 'priority_exhausted'
    while state['cursor'] < len(jobs):
        if used >= max_evaluations:
            stopped = 'evaluation_limit'
            break
        if time.monotonic() - started >= seconds:
            stopped = 'time_limit'
            break
        if len(search.antichain.active) >= max_states:
            stopped = 'state_limit'
            break
        recipe = jobs[state['cursor']]
        # Keep admission, recipe provenance and cursor in one interrupt boundary.
        # Checkpoints save search state before this cursor, so recovery may repeat
        # a last attempt but cannot skip an unrecorded construction.
        with _defer_sigint():
            if recipe in requests:
                state['skipped_known'] += 1
            else:
                search.add_seed(recipe)
                requests.setdefault(recipe, set()).add('conditional-priority:' + state['key'])
                state['recipes'].append(recipe)
                state['evaluations'] += 1
                used += 1
            state['cursor'] += 1
    return {'stopped': stopped, 'evaluations': used, 'seconds': time.monotonic() - started}


def _cached_context(directory, run, context, properties, candidates, baseline):
    """Bind reusable counts to the exact generated queries, never a status label."""
    required = {'search': 'search.json', 'recipes': 'recipes.json', 'inventory': 'inventory.json'}
    if run.get('generated_patterns'):
        required.update(source=SOURCE, manifest='manifest.json')
    artifacts = run.get('artifacts', {})
    if any(artifacts.get(key, {}).get('path') != path for key, path in required.items()):
        raise ValueError('cached context lacks required artifacts')
    search = _read(directory / 'search.json')
    recipes = _read(directory / 'recipes.json')
    inventory = _read(directory / 'inventory.json')
    if (search.get('assume') != context['closure']
            or recipes.get('assumptions') != context['assumptions']
            or inventory.get('assumptions') != context['assumptions']
            or inventory.get('properties') != properties
            or recipes.get('input_sha256') != run['input_sha256']
            or inventory.get('input_sha256') != run['input_sha256']):
        raise ValueError('mixed cached context or recipe provenance')
    expected = sorted(set(inventory['witnesses']) - baseline)
    if (set(expected) - set(candidates) or inventory.get('additional_patterns') != expected
            or run.get('discovered_patterns') != expected or run.get('generated_patterns') != expected):
        raise ValueError('cached context counts disagree with witness inventory')
    if expected:
        manifest = _read(directory / 'manifest.json')
        if (manifest.get('status') != 'generated-unchecked'
                or manifest.get('study_context') != context or manifest.get('assumptions') != context['assumptions']
                or manifest.get('assumption_closure') != context['closure']
                or manifest.get('properties') != properties or manifest.get('patterns') != expected
                or manifest.get('source_sha256') != artifacts['source']['sha256']):
            raise ValueError('cached proof manifest has a different context or row table')
        entries = manifest.get('witnesses', [])
        if len(entries) != len(expected):
            raise ValueError('cached proof does not contain every reported witness')
        for pattern, entry in zip(expected, entries):
            assignment = [[prop, bit == '1'] for prop, bit in zip(properties, pattern)]
            if (entry.get('query_index') != candidates.index(pattern) or entry.get('assignment') != assignment
                    or entry.get('recipe') not in inventory['witnesses'][pattern]):
                raise ValueError('cached proof query differs from reported pattern')


def _context_id(context):
    # New implications change this semantic identity. Their old contexts remain
    # visible in the ledger while a fresh agenda uses the new closure.
    return 'context-' + json_digest({k: context[k] for k in ('assumptions', 'closure')})[:20]


def _context_key(inputs, context, candidates, baseline):
    return json_digest({'inputs': inputs, 'context': context,
                        'candidates': candidates, 'baseline': sorted(baseline)})


def _retained_context(output, cid, previous, content, properties, candidates, baseline, inputs, lean_dir):
    """Expose unselected history and count only independently current evidence.

    This path never expands, renders or invokes Lean. It validates the same exact
    proof artifacts as the read-only ZFC baseline validator. Old or damaged
    records remain visible with no current checked-row credit.
    """
    entry = dict(previous, selected=False, status='historical', evidence_state='stale',
        recorded_status=previous.get('recorded_status', previous.get('status')),
        historical_patterns={
            'checked': previous.get('checked_patterns') or previous.get('historical_patterns', {}).get('checked', []),
            'discovered': previous.get('discovered_patterns') or previous.get('historical_patterns', {}).get('discovered', [])},
        checked_patterns=[], discovered_patterns=[], generated_patterns=[], refuted_unverified_patterns=[])
    try:
        if (not re.fullmatch(r'context-[a-f0-9]{20}', cid)
                or previous.get('path') != cid + '/run.json'
                or not _matches(output, {'path': previous['path'], 'sha256': previous.get('sha256')})):
            raise ValueError('historical context manifest is missing or tampered')
        directory = output / cid
        saved = _load(directory / 'run.json', CONTEXT_FORMAT)
        if saved is None:
            raise ValueError('historical context manifest is missing')
        if any(not _matches(directory, a) for a in saved.get('artifacts', {}).values()):
            raise ValueError('historical context artifact is missing or tampered')
        try:
            current_context = consistency_evidence(content, saved['context']['assumptions'])
        except ValueError as exc:
            entry['reason'] = 'context is no longer supported: ' + str(exc)
            return entry
        if (current_context != saved['context']
                or saved.get('input_sha256') != _context_key(inputs, current_context, candidates, baseline)):
            entry['reason'] = 'context closure, cited evidence or study inputs changed; select this context to refresh'
            return entry
        if saved.get('phase') != 'complete' or saved.get('status') not in {
                'generated-unchecked', 'lean-verified', 'no-additional-witnesses'}:
            entry['reason'] = 'context has no completed current checkpoint'
            return entry
        _cached_context(directory, saved, current_context, properties, candidates, baseline)
        entry.update(status='generated-unchecked' if saved['generated_patterns'] else 'no-additional-witnesses',
            recorded_status=saved['status'], evidence_state='current-unchecked',
            assumptions=current_context['assumptions'], closure=current_context['closure'],
            discovered_patterns=saved['discovered_patterns'], generated_patterns=saved['generated_patterns'],
            refuted_unverified_patterns=saved['refuted_unverified_patterns'])
        entry.pop('reason', None)
        proof = saved.get('artifacts', {}).get('verification')
        if proof and proof.get('path') == 'verification.json' and saved['generated_patterns']:
            evidence = _read(directory / 'verification.json')
            manifest = _read(directory / 'manifest.json')
            if _valid_proof_evidence(evidence, manifest, directory, lean_dir):
                entry.update(status='lean-verified', evidence_state='current-checked',
                             checked_patterns=saved['generated_patterns'])
            else:
                entry.update(status='historical', evidence_state='stale', reason='compiled witness evidence is stale or tampered')
        return entry
    except (ValueError, OSError, TypeError, KeyError) as exc:
        entry.update(status='historical', evidence_state='invalid', reason=str(exc), checked_patterns=[],
                     discovered_patterns=[], generated_patterns=[], refuted_unverified_patterns=[])
        return entry


def _context_run(content, properties, candidates, baseline, context, directory, inputs,
                 recipe_paths, inventory_path, *, search_steps, max_evaluations, max_states,
                 seconds, verify, lean_dir, progress, baseline_rows=None):
    directory.mkdir(parents=True, exist_ok=True)
    _managed(directory)
    previous = _load(directory / 'run.json', CONTEXT_FORMAT)
    if previous is None and any(directory.iterdir()):
        raise ValueError('refusing to overwrite unmanaged context output')
    if previous and any(previous.get('context', {}).get(k) != context[k] for k in ('assumptions', 'closure')):
        raise ValueError('mixed conditional context artifacts')
    if previous and any(not _matches(directory, a) for a in previous.get('artifacts', {}).values()):
        raise ValueError('context artifact is missing or tampered')
    key = _context_key(inputs, context, candidates, baseline)
    run = {'format': CONTEXT_FORMAT, 'context': context, 'input_sha256': key,
           'status': 'running', 'phase': 'replaying', 'checked_patterns': [], 'artifacts': {}}
    assumptions = tuple(context['assumptions'])
    search = None
    priority = None
    jobs = []
    checkpointable = False
    started = time.monotonic()

    def checkpoint():
        if search is not None and checkpointable:
            search.save(directory / 'search.json')
            run['artifacts']['search'] = _artifact(directory, 'search.json')
            if priority is not None:
                _save(directory / 'priority.json', priority)
                run['artifacts']['priority'] = _artifact(directory, 'priority.json')
        _save(directory / 'run.json', run)

    try:
        unchanged = (previous and previous.get('input_sha256') == key and previous.get('phase') == 'complete'
                     and previous.get('status') in {'generated-unchecked', 'lean-verified', 'no-additional-witnesses'})
        if unchanged:
            _cached_context(directory, previous, context, properties, candidates, baseline)
        if unchanged and search_steps == 0:
            run = dict(previous, status='generated-unchecked', checked_patterns=[], reused=True)
            run['verification'] = {'status': 'not-requested'}
            if not run['generated_patterns']:
                run['status'] = 'no-additional-witnesses'
            elif verify:
                run['verification'] = verify_witnesses((directory / SOURCE).read_text(encoding='utf-8'),
                    _read(directory / 'manifest.json'), directory, lean_dir=lean_dir)
                run['checked_patterns'] = list(run['generated_patterns'])
                run['status'] = 'lean-verified'
                run['artifacts']['verification'] = _artifact(directory, 'verification.json')
            run['search'] = dict(run['search'], new_evaluations=0, stopped='not-requested')
            run['seconds'] = time.monotonic() - started
            _save(directory / 'run.json', run)
            return run
        _save(directory / 'run.json', run)
        phase_started = time.monotonic()
        search = ConstructionSearch(content, assume=assumptions)
        run['timings'] = {'search_initialization': time.monotonic() - phase_started}
        run['priming'] = _prime_rows(search, baseline_rows)
        phase_started = time.monotonic()
        requests, skipped = _recipe_requests(search.content, properties, recipe_paths, inventory_path, assumptions)
        run['timings']['recipe_requests'] = time.monotonic() - phase_started
        if previous and (directory / 'recipes.json').exists():
            saved = _read(directory / 'recipes.json')
            if saved.get('assumptions') != list(assumptions):
                raise ValueError('mixed recipe provenance context')
            for entry in saved['recipes']:
                recipe = entry['recipe']
                try:
                    validate_recipe(search.content, parse_recipe(recipe), assumptions)
                except (ValueError, KeyError) as exc:
                    skipped.append({'recipe': recipe, 'reason': str(exc), 'origin': 'previous-context'})
                    continue
                requests.setdefault(recipe, set()).update(entry['origins'])
        if (directory / 'search.json').exists():
            cached = _read(directory / 'search.json')
            changed_operators = cached.get('operators') != list(search.operators)
            run['restoration'] = search.restore(directory / 'search.json',
                refresh=cached.get('fingerprint') != search.digest or changed_operators,
                **({'allow_operator_change': True} if changed_operators else {}))
        if search_steps or (directory / 'priority.json').exists():
            jobs, priority = _priority_state(search, properties, baseline, directory)
            for recipe in priority['recipes']:
                validate_recipe(search.content, parse_recipe(recipe), assumptions)
                requests.setdefault(recipe, set()).add('conditional-priority:' + priority['key'])
        checkpointable = True
        phase_started = time.monotonic()
        for recipe in requests:
            search.add_seed(recipe)
        run['timings']['seed_admission'] = time.monotonic() - phase_started
        queries = [tuple(zip(properties, (b == '1' for b in row))) for row in candidates if row not in baseline]
        before = search.evaluations + (priority['evaluations'] if priority is not None else 0)
        stopped = 'not-requested'
        run['phase'] = 'searching'
        checkpoint()
        phase_started = time.monotonic()
        priority_seconds = 0.0
        for _ in range(search_steps):
            if not queries:
                break
            step_started = time.monotonic()
            preferred = _advance_priority(search, requests, jobs, priority,
                max_evaluations=max_evaluations // 2, max_states=max_states, seconds=seconds / 2)
            priority_seconds += preferred['seconds']
            # The finite priority prefix shares, rather than adds to, the step's
            # existing caps. A one-evaluation budget goes entirely to fair search.
            remaining = max(0.0, seconds - (time.monotonic() - step_started))
            stopped = search.advance(max_evaluations=max_evaluations - preferred['evaluations'], max_states=max_states,
                seconds=remaining, queries=queries, stop_when_found=True, progress=progress)
            checkpoint()
            if stopped in {'queries_answered', 'exhausted'}:
                break
        for node in search.active_nodes():
            requests.setdefault(node.text, set()).add('construction-search:' + search.digest)
        priority_evaluations = priority['evaluations'] if priority is not None else 0
        run['search'] = dict(search.statistics(), fair_evaluations=search.evaluations,
            priority_evaluations=priority_evaluations, evaluations=search.evaluations + priority_evaluations,
            new_evaluations=search.evaluations + priority_evaluations - before, stopped=stopped)
        run['timings']['search'] = time.monotonic() - phase_started
        run['timings']['priority_search'] = priority_seconds
        run['priority'] = {'scope': 'finite newly available required-axiom named-space prefix; fair search gets remaining budget',
            'ingredients': priority['ingredients'] if priority is not None else [],
            'cursor': priority['cursor'] if priority is not None else 0,
            'job_count': len(jobs), 'evaluations': priority_evaluations}
        run['phase'] = 'materializing'
        checkpoint()
        phase_started = time.monotonic()
        witnesses, partial = _patterns(search.content, properties, requests, assumptions, candidates)
        extra = sorted(set(witnesses) - baseline)
        refuted = []
        for index, pattern in enumerate(candidates):
            if pattern in baseline:
                continue
            assignment = tuple(zip(properties, (b == '1' for b in pattern)))
            refutation = search.refutations.refute(assignment)
            if refutation:
                if pattern in witnesses:
                    raise ValueError('conditional theory refutes a replayed witness')
                refuted.append({'pattern': pattern, 'query_index': index,
                    'assignment': [list(pair) for pair in assignment], 'assumptions': list(assumptions),
                    'status': 'sat-refuted-unverified', 'refutation': refutation})
        provenance = {'assumptions': list(assumptions), 'input_sha256': key,
            'recipes': [{'recipe': r, 'origins': sorted(o)} for r, o in sorted(requests.items())], 'skipped': skipped}
        inventory = {'properties': properties, 'assumptions': list(assumptions), 'input_sha256': key,
            'witnesses': witnesses, 'additional_patterns': extra, 'incomplete_witnesses': partial,
            'refutations': refuted, 'evidence': 'canonical replay only; compilation evidence is in run.json'}
        _atomic(directory / 'recipes.json', provenance)
        _atomic(directory / 'inventory.json', inventory)
        run['timings']['materialization'] = time.monotonic() - phase_started
        run['artifacts'].update({name: _artifact(directory, name + '.json') for name in ('recipes', 'inventory')})
        run.update(discovered_patterns=extra, generated_patterns=[], refuted_unverified_patterns=[r['pattern'] for r in refuted],
                   verification={'status': 'not-requested'}, reused=False)
        # Persist recipes before proof generation, so interruption never loses them.
        run['phase'] = 'generating'
        checkpoint()
        if extra:
            phase_started = time.monotonic()
            entries = [{'query_index': candidates.index(pattern),
                        'recipe': min(witnesses[pattern], key=lambda r: (len(r), r)),
                        'assignment': list(zip(properties, (b == '1' for b in pattern)))} for pattern in extra]
            source, manifest = render_witnesses(content, entries, assume=assumptions)
            manifest.update(study_context=context, properties=properties, patterns=extra,
                            canonical_input_sha256=input_digest(content),
                            refutations='unsupported; SAT cores are not Lean evidence')
            _atomic(directory / SOURCE, source)
            _atomic(directory / 'manifest.json', manifest)
            run['artifacts'].update(source=_artifact(directory, SOURCE), manifest=_artifact(directory, 'manifest.json'))
            run['generated_patterns'] = extra
            run['timings']['proof_generation'] = time.monotonic() - phase_started
            run['status'] = 'generated-unchecked'
            if verify:
                run['phase'] = 'verifying'
                checkpoint()
                run['verification'] = verify_witnesses(source, manifest, directory, lean_dir=lean_dir)
                run['checked_patterns'] = extra
                run['status'] = 'lean-verified'
                run['artifacts']['verification'] = _artifact(directory, 'verification.json')
        else:
            # An old successful batch is no longer current if all its rows vanish.
            for name in (SOURCE, 'manifest.json', 'verification.json'):
                (directory / name).unlink(missing_ok=True)
            run['status'] = 'no-additional-witnesses'
        run['phase'] = 'complete'
        run['seconds'] = time.monotonic() - started
        checkpoint()
        return run
    except BaseException as exc:
        run.update(status='interrupted' if isinstance(exc, KeyboardInterrupt) else 'failed',
                   checked_patterns=[], verification={'status': 'failed'}, error=str(exc) or type(exc).__name__)
        run['artifacts'].pop('verification', None)
        (directory / 'verification.json').unlink(missing_ok=True)
        checkpoint()
        raise
    finally:
        if search is not None:
            search.close()


def update(spec_path, output_dir, *, assumptions=None, inventory_path=None, recipes_file=None,
           zfc_run=None, content=None, content_dir=CONTENT_DIR, lean_dir=LEAN_DIR,
           search_steps=0, max_evaluations=10000, max_states=20000, seconds=10.0,
           limit=10000, verify=False, progress=None):
    """Run separate explicit contexts; ``assumptions=None`` selects recorded ones.

    A supplied ``zfc_run`` must be a current saved study_update run. Its existing
    checked evidence is validated read-only, never rebuilt. Without it, ZFC recipes
    provide a *replayed* baseline only and the checked ZFC count remains zero.
    Additional conditional rows are relative to that baseline; their checked union
    counts each row once, preserving every context's proof and consistency record.
    Narrow selections retain prior contexts. Their exact current compiled evidence
    is validated read-only; stale contexts remain visible without checked credit.
    """
    if (type(search_steps) is not int or search_steps < 0 or type(max_evaluations) is not int or max_evaluations < 0
            or type(max_states) is not int or max_states < 1 or type(limit) is not int or limit < 1
            or not math.isfinite(seconds) or seconds < 0):
        raise ValueError('invalid explicit search budgets')
    spec_path, lean_dir = Path(spec_path).resolve(), Path(lean_dir).resolve()
    spec = safe_load_yaml(spec_path.read_text(encoding='utf-8'))
    _validate_spec(spec)
    content_dir = Path(content.root if content is not None else content_dir).resolve()
    original = content if content is not None else load_content(content_dir)
    if original.problems:
        raise ValueError(f'content load errors: {original.problems}')
    _validate_spec(spec, original)
    properties = spec['properties']
    view = lean_only_content(original)
    supplied_contexts = recorded_contexts(view) if assumptions is None else assumptions
    contexts_by_closure = {}
    context_sources = {}
    for a in supplied_contexts:
        a = tuple(a) if not isinstance(a, str) else a
        evidence = consistency_evidence(view, a)
        key = tuple(evidence['closure'])
        context_sources.setdefault(key, []).append(sorted(set(a)))
        old = contexts_by_closure.get(key)
        if old is None or (len(evidence['assumptions']), evidence['assumptions']) < (len(old['assumptions']), old['assumptions']):
            contexts_by_closure[key] = evidence
    contexts = sorted(contexts_by_closure.values(), key=lambda c: c['assumptions'])
    inventory_path = Path(inventory_path).resolve() if inventory_path else None
    recipe_paths = [p.resolve() for p in [
        *([spec_path.parent / spec['witness_file']] if spec.get('witness_file') else []),
        *([Path(recipes_file)] if recipes_file else [])]]
    input_paths = [spec_path, *recipe_paths, *([inventory_path] if inventory_path else [])]
    if zfc_run:
        zfc_run = Path(zfc_run).resolve()
        input_paths.append(zfc_run / 'run.json')
    output = _safe_paths(Path(output_dir), input_paths, content_dir, lean_dir)
    if zfc_run and output.is_relative_to(zfc_run):
        raise ValueError('conditional output must be separate from the ZFC run')
    _managed(output)
    identity = {'study': spec['id'], 'properties': properties}
    with _locked(output):
        previous = _load(output / 'run.json', FORMAT)
        if previous is None and any(p.name != '.lock' for p in output.iterdir()):
            raise ValueError('refusing to overwrite unmanaged conditional output')
        if previous and previous.get('context') != identity:
            raise ValueError('study or ordered properties changed; use a separate output directory')
        inputs = _inputs(input_paths, content_dir, content, lean_dir)
        inputs['conditional_runner_sha256'] = _sha(Path(__file__))
        inputs['canonical_input_sha256'] = input_digest(original)
        candidates = [''.join('1' if b else '0' for b in row) for row in canonical_patterns(view, properties, limit)]
        requests, _ = _recipe_requests(view, properties, recipe_paths, inventory_path, ())
        baseline, _ = _patterns(view, properties, requests, (), candidates)
        checked_zfc = set()
        zfc_evidence = None
        if zfc_run:
            from study_opportunities import _read_lock, _validated_run
            with _read_lock(zfc_run):
                saved, inv, provenance = _validated_run(zfc_run, content=content, lean_dir=lean_dir)
                if saved['context']['study'] != spec['id'] or saved['context']['properties'] != properties:
                    raise ValueError('ZFC run has a different study context')
                if [r['pattern'] for r in inv['rows']] != candidates:
                    raise ValueError('ZFC run candidate projection differs')
                for entry in provenance['recipes']:
                    requests.setdefault(entry['recipe'], set()).update(entry['origins'])
                baseline, _ = _patterns(view, properties, requests, (), candidates)
                if saved['status'] == 'lean-verified':
                    checked_zfc = {r['pattern'] for r in inv['rows'] if r['verified_witnesses']}
                zfc_evidence = {'path': str(zfc_run), 'sha256': _sha(zfc_run / 'run.json'),
                                'status': saved['status'], 'checked_patterns': sorted(checked_zfc)}
            # Replay the same richer recipe set in every conditional context.
            inventory_path = zfc_run / 'inventory.json' if inventory_path is None else inventory_path
            # Multiple input inventories are combined as recipe seeds, preserving origin.
            seed_path = output / 'zfc-recipes.txt'
            _atomic(seed_path, '\n'.join(sorted(requests)) + '\n')
            recipe_paths.append(seed_path)
        baseline_rows = _baseline_rows(view, requests)
        selected = {_context_id(context) for context in contexts}
        retained = {}
        if previous:
            for cid, item in previous.get('contexts', {}).items():
                retained[cid] = _retained_context(output, cid, item, view, properties,
                    candidates, set(baseline), inputs, lean_dir)
                retained[cid]['selected'] = cid in selected
                retained[cid]['pending'] = cid in selected
            for sources in previous.get('context_sources', []):
                context_sources.setdefault(tuple(sources['closure']), []).extend(sources['requested_contexts'])
        run = {'format': FORMAT, 'context': identity, 'inputs': inputs, 'status': 'running',
               'candidate_patterns': candidates, 'zfc_replayed_patterns': sorted(baseline),
               'zfc_checked_patterns': sorted(checked_zfc), 'zfc_evidence': zfc_evidence,
               'contexts': retained, 'selected_contexts': sorted(selected), 'context_sources': [
                   {'closure': list(k), 'requested_contexts': sorted({tuple(a) for a in sources})}
                   for k, sources in sorted(context_sources.items())],
               'checked_conditional_patterns': [], 'checked_resolved_patterns': sorted(checked_zfc),
               'publication': 'not-managed', 'independence': [], 'conditional_refutations': [],
               'refutation_export': {'status': 'unsupported',
                   'input': 'Each context inventory.json refutations entry: query_index, ordered assignment, assumptions, SAT core',
                   'required_output': 'Lean proof of assumptions -> forall (X : Type) [TopologicalSpace X], not (signed-property conjunction), with standard-axiom checks and exact compiled evidence',
                   'policy': 'SAT cores do not resolve rows; one checked direction does not establish independence'}}
        def summarize():
            checked = {p for item in run['contexts'].values() for p in item['checked_patterns']}
            discovered = {p for item in run['contexts'].values() for p in item['discovered_patterns']}
            selected_checked = {p for item in run['contexts'].values() if item['selected'] for p in item['checked_patterns']}
            retained_checked = {p for item in run['contexts'].values() if not item['selected'] for p in item['checked_patterns']}
            run['checked_conditional_patterns'] = sorted(checked)
            run['selected_checked_conditional_patterns'] = sorted(selected_checked)
            run['retained_checked_conditional_patterns'] = sorted(retained_checked)
            run['checked_resolved_patterns'] = sorted(checked_zfc | checked)
            run['counts'] = {'candidate_patterns': len(candidates), 'zfc_replayed_patterns': len(baseline),
                'zfc_checked_patterns': len(checked_zfc), 'additional_discovered_patterns': len(discovered),
                'additional_checked_patterns': len(checked), 'checked_resolved_patterns': len(checked_zfc | checked),
                'selected_additional_checked_patterns': len(selected_checked),
                'retained_additional_checked_patterns': len(retained_checked),
                'without_checked_resolution': len(set(candidates) - checked_zfc - checked),
                'conditional_refutations_checked': 0, 'independence_checked': 0}
            run['outcomes'] = [{'pattern': p,
                'status': 'zfc-witness' if p in checked_zfc else 'conditional-witness' if p in checked else 'unresolved',
                'contexts': [cid for cid, item in run['contexts'].items() if p in item['checked_patterns']]}
                for p in candidates]

        summarize()
        _save(output / 'run.json', run)
        try:
            for context in contexts:
                cid = _context_id(context)
                if progress:
                    progress({'context': context['assumptions'], 'phase': 'starting'})
                # Until its turn begins, a selected context is untouched and its
                # exact prior evidence remains available. Clear only this entry
                # before mutation, so interruption cannot erase later contexts.
                if cid in run['contexts']:
                    prior = run['contexts'][cid]
                    prior['historical_patterns'] = {
                        'checked': prior['checked_patterns'] or prior.get('historical_patterns', {}).get('checked', []),
                        'discovered': prior['discovered_patterns'] or prior.get('historical_patterns', {}).get('discovered', [])}
                    prior.update(status='running', evidence_state='refreshing', pending=False,
                                 checked_patterns=[], discovered_patterns=[], generated_patterns=[],
                                 refuted_unverified_patterns=[])
                    summarize()
                    _save(output / 'run.json', run)
                result = _context_run(original, properties, candidates, set(baseline), context,
                    output / cid, inputs, recipe_paths, inventory_path, search_steps=search_steps,
                    max_evaluations=max_evaluations, max_states=max_states, seconds=seconds,
                    verify=verify, lean_dir=lean_dir, progress=progress, baseline_rows=baseline_rows)
                run['contexts'][cid] = {'path': cid + '/run.json', 'sha256': _sha(output / cid / 'run.json'),
                    'assumptions': context['assumptions'], 'closure': context['closure'],
                    'status': result['status'], 'selected': True, 'pending': False,
                    'evidence_state': 'current-checked' if result['status'] == 'lean-verified' else 'current-unchecked',
                    'discovered_patterns': result['discovered_patterns'], 'generated_patterns': result['generated_patterns'],
                    'checked_patterns': result['checked_patterns'], 'refuted_unverified_patterns': result['refuted_unverified_patterns']}
                summarize()
                _save(output / 'run.json', run)
            run['status'] = 'complete'
            _save(output / 'run.json', run)
            return run
        except BaseException as exc:
            run['status'] = 'interrupted' if isinstance(exc, KeyboardInterrupt) else 'failed'
            run['error'] = str(exc) or type(exc).__name__
            _save(output / 'run.json', run)
            raise


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--spec', required=True, type=Path)
    parser.add_argument('--output-dir', required=True, type=Path)
    parser.add_argument('--assume', action='append', help='one comma-separated context; repeat for separate contexts (default: recorded contexts)')
    parser.add_argument('--inventory', type=Path)
    parser.add_argument('--recipes-file', type=Path)
    parser.add_argument('--zfc-run', type=Path, help='current completed study_update directory; validate existing evidence without compiling it')
    parser.add_argument('--search-steps', type=int, default=0)
    parser.add_argument('--max-evaluations', type=int, default=10000)
    parser.add_argument('--max-states', type=int, default=20000)
    parser.add_argument('--seconds', type=float, default=10.0)
    parser.add_argument('--limit', type=int, default=10000)
    parser.add_argument('--verify', action='store_true')
    parser.add_argument('--progress', action='store_true')
    args = parser.parse_args(argv)
    try:
        result = update(args.spec, args.output_dir,
            assumptions=[tuple(a.strip() for a in text.split(',')) for text in args.assume] if args.assume else None,
            inventory_path=args.inventory, recipes_file=args.recipes_file, zfc_run=args.zfc_run,
            search_steps=args.search_steps, max_evaluations=args.max_evaluations,
            max_states=args.max_states, seconds=args.seconds, limit=args.limit, verify=args.verify,
            progress=(lambda event: print(json.dumps(event), file=sys.stderr, flush=True)) if args.progress else None)
    except (ValueError, OSError) as exc:
        parser.error(str(exc))
    print(json.dumps({'status': result['status'], 'counts': result.get('counts', {}),
                      'run': str(args.output_dir / 'run.json')}, indent=2))


if __name__ == '__main__':
    main()
