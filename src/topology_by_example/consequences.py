"""Group signed consequences and report their contributing rules as data."""
from __future__ import annotations

from .reconstruction import canonical_rules, opposite, propagate, reconstruct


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
            trace = reconstruct(content, seed, wanted, extra=extra)
            result.append(dict(kind='exclusion', premises=seed, conclusions=wanted,
                               dependencies=trace.dependencies, goals=covered))
            break
    return result, sorted(pending)


def plan(content, rows, goals, sources, report, extra, *, limit):
    """Trace dependencies for complete matches, exclusion cores and cross-question bottlenecks."""
    rules = [*canonical_rules(content), *extra]
    items, unresolved = exclusions(content, goals, report['excluded'], extra)
    unsupported = dict(exclusions=unresolved, matches=[], reductions=[])
    for q, keys in sorted(report['matches'].items()):
        wanted = rows[q] if q in rows else sorted(goals[q])
        for key in keys:
            if key not in rows or not set(wanted) <= propagate(rules, sources[key]).keys():
                continue
            trace = reconstruct(content, sorted(sources[key]), wanted, extra=extra)
            items.append(dict(kind='witness', source=key, goal=q, conclusions=wanted,
                              dependencies=trace.dependencies))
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
        trace = reconstruct(content, seed, wanted, extra=extra)
        items.append(dict(kind='sufficient condition', premises=seed, goals=questions,
                          dependencies=trace.dependencies))
    return items, unsupported
