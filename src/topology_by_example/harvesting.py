"""Extract candidate implications and check their exact applications in Lean.

The textual index proposes matches. The compiled interface and the generated
proof of the full canonical statement determine what is usable by discovery.
"""
from __future__ import annotations

from collections import defaultdict, deque
from contextlib import closing
from dataclasses import asdict, dataclass
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess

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


def render(batch):
    imports = {'TopologyByExample.Crosswalk.AssertDecl'}
    for cert in batch:
        imports.update(cert.imports)
    text = HEADER + ''.join(f'import {m}\n' for m in sorted(imports)) + DOC
    for i, cert in enumerate(batch):
        text += (f'\nnamespace Discovery.Proof{i}\n{cert.body}\n'
                 f'assert_standard_axioms {cert.theorem}\nend Discovery.Proof{i}\n')
    return text


class Checker:
    """Check independent batches. Bisect a failure so it cannot poison its neighbours."""
    def __init__(self, output: Path):
        self.output = output.resolve()
        self.output.mkdir(parents=True, exist_ok=True)
        self.cell_modules = {}
        self.files = {}
        self.errors = {}

    def check(self, batch, stem):
        if not batch:
            return
        path = self.output / (stem + '.lean')
        source = render(batch)
        path.write_text(source)
        proc = subprocess.run(['lake', 'env', 'lean', '-DwarningAsError=true', str(path)],
                              cwd=LEAN, capture_output=True, text=True)
        log = proc.stdout + proc.stderr
        path.with_suffix('.log').write_text(log)
        if 'object file' in log and 'does not exist' in log:
            raise RuntimeError(log[:2000])
        if proc.returncode == 0:
            digest = sha256(source.encode()).hexdigest()
            for i, cert in enumerate(batch):
                self.files[cert.label] = dict(file=path.name, sha256=digest,
                                              theorem=f'Discovery.Proof{i}.{cert.theorem}')
        elif proc.returncode < 0:
            raise RuntimeError(f'Lean terminated by signal {-proc.returncode}, see {path}')
        elif len(batch) == 1:
            self.errors[batch[0].label] = dict(file=path.name, diagnostic=log[:2000])
        else:
            mid = len(batch) // 2
            self.check(batch[:mid], stem + 'L')
            self.check(batch[mid:], stem + 'R')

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
