"""Extract candidate implications and check their exact applications in Lean.

The textual index proposes matches. The compiled interface and the generated
proof of the full canonical statement determine what is usable by discovery.
"""
from __future__ import annotations

from collections import defaultdict, deque
from concurrent.futures import ThreadPoolExecutor
from contextlib import closing
from dataclasses import asdict, dataclass
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
import threading

from . import REPO_ROOT
from .content import Value, space_requirements, space_row
from .content_lean import _lit
from .discovery import digest
from .frontier import Theory
from .lean_index import LeanIndex, harvest_implications
from .reconstruction import Rule, catalogue_targets, opposite, solution_module
from .open_problems import DEFAULT_CATALOGUE_PATH
from .relational import implications

LEAN = REPO_ROOT / 'lean'
LEAN_LIB_DIR = LEAN / '.lake/build/lib/lean'
_ORIG_SUBPROCESS_RUN = subprocess.run
_ERROR_LINE_RE = re.compile(r':(\d+):\d+:\s*error(?:\([^)]*\))?:')
_PROOF_ERR_RE = re.compile(r'Discovery\.Proof(\d+)\.')
# Scratch certificates spanning the whole catalogue need both independent roots.
CATALOGUE_IMPORTS = ('TopologyByExample', 'TopologyByExample.OpenProblems')
CARDINALS = 'TopologyByExample.Cardinals.Inequalities'
BRIDGES = dict(card='countable', density='separable', weight='second-countable',
               character='first-countable', cellularity='countable-chain-condition',
               tightness='countable-tightness', lindelofDegree='lindelof',
               hereditaryDensity='hereditarily-separable', hereditaryLindelof='hereditarily-lindelof',
               extent='countable-extent')
CARDINAL_MODULES = (CARDINALS, 'TopologyByExample.Cardinals.CountableExtent')
BOUNDS = dict(card='cardinality-at-most-c', weight='weight-at-most-c')


GUARDS = {'T0Space': 't0', 'T1Space': 't1', 'T2Space': 't2', 'RegularSpace': 'regular'}
_CARD_HEADER = (r'^theorem (\w+) \(X : Type u\) \[TopologicalSpace X\]\s*'
                r'(?:\[(T[012]Space|RegularSpace) X\]\s*)?:\s+')
_OPEN = 'open TopologyByExample.Cardinals in '


def _countable_bound(name, arg):
    if name == 'hereditaryDensity':
        arg += '.out'
    if name == 'hereditaryLindelof':
        arg = '(fun S ↦ isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof S))'
    return f'({name}_eq_aleph0_iff.mpr {arg}).le'


def _countable_result(name, term):
    proof = f'{name}_eq_aleph0_iff.mp (le_antisymm {term} (aleph0_le_{name} X))'
    if name == 'hereditaryDensity':
        return f'⟨{proof}⟩'
    if name == 'hereditaryLindelof':
        return ('HereditarilyLindelofSpace.of_forall_isOpen fun S _ ↦ '
                f'isLindelof_iff_lindelofSpace.mpr (({proof}) S)')
    return proof


