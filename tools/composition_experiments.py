"""Compare candidate rules against catalogue profiles using incremental SAT."""
from collections import defaultdict
from contextlib import closing
from dataclasses import dataclass
from pathlib import Path
import sqlite3


ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / 'lean/TopologyByExample'
OUT = ROOT / 'work/composition'

@dataclass(frozen=True)
class Rule:
    source: str
    premises: tuple[str, ...]
    conclusion: str
    proof: str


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
