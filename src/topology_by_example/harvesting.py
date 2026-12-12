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
from .reconstruction import Rule, catalogue_targets, solution_module
from .relational import implications

LEAN = REPO_ROOT / 'lean'
CARDINALS = 'TopologyByExample.Cardinals.Inequalities'
BRIDGES = dict(card='countable', density='separable', weight='second-countable',
               character='first-countable', cellularity='countable-chain-condition',
               tightness='countable-tightness', lindelofDegree='lindelof')
BOUNDS = dict(card='cardinality-at-most-c', weight='weight-at-most-c')


def cardinal_rules(source):
    """Compose monotone order paths, then specialize guarded continuum corollaries."""
    graph = defaultdict(list)
    for lemma, a, b in re.findall(
            r'^theorem (\w+) \(X : Type u\) \[TopologicalSpace X\] :\s+(\w+) X ≤ (\w+) X :=',
            source, re.M):
        graph[b].append((a, lemma))
    for start, prop in BRIDGES.items():
        queue = deque([(start, f'({start}_eq_aleph0_iff.mpr h0).le', ())])
        seen = {start}
        while queue:
            b, term, path = queue.popleft()
            for a, lemma in graph[b]:
                if a in seen:
                    continue
                seen.add(a)
                step = f'(({lemma} X).trans {term})'
                edges = (*path, lemma)
                queue.append((a, step, edges))
                if a in BRIDGES:
                    proof = f'{a}_eq_aleph0_iff.mp (le_antisymm {step} (aleph0_le_{a} X))'
                    yield Rule(' / '.join(edges), ((prop, True),), (BRIDGES[a], True),
                               'open TopologyByExample.Cardinals in ' + proof, (CARDINALS,), 'cardinal')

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
            step = f'({a}_eq_aleph0_iff.mpr h{len(premises)}).le'
            if bound == '𝔠':
                step = f'({step}.trans Cardinal.aleph0_lt_continuum.le)'
            premises.append((BRIDGES[a], True))
            terms.append(step)
        proof = f"{output}_le_continuum_iff.mp ({lemma} {' '.join(terms)})"
        yield Rule(lemma, tuple(premises), (BOUNDS[output], True),
                   'open TopologyByExample.Cardinals in ' + proof, (CARDINALS,), 'cardinal')


def candidates(content, cache_path, *, index=None):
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
            for i, cert in enumerate(batch):
                self.files[cert.label] = dict(file=path.name, sha256=sha256(source.encode()).hexdigest(),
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


def harvest_cells(content, index, checker):
    """Recheck named-space solutions at the canonical type before adding scratch facts."""
    _, cells, records, skipped = catalogue_targets(content)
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
