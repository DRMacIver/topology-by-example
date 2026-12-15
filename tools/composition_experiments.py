"""Historical experiment on 8a55e221. Use tools/theory_pipeline.py on current inputs.

uv run tools/composition_experiments.py
Use --lean for a preconfigured LEAN_PATH instead of lake env lean.
All generated files are scratch data. Nothing is admitted to canonical content.
"""
import argparse
from collections import defaultdict, deque
from contextlib import closing
from dataclasses import asdict, dataclass
import json
from pathlib import Path
import re
import sqlite3
import subprocess

from row_transfers import row_catalogue
from topology_by_example.content import load_content, space_row, space_requirements
from topology_by_example.construction_knowledge import lean_only_content
from topology_by_example.content_lean import _implication, _lit
from topology_by_example.frontier import Theory
from topology_by_example.lean_index import DEFAULT_CACHE, LeanIndex, harvest_implications
from topology_by_example.neighborhood import _row_bool_map

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / 'lean/TopologyByExample'
OUT = ROOT / 'work/composition'
HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
"""
DOC = """
/-!
# Composition experiment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
open TopologyByExample TopologicalSpace Topology
universe u
"""


@dataclass(frozen=True)
class Rule:
    source: str
    premises: tuple[str, ...]
    conclusion: str
    proof: str


def verify(name, source, direct):
    path = OUT / f'{name}.lean'
    path.write_text(source)
    cmd = ['lean'] if direct else ['lake', 'env', 'lean']
    result = subprocess.run([*cmd, '-DwarningAsError=true', str(path)], cwd=ROOT / 'lean',
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    path.with_suffix('.log').write_text(result.stdout)
    reports = re.findall(r'depends on axioms: \[(.*?)\]', result.stdout, re.S)
    if (result.returncode or len(reports) != source.count('#print axioms ') or
            any(set(map(str.strip, axioms.split(','))) - {'propext', 'Classical.choice', 'Quot.sound'}
                for axioms in reports)):
        raise RuntimeError(result.stdout[:3000])


def embedding(content, direct):
    # Re-elaborate the prefix since the inheritance lemmas are private.
    source = (LIB / 'Theorems/CompactHausdorffDyadicTheorems.lean').read_text()
    prefix, marker, _ = source.partition('/-! ### Main ZFC theorems')
    if not marker or 'theorem dyadic_countableTightness_metrizable' in prefix:
        raise ValueError('Dyadic holdout boundary changed')
    failures = dict(re.findall(r'theorem (not_\w+_cantorCube_omegaOne) : ¬ (\w+) ', prefix))
    transfers = re.findall(r'private theorem (\w+_of_isEmbedding) [^:]+: Type v\}.*?'
                           r'\(he : IsEmbedding e\) : (\w+) Y :=', prefix, re.S)
    props = {p.lean.split()[0].split('.')[-1]: k for k, p in content.properties.items()
             if p.lean and re.fullmatch(r'[\w.]+ X', p.lean)}
    rules = []
    for lemma, predicate in transfers:
        for failure, failed in failures.items():
            if predicate != failed:
                continue
            prop = props[predicate]
            proof = f"""by
  by_contra h
  obtain ⟨_, he⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne (X := X) h
  exact {failure} ({lemma} he)"""
            if prop == 'scattered':
                proof = """by
  have : CompactSpace X := dyadic_compact
  have : T2Space X := dyadic_t2
  have : MetrizableSpace X := """ + proof.replace('\n', '\n  ') + """
  exact compact_t2_scattered_firstCountable_countable"""
            rules.append(Rule(lemma, ('dyadic', prop),
                              'countable' if prop == 'scattered' else 'metrizable', proof))
    if len(rules) != 4:
        raise ValueError(transfers)
    verify('Embedding', prefix + declarations(content, rules) +
           'end TopologyByExample.CompactHausdorff\n', direct)
    return rules


def declarations(content, rules):
    text = ''
    for i, rule in enumerate(rules):
        args = ' '.join(f'(h{j} : {content.properties[p].lean})'
                        for j, p in enumerate(rule.premises))
        text += f"""
theorem replay{i} {{X : Type u}} [TopologicalSpace X] {args} :
    {content.properties[rule.conclusion].lean} := {rule.proof}