def _nonlinear_bounds(source):
    """Specialize maxima and powers at the two cutoffs represented in content."""
    for lemma, guard, out, left, right in re.findall(
            _CARD_HEADER + r'(\w+) X ≤ max \((\w+) X\) \((\w+) X\) :=', source, re.M):
        if out not in BOUNDS or left not in BRIDGES or right not in BRIDGES:
            continue
        for continuum in (False, True):
            table = BOUNDS if continuum else BRIDGES
            premises = [(GUARDS[guard], True)] if guard else []
            terms = []
            for key in (left, right):
                arg = f'h{len(premises)}'
                premises.append((table.get(key, BRIDGES[key]), True))
                term = _countable_bound(key, arg)
                if continuum:
                    term = (f'({key}_le_continuum_iff.mpr {arg})' if key in BOUNDS
                            else f'({term}.trans Cardinal.aleph0_lt_continuum.le)')
                terms.append(term)
            if len(set(premises)) != len(premises) or (table[out], True) in premises:
                continue
            bound = f'(({lemma} X).trans (max_le {terms[0]} {terms[1]}))'
            proof = (f'{out}_le_continuum_iff.mp {bound}' if continuum
                     else _countable_result(out, bound))
            yield Rule(lemma, tuple(premises), (table[out], True), _OPEN + proof, CARDINAL_MODULES, 'cardinal')

    power = r'\(2 : Cardinal\.\{u\}\) \^ '
    for lemma, guard, out, one, two in re.findall(
            _CARD_HEADER + rf'(\w+) X ≤ {power}(?:(\w+) X|\({power}(\w+) X\)) :=', source, re.M):
        key = one or two
        if out not in BOUNDS or key not in BRIDGES:
            continue
        guards = ((GUARDS[guard], True),) if guard else ()
        for large in (False, True):
            if large and (out != 'card' or (one and key not in BOUNDS)):
                continue
            if not large and two:
                continue
            arg = f'h{len(guards)}'
            if large and one:
                premise = BOUNDS[key]
                exponent = f'({key}_le_continuum_iff.mpr {arg})'
            else:
                premise = BRIDGES[key]
                exponent = _countable_bound(key, arg)
                if two:
                    exponent = (f'((Cardinal.power_le_power_left (by norm_num : (2 : Cardinal.{{u}}) ≠ 0) '
                                f'{exponent}).trans_eq Cardinal.two_power_aleph0)')
            bound = f'(({lemma} X).trans (Cardinal.power_le_power_left (by norm_num) {exponent}))'
            if large:
                result = 'cardinality-at-most-2-to-c'
                proof = f'(mk_le_card X).trans {bound}'
            else:
                result = BOUNDS[out]
                proof = f'{out}_le_continuum_iff.mp ({bound}.trans_eq Cardinal.two_power_aleph0)'
            yield Rule(lemma, guards + ((premise, True),), (result, True), _OPEN + proof,
                       CARDINAL_MODULES, 'cardinal')


def cardinal_rules(source):
    """Retain incomparable guard sets, dropping cycles and strictly stronger paths."""
    graph = defaultdict(list)
    for lemma, guard, a, b in re.findall(_CARD_HEADER + r'(\w+) X ≤ (\w+) X :=', source, re.M):
        graph[b].append((a, lemma, GUARDS.get(guard)))
    for start, prop in BRIDGES.items():
        queue = deque([(start, _countable_bound(start, 'h0'), (), frozenset())])
        paths = defaultdict(dict)
        while queue:
            b, term, path, guards = queue.popleft()
            if any(old <= guards for old in paths[b]):
                continue
            paths[b] = {old: proof for old, proof in paths[b].items() if not guards < old}
            paths[b][guards] = term, path
            for a, lemma, guard in graph[b]:
                queue.append((a, f'(({lemma} X).trans {term})', (*path, lemma),
                              guards | {guard} if guard else guards))
        for a, alternatives in paths.items():
            if a == start or a not in BRIDGES:
                continue
            for guards, (term, path) in alternatives.items():
                premises = ((prop, True),) + tuple((g, True) for g in sorted(guards))
                yield Rule(' / '.join(path), premises, (BRIDGES[a], True),
                           _OPEN + _countable_result(a, term), CARDINAL_MODULES, 'cardinal')
    yield from _nonlinear_bounds(source)

    # Require the exact shape of the binders. Any extra premise needs an adapter.
    for lemma, guard, args, output in re.findall(
            r'^theorem (\w+)( \[T[012]Space X\])?\s+((?:\(\w+ : \w+ X ≤ '
            r'\((?:ℵ₀|𝔠) : Cardinal\.\{u\}\)\)\s*)+) ?:'
            r'\s+(\w+) X ≤ \(𝔠 : Cardinal\.\{u\}\) :=', source, re.M):
        inputs = re.findall(r'\(\w+ : (\w+) X ≤ \((ℵ₀|𝔠) :', args)
        if output not in BOUNDS or any(a not in BRIDGES for a, _ in inputs):
            continue
        premises = [(guard[2:4].lower(), True)] if guard else []
        terms = []
        for a, bound in inputs:
            step = _countable_bound(a, f'h{len(premises)}')
            if bound == '𝔠':
                step = f'({step}.trans Cardinal.aleph0_lt_continuum.le)'
            premises.append((BRIDGES[a], True))
            terms.append(step)
        proof = f"{output}_le_continuum_iff.mp ({lemma} {' '.join(terms)})"
        yield Rule(lemma, tuple(premises), (BOUNDS[output], True),
                   _OPEN + proof, CARDINAL_MODULES, 'cardinal')


