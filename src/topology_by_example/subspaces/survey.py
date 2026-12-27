"""Mixed-pair inventory, with an explicit diagonal test and optional ordinary answers."""
from __future__ import annotations

from collections import Counter, defaultdict
from dataclasses import dataclass
from itertools import combinations, product
import csv
import json

from .. import REPO_ROOT
from .. import pair_coverage as pc
from . import REL

EXTRA_RECIPES = REPO_ROOT / 'notes/pair-completion/recipes.txt'


def _signed(name, lit):
    return ('~' if lit < 0 else '') + name


def _gap(theory, a, b, i, j):
    """Determine which direction of the ordinary existence equivalence holds.

    The diagonal gives one direction. In the other, a single SAT test checks
    if at least one side must carry *both* signs, allowing its choice to vary.
    """
    ids = theory.variables
    if not theory.solver.solve(assumptions=[i, j, -ids['proper']]):
        return 'gap'
    if 'Y.' + a[2:] in ids and 'X.' + b[2:] in ids:
        other = theory.encode([('Y.' + a[2:], i > 0), ('X.' + b[2:], j > 0)])
        if not theory.solver.solve(assumptions=[i, j, -other[0], -other[1]]):
            return 'inherited-gap'
    return 'diagonal-gap'


@dataclass(frozen=True)
class Gap:
    group: str
    status: str
    first: str
    second: str

    def ordinary(self):
        """Erase the roles, keeping signs and removing duplicate literals."""
        if self.group != 'XY':
            return None
        return tuple(sorted({(p.removeprefix('~')[2:], not p.startswith('~'))
                             for p in (self.first, self.second)}))


def survey(theory, names, rows, support, report=None, *, gaps=None, exclusions=None):
    """Scan all pairs once. Keep same-side exclusions for the upper bound only."""
    counts = defaultdict(Counter)
    conflicts = defaultdict(set)
    ids = theory.variables
    writer = csv.writer(report, delimiter='\t', lineterminator='\n') if report else None
    if writer:
        writer.writerow(['group', 'status', 'first', 'second', 'example', 'reference'])
    for a in names:
        for lit in (ids[a], -ids[a]):
            if not support[lit] and not theory.solver.solve(assumptions=[lit]):
                conflicts[lit].add(lit)
    for a, b in combinations(names, 2):
        same = a[:2] in ('X.', 'Y.') and a[:2] == b[:2]
        group = 'XY' if b.startswith('Y.') else a[:1] + 'R' if a not in REL else 'RR'
        for sa, sb in product((1, -1), repeat=2):
            i, j = sa * ids[a], sb * ids[b]
            hits = support[i] & support[j]
            if hits:
                status = 'example'
            elif not theory.solver.solve(assumptions=[i, j]):
                conflicts[i].add(j)
                conflicts[j].add(i)
                status = 'excluded'
            else:
                status = 'gap'
            if same:
                continue
            if status == 'excluded' and exclusions is not None:
                exclusions.append((theory.literals[i], theory.literals[j]))
            if status == 'gap':
                if group == 'XY':
                    status = _gap(theory, a, b, i, j)
                if gaps is not None:
                    gaps.append(Gap(group, status, _signed(a, i), _signed(b, j)))
            counts[group][status] += 1
            if writer:
                inc = rows[(hits & -hits).bit_length()-1][0] if hits else ''
                writer.writerow([group, status, _signed(a, i), _signed(b, j), str(inc),
                                 getattr(inc, 'reference', '')])
    return counts, conflicts


def gap_report(out, gaps, content=None):
    """The ordinary comparison is diagnostic. It cannot add a row to the ZFC inventory."""
    answers = {}
    if content is not None:
        answers = pc.coverage(content, extra=EXTRA_RECIPES.read_text().splitlines(),
                              queries={q for gap in gaps if (q := gap.ordinary())})
    writer = csv.writer(out, delimiter='\t', lineterminator='\n')
    writer.writerow(['group', 'status', 'first', 'second', 'ordinary', 'examples',
                     'refutations', 'open_problems', 'literature'])
    for gap in gaps:
        a = answers.get(gap.ordinary())
        info = [a.status, json.dumps(a.examples, sort_keys=True), json.dumps(a.refutations,
                sort_keys=True), ' '.join(a.open_problems), ' '.join(a.literature)] if a else [''] * 5
        writer.writerow([gap.group, gap.status, gap.first, gap.second, *info])


def write_rules(out, theory):
    """Dump the exact CNF with human-readable signs and inclusion or source references."""
    writer = csv.writer(out, delimiter='\t', lineterminator='\n')
    writer.writerow(['reference', 'disjunction'])
    for clause, label in theory.rules.items():
        writer.writerow([label, ' '.join(_signed(theory.literals[i][0], i) for i in clause)])


def write_refutations(out, theory, exclusions):
    """Recheck each mixed exclusion on the ordinary engine's independent SAT backend.

    The returned labels specify a sufficient subset of the clauses in --rules.
    A label may justify more than one clause, for example on a canonical theorem.
    """
    writer = csv.writer(out, delimiter='\t', lineterminator='\n')
    writer.writerow(['first', 'second', 'references'])
    exclusions = tuple(dict.fromkeys(exclusions))
    remaining = set(exclusions)
    for query, references in theory.refutations(exclusions):
        remaining.remove(query)
        writer.writerow([*(p if yes else '~' + p for p, yes in query),
                         json.dumps(references, ensure_ascii=False)])
    if remaining:
        raise ValueError(f'Could not reproduce exclusion {min(remaining)}')


def write_cells(out, variables, cells):
    """Keep the disjoint ordinary cubes and their projected model counts."""
    names = {i: name for name, i in variables.items()}
    writer = csv.writer(out, delimiter='\t', lineterminator='\n')
    writer.writerow(['models', 'conjunction'])
    for cube, size in cells:
        writer.writerow([size, ' '.join(_signed(names[abs(i)], i) for i in cube)])