#print axioms replay{i}
"""
    return text


BRIDGES = dict(card='countable', density='separable', weight='second-countable',
               character='first-countable', cellularity='countable-chain-condition',
               tightness='countable-tightness', lindelofDegree='lindelof')


def cardinal_rules():
    # Only plain, unconditional inequalities with exactly the indicated binders.
    source = (LIB / 'Cardinals/Inequalities.lean').read_text()
    graph = defaultdict(list)
    for lemma, a, b in re.findall(
            r'^theorem (\w+) \(X : Type u\) \[TopologicalSpace X\] :\s+(\w+) X ≤ (\w+) X :=',
            source, re.M):
        graph[b].append((a, lemma))
    for start, prop in BRIDGES.items():
        queue = deque([(start, f'({start}_eq_aleph0_iff.mpr h0).le')])
        seen = {start}
        while queue:
            b, term = queue.popleft()
            for a, lemma in graph[b]:
                if a in seen:
                    continue
                seen.add(a)
                step = f'(({lemma} X).trans {term})'
                queue.append((a, step))
                if a in BRIDGES:
                    proof = f'{a}_eq_aleph0_iff.mp (le_antisymm {step} (aleph0_le_{a} X))'
                    yield Rule('order', (prop,), BRIDGES[a], proof)
    # Explicit adapters for nonlinear bounds. SAT has no access to these during generation.
    for lemma, guards, inputs, output in [
        ('card_le_continuum_of_weight_le_aleph0', ('t0',), ('weight',), 'card'),
        ('weight_le_continuum_of_card_le_aleph0', (), ('card',), 'weight'),
        ('card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0',
         ('t2',), ('cellularity', 'character'), 'card'),
        ('card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0',
         ('t2',), ('character', 'lindelofDegree'), 'card'),
    ]:
        args = ' '.join(f'({a}_eq_aleph0_iff.mpr h{i}).le' for i, a in enumerate(inputs, len(guards)))
        yield Rule(lemma, guards + tuple(BRIDGES[a] for a in inputs),
                   'cardinality-at-most-c' if output == 'card' else 'weight-at-most-c',
                   f'{output}_le_continuum_iff.mp ({lemma} {args})')
    yield Rule('density bound', ('t2', 'separable', 'first-countable'), 'cardinality-at-most-c',
               """card_le_continuum_iff.mp
  (card_le_continuum_of_density_le_continuum_of_character_le_aleph0
    ((density_eq_aleph0_iff.mpr h1).le.trans Cardinal.aleph0_lt_continuum.le)
    (character_eq_aleph0_iff.mpr h2).le)""")


def harvest(content, direct):
    items = harvest_implications(LeanIndex.build(cache_path=DEFAULT_CACHE), content=content,
                                 module_prefix='TopologyByExample.OpenProblems.Solutions',
                                 only_novel=False)
    rows = [item.to_dict() for item in items]
    (OUT / 'harvest.json').write_text(json.dumps(rows, indent=2))
    rules, modules = [], set()
    for row in rows:
        if (row['already_entailed'] or row['has_sorry'] or row['unmapped_assumptions']
                or row['pinned_type0'] or not row['conclusion'] or not row['conclusion'][1]
                or not all(v for p, v in row['hypotheses'])):
            continue
        modules.add(row['module'])
        rules.append(Rule(row['decl_name'], tuple(p for p, _ in row['hypotheses']),
                          row['conclusion'][0], row['decl_name']))
    imports = ''.join(f'import {m}\n' for m in sorted(modules))
    verify('Solutions', HEADER + imports + DOC + declarations(content, rules), direct)
    return len(rows), rules


def targets(content):
    rows, records = row_catalogue(content)
    goals = {k: set(v) for k, v in rows.items() if k not in records}
    sources = {k: set(v) for k, v in rows.items() if records.get(k) == 'proved'}
    for path in sorted((ROOT / 'content/certificates').glob('*/manifest.json')):
        data = json.loads(path.read_text())
        witnessed = {w['pattern'] for w in data['witnesses']}
        ambient = {(p, True) for p in data.get('ambient', [])}
        for bits in data['candidate_patterns']:
            if bits not in witnessed:
                goals[f'{path.parent.name}/{bits}'] = ambient | {
                    (p, b == '1') for p, b in zip(data['properties'], bits, strict=True)}
    sources.update({sid: set(_row_bool_map(space_row(content, sid)).items())
                    for sid in content.spaces if not space_requirements(content, sid)})
    return goals, sources


def clause(theory, rule):
    return [-theory.var[p] for p in rule.premises] + [theory.var[rule.conclusion]]


def watch(theory, queries, rules):
    """On insertion, only SAT queries whose saved model fails need another solve."""
    def solve(q):
        if not theory.consistent(sorted(queries[q])):
            return None
        return set(theory.solver.get_model())

    models = {q: solve(q) for q in sorted(queries)}
    initial = [q for q, model in models.items() if model is None]
    events = []
    for rule in rules:
        added = clause(theory, rule)
        theory.solver.add_clause(added)
        changed = []
        calls = theory.calls
        for q, model in models.items():
            if model is not None and model.isdisjoint(added):
                models[q] = solve(q)
                if models[q] is None:
                    changed.append(q)
        events.append(dict(rule=rule.source, calls=theory.calls - calls, excluded=changed))
    return initial, events, {q for q, model in models.items() if model is not None}


def expand(theory, sources, properties):
    profiles = {}
    for key, facts in sources.items():
        if not theory.consistent(facts):
            raise ValueError(f'Inconsistent witness {key}')
        known = dict(facts)
        for p in properties:
            if p in known:
                continue
            for sign in (True, False):
                if theory.entails(facts, [(p, sign)]):
                    known[p] = sign
                    break
        profiles[key] = set(known.items())
    return profiles


def obligations(theory, profiles, goals):
    """A one-literal extension must be consistent with the entire source profile."""
    index = {key: i for i, key in enumerate(theory.var)}

    def mask(facts):
        return sum(1 << (2 * index[p] + v) for p, v in facts)

    targets = [(q, mask(facts), facts) for q, facts in goals.items()]
    gaps = defaultdict(list)
    matches = defaultdict(list)
    for key, facts in profiles.items():
        yes = mask(facts)
        no = mask((p, not v) for p, v in facts)
        for q, wanted, goal in targets:
            if wanted & no:
                continue
            missing = wanted & ~yes
            if not missing:
                matches[q].append(key)
            elif missing.bit_count() == 1:
                lit, = goal - facts
                gaps[key, lit].append(q)
    return matches, gaps


def save_obligations(gaps, matches):
    # A rebuild replaces the previous snapshot atomically. Anonymous witnesses
    # mean an existential strengthening, never an assertion about a chosen term.
    with closing(sqlite3.connect(OUT / 'obligations.sqlite')) as db, db:
        db.execute('CREATE TABLE IF NOT EXISTS gap(source, property, sign, goal, '
                   'PRIMARY KEY(source, property, sign, goal))')
        db.execute('DELETE FROM gap')
        db.executemany('INSERT INTO gap VALUES(?,?,?,?)',
                       ((k, p, v, q) for (k, (p, v)), qs in gaps.items() for q in qs if q not in matches))


def propagate(content, seed):
    """Record unit propagation, including contraposition, with a proof DAG."""
    derived = dict.fromkeys(seed)
    while True:
        n = len(derived)
        for t in content.theorems.values():
            if t.kind != 'implication' or t.conditions or t.axioms or not t.conclusion:
                continue
            p, v = t.conclusion
            bad = [*t.hypotheses, (p, not v)]
            missing = [l for l in bad if l not in derived]
            if len(missing) == 1:
                prop, sign = missing[0]
                derived.setdefault((prop, not sign), (t, missing[0], bad))
        if n == len(derived):
            return derived


def reconstruct(content, seed, wanted, name):
    """Replay a signed consequence as an implication on a single arbitrary carrier."""
    derived = propagate(content, seed)
    names = {lit: f'h{i}' for i, lit in enumerate(seed)}
    helpers, steps = {}, []

    def prove(lit):
        if lit not in names:
            t, missing, bad = derived[lit]
            tag = '«use.' + t.id + '»'
            helpers[tag] = '\n'.join(_implication(content, t)).replace('example ', f'theorem {tag} ', 1)
            args = ['hx' if b == missing else prove(b) for b in bad]
            term = f"(@{tag} X t {' '.join(args[:-1])})"
            if missing != bad[-1]:
                absurd = f'{args[-1]} {term}' if t.conclusion[1] else f'{term} {args[-1]}'
                term = ('Classical.byContradiction ' if lit[1] else '') + f'(fun hx => {absurd})'
            names[lit] = f'h{len(names)}'
            steps.append(f"  have {names[lit]} : {_lit(content, *lit, 'X')} := {term}")
        return names[lit]

    args = ' '.join(f"(h{i} : {_lit(content, *l, 'X')})" for i, l in enumerate(seed))
    result = ' ∧\n    '.join(f"({_lit(content, *l, 'X')})" for l in wanted)
    terms = ', '.join(prove(l) for l in wanted)
    text = f'theorem {name} (X : Type) [t : TopologicalSpace X] {args} :\n    {result} := by\n'
    text += '\n'.join(steps) + f'\n  exact ⟨{terms}⟩\n#print axioms {name}\n'
    return helpers, text, result


def shared_goal(content, rows, ranking):
    """Minimize the strongest multi-question lead, then check actual catalogue propositions."""
    lead = next(r for r in ranking if r['source'] in rows and all(q in rows for q in r['goals']))
    seed = rows[lead['source']] + [(lead['property'], lead['sign'])]
    questions = lead['goals']
    wanted = sorted({l for q in questions for l in rows[q]})
    for lit in seed.copy():
        trial = [s for s in seed if s != lit]
        if set(wanted) <= propagate(content, trial).keys():
            seed = trial
    helpers, text, _ = reconstruct(content, seed, wanted, 'sufficient')
    records = json.loads((ROOT / 'notes/open-problems-survey/catalogue.json').read_text())['problems']
    names = {r['id']: r['lean_name'] for r in records}
    args = ' '.join(f"(a{i} : {_lit(content, *l, 'X')})" for i, l in enumerate(seed))
    text += f'theorem shared (X : Type) [TopologicalSpace X] {args} :\n    '
    text += ' ∧\n    '.join(names[q] for q in questions) + ' := by\n'
    text += '  obtain ⟨' + ', '.join(f'b{i}' for i in range(len(wanted))) + '⟩ := sufficient X '
    text += ' '.join(f'a{i}' for i in range(len(seed))) + '\n  exact ⟨'
    text += ',\n    '.join('⟨X, inferInstance, ' + ', '.join(f'b{wanted.index(l)}' for l in rows[q]) + '⟩'
                          for q in questions) + '⟩\n#print axioms shared\n'
    return helpers, text, dict(seed=seed, questions=questions)


def exclusion_rules(extra, events, goals):
    """Specialize the two rules that need an intermediate predicate outside their study."""
    checked = []
    for r, event in zip(extra, events, strict=True):
        if not event['excluded']:
            continue
        premises = list(r.premises)
        proof = r.proof
        if 'completely-metrizable' in premises:
            premises.remove('completely-metrizable')
            premises.extend(['compact', 'metrizable'])
            proof = """by
  have : IsCompletelyMetrizableSpace X :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact """ + proof
        if 'scattered' in premises:
            premises.remove('scattered')
            premises.extend(['finite', 't0'])
            proof = 'by\n  have : ScatteredSpace X := inferInstance\n  exact ' + proof
        forbidden = {(p, True) for p in premises} | {(r.conclusion, False)}
        for q in event['excluded']:
            if not forbidden <= goals[q]:
                raise ValueError(f'{q} requires a longer exclusion proof')
        checked.append(Rule(r.source, tuple(premises), r.conclusion, proof))
    return checked


def replay(content, goals, matches, ranking, extra, events, direct):
    q = 'polish-spaces/0010000000001000110100100111111'
    if 'TBE-OP-5490' not in matches.get(q, []):
        raise ValueError('Polish control missing from snapshot')
    rows, _ = row_catalogue(content)
    helpers, text, result = reconstruct(content, rows['TBE-OP-5490'], sorted(goals[q]), 'polish')
    imports = re.findall(r'^(?:public )?(import .+)$', (LIB / 'Generated/StudyTheory.lean').read_text(), re.M)
    source = HEADER + '\n'.join(imports) + '\nimport TopologyByExample.OpenProblems.Resolved.FrontierMinedPolishPart03\n'
    for module in sorted({r.source.rsplit('.', 1)[0] for r in extra if '.' in r.source}):
        source += f'import {module}\n'
    shared, reduction, lead = shared_goal(content, rows, ranking)
    helpers.update(shared)
    source += DOC + 'open Set Filter Cardinal\nset_option maxHeartbeats 800000\n'
    source += '\n'.join(helpers.values()) + '\n' + text
    source += f"""
