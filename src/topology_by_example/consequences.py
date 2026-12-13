"""Produce Lean certificates for discovered implications, reductions and witnesses."""
from __future__ import annotations

import json

from .harvesting import CATALOGUE_IMPORTS, Certificate
from .open_problems import DEFAULT_CATALOGUE_PATH
from .reconstruction import (
    _lit, canonical_rules, conjunction, existence_proof, opposite, propagate, reconstruct,
)


def implication(content, seed, wanted, extra, label):
    imports, body, dependencies = reconstruct(content, seed, wanted, extra=extra, universe=' u')
    return Certificate(label, tuple(imports), body, 'deriveProfile'), dependencies


def witness(content, problem_id, wanted, extra, label, target=None, *, catalogue=None):
    imports, body, term = existence_proof(content, problem_id, wanted, extra=extra, catalogue=catalogue)
    statement = target['lean_name'] if target else ('∃ (X : Type) (_ : TopologicalSpace X), ' + conjunction(content, wanted))
    body += f'\ntheorem result : {statement} := {term}\n'
    if target:
        imports.append(target['lean_module'])
    return Certificate(label, tuple(imports), body, 'result')


def minimize(rules, seed, wanted):
    """Deletion-minimal for unit propagation. Do not infer a mathematical minimum."""
    seed = list(seed)
    if not set(wanted) <= propagate(rules, seed).keys():
        return None
    for lit in seed.copy():
        trial = [s for s in seed if s != lit]
        if set(wanted) <= propagate(rules, trial).keys():
            seed = trial
    return seed


def reduction(content, seed, rows, questions, problems, extra, label):
    """Use one X throughout, proving the conjunction of the actual catalogue statements."""
    wanted = sorted({l for q in questions for l in rows[q]})
    imports, text, deps = reconstruct(content, seed, wanted, extra=extra, universe=' u')
    args = ' '.join(f"(a{i} : {_lit(content, *l, 'X')})" for i, l in enumerate(seed))
    text += f'theorem shared (X : Type) [TopologicalSpace X] {args} :\n    '
    text += ' ∧\n    '.join(problems[q]['lean_name'] for q in questions) + ' := by\n'
    text += '  obtain ⟨' + ', '.join(f'b{i}' for i in range(len(wanted))) + '⟩ := deriveProfile X '
    text += ' '.join(f'a{i}' for i in range(len(seed))) + '\n  exact ⟨'
    text += ',\n    '.join('⟨X, inferInstance, ' + ', '.join(f'b{wanted.index(l)}' for l in rows[q]) + '⟩'
                          for q in questions) + '⟩\n'
    imports.extend(problems[q]['lean_module'] for q in questions)
    return Certificate(label, tuple(imports), text, 'shared'), deps


def exclusions(content, goals, excluded, extra):
    """Group exclusions by a sufficient signed implication and verify the cover."""
    rules = [*canonical_rules(content), *extra]
    pending = set(excluded)
    result = []
    for q in sorted(excluded):
        if q not in pending:
            continue
        goal = goals[q]
        for missing in sorted(goal):
            wanted = [opposite(missing)]
            try:
                seed = minimize(rules, sorted(goal - {missing}), wanted)
            except ValueError:
                # The smaller set may itself be contradictory.
                continue
            if seed is None:
                continue
            core = set(seed) | {missing}
            covered = sorted(k for k in pending if core <= goals[k])
            pending.difference_update(covered)
            label = f'exclusion-{len(result)}'
            cert, deps = implication(content, seed, wanted, extra, label)
            result.append((cert, dict(kind='exclusion', premises=seed, conclusions=wanted,
                                      dependencies=deps, goals=covered)))
            break
    return result, sorted(pending)


def plan(content, rows, goals, sources, report, extra, *, limit, catalogue=None):
    """Plan proofs for complete matches, exclusion cores and cross-question bottlenecks."""
    problems = {r['id']: r
             for r in json.loads(DEFAULT_CATALOGUE_PATH.read_text())['problems']}
    rules = [*canonical_rules(content), *extra]
    items, unresolved = exclusions(content, goals, report['excluded'], extra)
    unsupported = dict(exclusions=unresolved, matches=[], reductions=[])
    for q, keys in sorted(report['matches'].items()):
        wanted = rows[q] if q in rows else sorted(goals[q])
        for key in keys:
            if key not in rows or not set(wanted) <= propagate(rules, sources[key]).keys():
                continue
            label = f'witness-{len(items)}'
            cert = witness(content, key, wanted, extra, label, problems.get(q), catalogue=catalogue)
            items.append((cert, dict(kind='witness', source=key, goal=q, conclusions=wanted)))
            break
        else:
            unsupported['matches'].append(q)
    seen = set()
    for gap in report['obligations']:
        questions = tuple(q for q in gap['goals'] if q in rows)
        if len(questions) < 2 or questions in seen or len(seen) >= limit:
            continue
        seed = sorted(sources[gap['source']] | {tuple(gap['missing'])})
        wanted = sorted({l for q in questions for l in rows[q]})
        seed = minimize(rules, seed, wanted)
        if seed is None:
            unsupported['reductions'].append(gap)
            continue
        seen.add(questions)
        cert, deps = reduction(content, seed, rows, questions, problems, extra, f'reduction-{len(seen)}')
        items.append((cert, dict(kind='sufficient condition', premises=seed, goals=questions,
                                 dependencies=deps)))
    return items, unsupported


def conditional_exclusion(content, row, goal_name, forbidden, extra, label, *, counterexample=False,
                          projection=None):
    """Exclude the witness, proving a universal or refuting an existential."""
    args = [f'a{i}' for i in range(len(row))]
    base = [(tuple(lit), arg) for lit, arg in zip(row, args) if lit[0] in content.properties]
    imports, text, deps = reconstruct(content, [lit for lit, _ in base], forbidden, extra=extra)
    target = '∃ (X : Type) (_ : TopologicalSpace X), ' + conjunction(content, forbidden)
    if projection:
        text += '\n' + projection.replace('theorem result (', 'theorem projectWitness (', 1)
    text += f'\ntheorem result (obstruction : ¬ ({target})) :\n    '
    if projection:
        if counterexample:
            text += f'{goal_name} := by\n  apply Classical.byContradiction\n'
        else:
            text += f'¬ {goal_name} := by\n'
        text += f"  intro h\n  obtain ⟨X, t, {', '.join(args)}⟩ := projectWitness h\n"
    elif counterexample:
        binders = args if row[-1][1] else args[:-1]
        text += f"{goal_name} := by\n  intro X t {' '.join(binders)}\n"
        if not row[-1][1]:
            text += f'  apply Classical.byContradiction\n  intro {args[-1]}\n'
    else:
        text += f"¬ {goal_name} := by\n  rintro ⟨X, t, {', '.join(args)}⟩\n"
    text += f"  exact obstruction ⟨X, t, deriveProfile X {' '.join(a for _, a in base)}⟩\n"
    imports.extend(CATALOGUE_IMPORTS)
    return Certificate(label, tuple(imports), text, 'result'), deps