def exclusion_rule(key, row, declaration, module):
    """Orient a disproof as one implication. Preserve the existential binder order."""
    *premises, last = row
    args = ', '.join(['X', 'inferInstance', *(f'h{i}' for i in range(len(premises))), 'hx'])
    proof = f'(fun hx ↦ {declaration} ⟨{args}⟩)'
    if not last[1]:
        proof = 'Classical.byContradiction ' + proof
    return Rule(key, tuple(premises), opposite(last), proof, (module,), 'exclusion', small_only=True)


def exclusion_candidates(content, index, targets=None):
    rows, _, records, _ = targets or catalogue_targets(content)
    modules = defaultdict(set)
    for d in index.declarations:
        if d.visibility == 'public':
            modules[d.name].add(d.module)
    for key, row in sorted(rows.items()):
        if key in records and records[key].resolution == 'disproved':
            decl = records[key].lean_declaration
            module = next(iter(modules[decl])) if len(modules[decl]) == 1 else solution_module(decl)
            yield exclusion_rule(key, row, decl, module)


def candidates(content, cache_path, *, index=None, targets=None):
    index = index or LeanIndex.build(cache_path=cache_path)
    proposals = []
    skipped = []
    for item in harvest_implications(index, content=content, tiers=('canonical',)):
        if item.has_sorry or item.pinned_type0 or item.unmapped_assumptions:
            skipped.append(item.to_dict())
            continue
        arguments = ' '.join(f'h{i}' for i in range(len(item.hypotheses)))
        proof = f'@{item.decl_name} X _ {arguments}'.strip()
        proposals.append(Rule(item.decl_name, item.hypotheses, item.conclusion,
                              proof, (item.module,), 'signature'))
    proposals.extend(exclusion_candidates(content, index, targets))
    proposals.extend(cardinal_rules((LEAN / 'TopologyByExample/Cardinals/Inequalities.lean').read_text()))
    proposals.extend(Rule(r.source, r.premises, r.conclusion, r.proof, r.imports, 'relation')
                     for r in implications())
    with closing(Theory(content)) as theory:
        redundant = [r for r in proposals if not theory.consistent(r.forbidden)]
    return proposals, redundant, skipped


HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
"""
DOC = """
/-!
# Reconstructed topology consequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
open Set Filter Topology TopologicalSpace Cardinal
set_option maxHeartbeats 800000
universe u
"""


@dataclass(frozen=True)
class Certificate:
    label: str
    imports: tuple[str, ...]
    body: str
    theorem: str


def certificate(content, rule):
    return Certificate(digest(asdict(rule)), rule.imports, rule.render(content, 'result'), 'result')


def render_with_spans(batch) -> tuple[str, list[tuple[int, int]], tuple[str, ...]]:
    """Render a batch and return (source, 1-indexed inclusive spans, sorted imports)."""
    imports = {'TopologyByExample.Crosswalk.AssertDecl'}
    for cert in batch:
        imports.update(cert.imports)
    sorted_imports = tuple(sorted(imports))
    head = HEADER + ''.join(f'import {m}\n' for m in sorted_imports) + DOC
    lines = head.splitlines()
    spans: list[tuple[int, int]] = []
    for i, cert in enumerate(batch):
        lines.append('')
        start = len(lines) + 1
        lines.append(f'namespace Discovery.Proof{i}')
        lines.extend(cert.body.splitlines())
        lines.append(f'assert_standard_axioms {cert.theorem}')
        lines.append(f'end Discovery.Proof{i}')
        spans.append((start, len(lines)))
    return '\n'.join(lines) + '\n', spans, sorted_imports


def render(batch):
    return render_with_spans(batch)[0]


def _failing_indices(log: str, path: Path, spans: list[tuple[int, int]]) -> set[int]:
    """Identify failing Discovery.Proof<i> indices from Lean diagnostic output."""
    bad: set[int] = set()
    name = path.name
    full = str(path)
    for line in log.splitlines():
        if 'error' not in line:
            continue
        if (full in line or name in line) and (m := _ERROR_LINE_RE.search(line)):
            lineno = int(m.group(1))
            for i, (start, end) in enumerate(spans):
                if start <= lineno <= end:
                    bad.add(i)
                    break
        if 'error:' in line:
            for m in _PROOF_ERR_RE.finditer(line):
                idx = int(m.group(1))
                if idx < len(spans):
                    bad.add(idx)
    return bad


def _default_jobs() -> int:
    env = os.environ.get('TBX_THEORY_JOBS')
    if env:
        return max(1, int(env))
    return min(6, max(1, (os.cpu_count() or 4) // 2))


def _split_balanced(items: list, chunk_size: int = 24, max_shards: int = 24) -> list[list]:
    n = len(items)
    n_shards = min(max_shards, max(1, (n + chunk_size - 1) // chunk_size))
    q, r = divmod(n, n_shards)
    shards, pos = [], 0
    for k in range(n_shards):
        end = pos + q + (1 if k < r else 0)
        if pos < end:
            shards.append(items[pos:end])
        pos = end
    return shards


class Checker:
    """Check independent batches with error-parsed pruning, parallelism, and pass caching."""
    def __init__(self, output: Path, jobs: int | None = None):
        self.output = output.resolve()
        self.output.mkdir(parents=True, exist_ok=True)
        self.jobs = _default_jobs() if jobs is None else max(1, jobs)
        self.cell_modules = {}
        self.files = {}
        self.errors = {}
        self._lock = threading.Lock()
        self._lean_env: tuple[str, dict[str, str]] | bool | None = None
        self._pass_cache_path = self.output / '.pass_cache.json'
        self._pass_cache: dict[str, dict[str, str]] = self._load_pass_cache()
        self._cache_dirty = False

    def _effective_jobs(self) -> int:
        return 1 if subprocess.run is not _ORIG_SUBPROCESS_RUN else self.jobs

    def _load_pass_cache(self) -> dict[str, dict[str, str]]:
        if not self._pass_cache_path.is_file():
            return {}
        try:
            data = json.loads(self._pass_cache_path.read_text())
            return data if isinstance(data, dict) else {}
        except (OSError, json.JSONDecodeError):
            return {}

    def save_pass_cache(self) -> None:
        with self._lock:
            if not self._cache_dirty:
                return
            payload = json.dumps(self._pass_cache, sort_keys=True)
            self._cache_dirty = False
        tmp = self._pass_cache_path.with_suffix('.tmp')
        tmp.write_text(payload)
        tmp.replace(self._pass_cache_path)

    def _resolve_lean_env(self) -> tuple[str, dict[str, str]] | None:
        if subprocess.run is not _ORIG_SUBPROCESS_RUN:
            return None
        with self._lock:
            if self._lean_env is not None:
                return None if self._lean_env is False else self._lean_env
            proc = _ORIG_SUBPROCESS_RUN(
                ['lake', 'env', 'sh', '-c', 'command -v lean; printf "\\0"; env -0'],
                cwd=LEAN, capture_output=True, text=True, check=False,
            )
            if proc.returncode != 0 or '\0' not in proc.stdout:
                self._lean_env = False
                return None
            lean_part, env_part = proc.stdout.split('\0', 1)
            lean_bin = lean_part.strip()
            env_dict: dict[str, str] = {}
            for entry in env_part.split('\0'):
                if '=' in entry:
                    k, v = entry.split('=', 1)
                    env_dict[k] = v
            if not lean_bin or 'LEAN_PATH' not in env_dict:
                self._lean_env = False
                return None
            self._lean_env = (lean_bin, env_dict)
            return self._lean_env

    def run_lean(self, path: Path) -> subprocess.CompletedProcess:
        """Run Lean on ``path``, reusing the resolved ``lake env`` when unpatched."""
        resolved = self._resolve_lean_env()
        if resolved is not None:
            lean_bin, env_dict = resolved
            return _ORIG_SUBPROCESS_RUN(
                [lean_bin, '-DwarningAsError=true', str(path)],
                cwd=LEAN, env=env_dict, capture_output=True, text=True,
            )
        return subprocess.run(
            ['lake', 'env', 'lean', '-DwarningAsError=true', str(path)],
            cwd=LEAN, capture_output=True, text=True,
        )

    def olean_fingerprint(self, imports) -> str | None:
        h = sha256()
        for mod in sorted(set(imports)):
            olean = LEAN_LIB_DIR.joinpath(*mod.split('.')).with_suffix('.olean')
            try:
                st = olean.stat()
            except OSError:
                return None
            h.update(f'{mod}:{st.st_mtime_ns}:{st.st_size}\n'.encode())
        return h.hexdigest()

    def cache_lookup(self, source: str, imports) -> dict[str, str] | None:
        if subprocess.run is not _ORIG_SUBPROCESS_RUN:
            return None
        fp = self.olean_fingerprint(imports)
        if fp is None:
            return None
        src_sha = sha256(source.encode()).hexdigest()
        key = f'{src_sha}:{fp}'
        with self._lock:
            entry = self._pass_cache.get(key)
        if not entry or entry.get('sha256') != src_sha:
            return None
        cached_path = self.output / entry['file']
        try:
            if sha256(cached_path.read_bytes()).hexdigest() != src_sha:
                return None
        except OSError:
            return None
        return entry

    def cache_store(self, source: str, imports, filename: str) -> None:
        if subprocess.run is not _ORIG_SUBPROCESS_RUN:
            return
        fp = self.olean_fingerprint(imports)
        if fp is None:
            return
        src_sha = sha256(source.encode()).hexdigest()
        key = f'{src_sha}:{fp}'
        with self._lock:
            self._pass_cache[key] = dict(file=filename, sha256=src_sha)
            self._cache_dirty = True

    def _run_chunk(self, chunk: list[Certificate], stem: str) -> list[tuple[list[Certificate], str]]:
        path = self.output / (stem + '.lean')
        source, spans, imports = render_with_spans(chunk)
        hit = self.cache_lookup(source, imports)
        if hit is not None:
            with self._lock:
                for i, cert in enumerate(chunk):
                    self.files[cert.label] = dict(file=hit['file'], sha256=hit['sha256'],
                                                  theorem=f'Discovery.Proof{i}.{cert.theorem}')
            return []
        path.write_text(source)
        proc = self.run_lean(path)
        log = proc.stdout + proc.stderr
        path.with_suffix('.log').write_text(log)
        if 'object file' in log and 'does not exist' in log:
            raise RuntimeError(log[:2000])
        if proc.returncode == 0:
            src_sha = sha256(source.encode()).hexdigest()
            with self._lock:
                for i, cert in enumerate(chunk):
                    self.files[cert.label] = dict(file=path.name, sha256=src_sha,
                                                  theorem=f'Discovery.Proof{i}.{cert.theorem}')
            self.cache_store(source, imports, path.name)
            return []
        if proc.returncode < 0:
            raise RuntimeError(f'Lean terminated by signal {-proc.returncode}, see {path}')
        if len(chunk) == 1:
            with self._lock:
                self.errors[chunk[0].label] = dict(file=path.name, diagnostic=log[:2000])
            return []
        bad = _failing_indices(log, path, spans)
        if 0 < len(bad) < len(chunk):
            good = [c for i, c in enumerate(chunk) if i not in bad]
            follow = [(good, stem + 'G')]
            for i in sorted(bad):
                follow.append(([chunk[i]], f'{stem}E{i}'))
            return follow
        mid = len(chunk) // 2
        return [(chunk[:mid], stem + 'L'), (chunk[mid:], stem + 'R')]

    def check(self, batch, stem):
        if not batch:
            return
        workers = self._effective_jobs()
        items = list(batch)
        if len(items) >= 32 and workers > 1:
            items.sort(key=lambda c: tuple(sorted(c.imports)))
            shards = _split_balanced(items, chunk_size=24, max_shards=max(workers * 4, 1))
            frontier = [(shard, f'{stem}S{k}') for k, shard in enumerate(shards)]
        else:
            frontier = [(items, stem)]
        if workers == 1:
            while frontier:
                chunk, cstem = frontier.pop(0)
                frontier = self._run_chunk(chunk, cstem) + frontier
        else:
            with ThreadPoolExecutor(max_workers=workers) as pool:
                while frontier:
                    futures = [pool.submit(self._run_chunk, chunk, cstem)
                               for chunk, cstem in frontier]
                    next_frontier = []
                    for fut in futures:
                        next_frontier.extend(fut.result())
                    frontier = next_frontier
        self.save_pass_cache()

    def harvest(self, content, proposals):
        """Keep elaborated signatures as provenance. Never rely on the parser alone."""
        wanted = {r.source: r.imports[0] for r in proposals if r.kind == 'signature'}
        kernel = {}
        if wanted:
            proc = subprocess.run(['lake', 'env', 'lean', '--run', '../tools/lean_env_export.lean',
                                   *sorted(set(wanted.values()))], cwd=LEAN, text=True,
                                  capture_output=True, check=True)
            kernel = {d['name']: d for d in json.loads(proc.stdout)['declarations']
                      if wanted.get(d['name']) == d['module']}
        (self.output / 'signatures.json').write_text(json.dumps(kernel, indent=2))
        certificates = [certificate(content, r) for r in proposals]
        batch = []
        for rule, cert in zip(proposals, certificates):
            if rule.kind == 'signature' and rule.source not in kernel:
                self.errors[cert.label] = {'diagnostic': 'declaration not found in compiled module'}
            else:
                batch.append(cert)
        self.check(batch, 'Rules')
        return [r for r, c in zip(proposals, certificates) if c.label in self.files]


@dataclass(frozen=True)
class Answer:
    resolution: str
    lean_declaration: str
    module: str


def harvest_answers(index, checker, records):
    """Find declaration-level answers independently of leaderboard attribution."""
    problems = json.loads(DEFAULT_CATALOGUE_PATH.read_text())['problems']
    by_name = defaultdict(list)
    for p in problems:
        if p['id'] not in records:
            by_name[p['lean_name'].split('.')[-1]].append(p)
    proposals = {}
    batch = []
    for d in index.declarations:
        if (d.kind not in ('theorem', 'lemma') or d.hypotheses_text or d.has_sorry
                or d.visibility != 'public' or d.tier != 'canonical'):
            continue
        text = d.conclusion_text.strip()
        neg = text.startswith('¬')
        name = text.removeprefix('¬').strip()
        for p in by_name.get(name.split('.')[-1], ()):
            if not ('.' + p['lean_name']).endswith('.' + name):
                continue
            label = p['id'] + ':' + d.name
            typ = ('¬ ' if neg else '') + p['lean_name']
            batch.append(Certificate(label, (d.module, p['lean_module']),
                                     f'theorem result : {typ} := {d.name}', 'result'))
            proposals[label] = Answer('disproved' if neg else 'proved', d.name, d.module)
    checker.check(batch, 'Answers')
    answers = {}
    for label, answer in sorted(proposals.items()):
        if label not in checker.files:
            continue
        pid = label.split(':')[0]
        if answers.setdefault(pid, answer).resolution != answer.resolution:
            raise ValueError(f'Opposite checked answers for {pid}')
    return answers


def harvest_cells(content, index, checker, targets=None):
    """Recheck named-space solutions at the canonical type before adding scratch facts."""
    _, cells, records, skipped = targets or catalogue_targets(content)
    modules = defaultdict(set)
    for d in index.declarations:
        if d.visibility == 'public':
            modules[d.name].add(d.module)
    batch, inputs, open_cells, omitted = [], {}, {}, {}
    for key, (sid, pid) in sorted(cells.items()):
        if space_requirements(content, sid):
            omitted[key] = 'requires assumptions'
            continue
        if key not in records:
            open_cells[key] = (sid, pid)
            continue
        record = records[key]
        if record.resolution not in ('proved', 'disproved'):
            omitted[key] = record.resolution
            continue
        yes = record.resolution == 'proved'
        known = space_row(content, sid).derivations.get(pid)
        if known and known.value == yes:
            omitted[key] = 'already known'
            continue
        decl = record.lean_declaration
        try:
            module = next(iter(modules[decl])) if len(modules[decl]) == 1 else solution_module(decl)
        except ValueError:
            omitted[key] = 'unresolved module'
            continue
        target = _lit(content, pid, yes, content.spaces[sid].lean['type'])
        batch.append(Certificate(key, (module,), f'theorem result : {target} := {decl}', 'result'))
        inputs[key] = dict(space=sid, property=pid, sign=yes, declaration=decl, module=module)
    checker.check(batch, 'Cells')
    view = content.scratch_copy()
    for key, entry in inputs.items():
        entry['certificate'] = checker.files.get(key)
        if not entry['certificate']:
            entry['error'] = checker.errors[key]
            continue
        sid, pid = cells[key]
        space = view.spaces[sid]
        value = space.values.get(pid)
        if value and value.value != 'unknown':
            raise ValueError(f'Conflicting solution on {sid}/{pid}')
        checker.cell_modules[sid, pid] = entry['module']
        space.values[pid] = Value(sid, pid, str(entry['sign']).lower(), (), 'lean',
                                  entry['declaration'], None, (), '', space.path)
    return view, dict(facts=inputs, open_cells=open_cells, omitted=omitted, unparsed=skipped)