theorem witness : ∃ (X : Type) (_ : TopologicalSpace X), {result} := by
  obtain ⟨X, t, a, b, c, d, e, f⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp5490.proved
  exact ⟨X, t, polish X a b c d e f⟩
#print axioms witness
"""
    exclusions = exclusion_rules(extra, events, goals)
    verify('Consequences', source + reduction + declarations(content, exclusions), direct)
    return lead, exclusions


def measure(content, rules, direct=True):
    goals, sources = targets(content)
    print('Queries and sources', len(goals), len(sources), flush=True)
    with closing(Theory(content)) as base:
        extra = [r for r in rules if not base.entails([(p, True) for p in r.premises],
                                                       [(r.conclusion, True)])]
        before = expand(base, sources, content.properties)
        baseline_matches, _ = obligations(base, before, goals)
        print('Extra rules', len(extra), flush=True)
    with closing(Theory(content)) as incremental:
        initial, events, live = watch(incremental, goals, extra)
    with closing(Theory(content)) as cold:
        for r in extra:
            cold.solver.add_clause(clause(cold, r))
        if live != {q for q, facts in goals.items() if cold.consistent(facts)}:
            raise ValueError('Incremental replay disagrees with full recomputation')
        after = expand(cold, sources, content.properties)
        gains = {k: sorted(v - before[k]) for k, v in after.items() if v != before[k]}
        matches, gaps = obligations(cold, after, {q: goals[q] for q in sorted(live)})
    ranking = []
    for (key, (prop, sign)), qs in gaps.items():
        remaining = sorted(set(qs) - matches.keys())
        if remaining:
            ranking.append(dict(source=key, property=prop, sign=sign, goals=remaining))
    ranking.sort(key=lambda r: (-len(r['goals']), r['source'], r['property'], r['sign']))
    lead, exclusions = replay(content, goals, matches, ranking, extra, events, direct)
    save_obligations(gaps, matches)
    report = dict(lead=lead, exclusions=[asdict(r) for r in exclusions],
                  queries=len(goals), open_rows=sum('/' not in q for q in goals),
                  named=sum(k in content.spaces for k in sources), anonymous=sum(k not in content.spaces for k in sources),
                  extra=[asdict(r) for r in extra], baseline_exclusions=initial, events=events,
                  full_recheck_equal=True, gains=gains, baseline_matches=baseline_matches,
                  matches=matches, obligations=ranking)
    (OUT / 'results.json').write_text(json.dumps(report, indent=2))
    print('Excluded before/after', len(initial), len(goals) - len(live),
          'gains', sum(map(len, gains.values())), 'matches', len(matches), 'gaps', len(ranking))


def run(direct):
    OUT.mkdir(parents=True, exist_ok=True)
    content = lean_only_content(load_content())
    dyadic = embedding(content, direct)
    print('Dyadic', len(dyadic), flush=True)
    cards = list(cardinal_rules())
    idx = next(i for i, r in enumerate(cards) if 'countable-chain-condition' in r.premises)
    verify('Cardinal', HEADER + 'import TopologyByExample.Cardinals.Inequalities\n' +
           'import TopologyByExample.Spaces.BellLadderBoundedSpace\n' + DOC +
           'open TopologyByExample.Cardinals\n' + declarations(content, cards) + f"""
theorem bellBound : Cardinal.mk BellLadder.BoundedSpace ≤ Cardinal.continuum :=
  replay{idx} inferInstance BellLadder.countableChainCondition inferInstance
#print axioms bellBound
""", direct)
    print('Cardinal', len(cards), flush=True)
    total, solutions = harvest(content, direct)
    print('Harvest', total, len(solutions), flush=True)
    rules = dyadic + cards + solutions
    (OUT / 'rules.json').write_text(json.dumps([asdict(r) for r in rules], indent=2))

    measure(content, rules, direct)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lean', action='store_true')
    run(parser.parse_args().lean)
