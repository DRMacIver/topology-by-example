"""Audit both directions across a vocabulary boundary and all positive pairs within it.

For each choice of premises, one backbone computation gives all forced
conclusions. For each other literal, intersect the premise support with the
opposite literal's support. Each bit stands for a single verified profile.
Only the remaining questions need the more expensive conditional search.
"""
from __future__ import annotations

import csv
import json
from collections import Counter
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass
from itertools import chain, combinations
from pathlib import Path

from .pair_coverage import Answer, Assignment, Literal, Theory, assignments, coverage, write_csv
from .profile_dag import TheoryCNF, extract_theory_cnf
from .sat_projection import checked_slice, project_zfc, write_cnf


def _name(lit: Literal) -> str:
    return ('' if lit[1] else '~') + lit[0]


def _counterexample(premises: tuple[str, ...], conclusion: Literal) -> Assignment:
    """Canonicalise the three possible readings of the same all-positive triple."""
    prop, sign = conclusion
    return tuple(sorted([*((p, True) for p in premises), (prop, not sign)]))


@dataclass
class Row:
    premises: tuple[str, ...]
    impossible: bool
    witnessed: bool
    forced: set[Literal]
    pending: set[Literal]


def implications(theory: Theory, support: Mapping[Literal, int], properties: Iterable[str],
                 focus: Sequence[str], answers: dict[Assignment, Answer]) -> list[Row]:
    """Extend answers with open signed questions, without materialising all implications."""
    properties = sorted(properties)
    selected = set(focus)
    if not selected or len(selected) != len(focus) or not selected.issubset(properties):
        raise ValueError('Expected distinct known properties and a nonempty focus')
    rows = []
    for premises in chain(combinations(properties, 1), combinations(sorted(focus), 2)):
        facts = tuple((p, True) for p in premises)
        hits = support.get(facts[0], 0)
        if len(premises) == 2:
            hits &= support.get(facts[1], 0)
        blocked = not theory.solver.solve(assumptions=theory.encode(facts))
        row = Row(premises, blocked, bool(hits), set(), set())
        rows.append(row)
        if blocked:
            if hits:
                raise ValueError(f'Witness of impossible premises {premises}')
            continue
        forced = theory.consequences(facts)
        for p in properties:
            if p in premises or (premises[0] not in selected and p not in selected):
                continue
            for sign in (True, False):
                lit = p, sign
                if lit in forced:
                    row.forced.add(lit)
                elif not hits & support.get((p, not sign), 0):
                    row.pending.add(lit)
                    answers.setdefault(_counterexample(premises, lit), Answer())
    return rows


def _resolve_cases(row: Row, answers: Mapping[Assignment, Answer]) -> Row:
    """Promote a result only when it covers both sides of the same hypothesis."""
    forced, pending = row.forced.copy(), set()
    for lit in row.pending:
        status = answers[_counterexample(row.premises, lit)].status
        if status in ('impossible', 'impossible by cases'):
            forced.add(lit)
        elif status not in ('witness', 'witness by cases'):
            pending.add(lit)
    return Row(row.premises, row.impossible, row.witnessed, forced, pending)


def _case_evidence(path: Path, answers: Mapping[Assignment, Answer]) -> None:
    """Save the actual pair of opposite assumptions used for each proof by cases."""
    with path.open('w', encoding='utf8', newline='') as out:
        writer = csv.writer(out, lineterminator='\n')
        writer.writerow(['assignment', 'result', 'assumption', 'if_true', 'if_false'])
        for q, a in sorted(answers.items()):
            if a.status not in ('witness by cases', 'impossible by cases'):
                continue
            data = a.examples if a.status == 'witness by cases' else a.refutations
            ax = min(k for k in data if k and ',' not in k and '~' + k in data)
            writer.writerow([' '.join(map(_name, q)), a.status, ax,
                             json.dumps(data[ax]), json.dumps(data['~' + ax])])


_EVIDENCE_FIELDS = ('example_under', 'example', 'excluded_under', 'exclusion_rules',
                    'open_problems', 'literature')


def _evidence(a: Answer) -> tuple[str, ...]:
    """Give one representative on each available side, preserving its hypotheses."""
    def representative(evidence):
        # Prefer a single hypothesis, then a shorter explanation.
        return min(evidence, key=lambda a: (a.count(','), len(evidence[a]), len(a), a), default='')

    ex, no = representative(a.examples), representative(a.refutations)
    return (a.status, ex, a.examples.get(ex, ''), no, ' | '.join(a.refutations.get(no, ())),
            ' '.join(a.open_problems), ' '.join(a.literature))


def _paired_questions(path: Path, rows: Sequence[Row], answers: Mapping[Assignment, Answer]) -> None:
    """Group open conclusions with the same premises and a sample of evidence on each side."""
    with path.open('w', encoding='utf8', newline='') as out:
        writer = csv.writer(out, delimiter='\t', lineterminator='\n')
        writer.writerow(['premises', 'open_conclusions', 'counterexample_status', *_EVIDENCE_FIELDS])
        for raw in rows:
            if len(raw.premises) != 2:
                continue
            row = _resolve_cases(raw, answers)
            groups = {}
            for lit in sorted(row.pending):
                a = answers[_counterexample(row.premises, lit)]
                groups.setdefault(_evidence(a), []).append(_name(lit))
            for evidence, conclusions in groups.items():
                writer.writerow([' '.join(row.premises), ' '.join(conclusions), *evidence])


def report(directory: Path, rows: Sequence[Row], answers: Mapping[Assignment, Answer],
           properties: Iterable[str], focus: Sequence[str]) -> dict:
    """Record signed consequences as increments over single-premise consequences."""
    by_single = {}
    selected = set(focus)
    n = len(set(properties))
    totals = Counter()
    _case_evidence(directory / 'cases.csv', answers)
    _paired_questions(directory / 'paired-open.tsv', rows, answers)
    with (directory / 'implications.tsv').open('w', encoding='utf8', newline='') as out, \
            (directory / 'open.csv').open('w', encoding='utf8', newline='') as gaps:
        writer = csv.writer(out, delimiter='\t', lineterminator='\n')
        writer.writerow(['premises', 'status', 'additional_consequences', 'open_conclusions'])
        questions = csv.writer(gaps, lineterminator='\n')
        questions.writerow(['premises', 'conclusion', 'counterexample_status', 'examples',
                             'exclusions', 'open_problems', 'literature'])
        for raw in rows:
            row = _resolve_cases(raw, answers)
            ps = row.premises
            names = ' '.join(ps)
            if row.impossible:
                totals[f'{len(ps)} impossible'] += 1
                writer.writerow([names, 'impossible', '-', '-'])
                continue
            if len(ps) == 1:
                by_single[ps[0]] = row.forced
                inherited = set()
            else:
                inherited = by_single[ps[0]] | by_single[ps[1]]
            state = 'witnessed' if row.witnessed else 'unwitnessed'
            writer.writerow([names, state, ' '.join(sorted(map(_name, row.forced - inherited))) or '-',
                             ' '.join(sorted(map(_name, row.pending))) or '-'])
            for sign in (True, False):
                key = f"{len(ps)} {'positive' if sign else 'negative'}"
                width = n - len(ps) if ps[0] in selected else len(selected)
                proved = sum(s == sign for _, s in row.forced)
                pending = sum(s == sign for _, s in row.pending)
                totals[key + ' proved'] += proved
                totals[key + ' open'] += pending
                totals[key + ' refuted'] += width - proved - pending
            for lit in sorted(row.pending):
                a = answers[_counterexample(ps, lit)]
                questions.writerow([names, _name(lit), a.status, json.dumps(a.examples, sort_keys=True),
                                    json.dumps(a.refutations, sort_keys=True), ' '.join(a.open_problems),
                                    ' '.join(a.literature)])
    with (directory / 'open.csv').open(encoding='utf8', newline='') as source, \
            (directory / 'single-open.csv').open('w', encoding='utf8', newline='') as out:
        csv.writer(out, lineterminator='\n').writerows(
            row for row in csv.reader(source) if ' ' not in row[0])
    return dict(sorted(totals.items()))


def complete_profiles(properties: Sequence[str], keys: Sequence[str],
                      support: Mapping[Literal, int]) -> dict[int, str]:
    """Keep the first complete witness for each realised bit string."""
    live = (1 << len(keys)) - 1
    masks = []
    for p in properties:
        yes, no = support.get((p, True), 0), support.get((p, False), 0)
        if yes & no:
            raise ValueError(f'Inconsistent profile for {p}')
        live &= yes | no
        masks.append(yes)
    profiles = {}
    while live:
        bit = live & -live
        live ^= bit
        row = sum(1 << i for i, mask in enumerate(masks) if mask & bit)
        profiles.setdefault(row, keys[bit.bit_length() - 1])
    return profiles


def _save_profiles(path: Path, coords: Sequence[str], rows: Iterable[int],
                   examples: Mapping[int, str]) -> None:
    with path.open('w', encoding='utf8', newline='') as out:
        writer = csv.writer(out, lineterminator='\n')
        writer.writerow(['status', 'example', *coords])
        for row in sorted(rows):
            status = 'witness' if row in examples else 'open'
            writer.writerow([status, examples.get(row, ''), *(row >> i & 1 for i in range(len(coords)))])


def projection(directory: Path, source: TheoryCNF, focus: Sequence[str], split: Sequence[str],
               keys: Sequence[str], support: Mapping[Literal, int], limit: int, *,
               slice_rows: dict[Assignment, Answer] | None = None) -> dict:
    """Produce the symbolic projection and enumerate the all-positive slice if requested."""
    coords = [*focus, *split]
    reduced = project_zfc(source, coords)
    write_cnf(reduced, directory / 'projection.cnf')
    profiles = complete_profiles(coords, keys, support)
    for clause in reduced.zfc_clauses:
        positive = sum(1 << (i - 1) for i in clause if i > 0)
        negative = sum(1 << (-i - 1) for i in clause if i < 0)
        if any(not row & positive and row & negative == negative for row in profiles):
            raise RuntimeError(f'Witness contradicts projection at {clause}')
    _save_profiles(directory / 'witnesses.csv', coords, profiles, profiles)
    stats = {'coordinates': len(coords), 'clauses': len(reduced.zfc_clauses),
             'complete': len(profiles), 'candidates': reduced.count_zfc()[0]}
    if split:
        rows = checked_slice(source, reduced, split, limit)
        fixed = ((1 << len(split)) - 1) << len(focus)
        examples = {mask ^ fixed: k for mask, k in profiles.items() if mask & fixed == fixed}
        if not examples.keys() <= set(rows):
            raise RuntimeError('Witness absent from the projected slice')
        _save_profiles(directory / 'slice.csv', focus, rows, examples)
        if slice_rows is not None:
            # Use exactly the order of slice.csv. A witness must cover all coordinates
            # together, including the split literals suppressed in that file.
            for mask in sorted(rows):
                q = tuple(sorted((p, bool((mask | fixed) & (1 << i))) for i, p in enumerate(coords)))
                slice_rows[q] = Answer(examples={'': examples[mask]} if mask in examples else {})
        stats.update(slice=list(split), slice_complete=len(examples), slice_candidates=len(rows))
    return stats


def slice_evidence(path: Path, rows: Iterable[Assignment], answers: Mapping[Assignment, Answer]) -> dict:
    """Number the positive-slice profiles from one, keeping the unconditional table separate."""
    counts = Counter()
    with path.open('w', encoding='utf8', newline='') as out:
        writer = csv.writer(out, delimiter='\t', lineterminator='\n')
        writer.writerow(['slice_row', 'status', *_EVIDENCE_FIELDS])
        for i, q in enumerate(rows, 1):
            writer.writerow([i, *_evidence(answers[q])])
            counts[answers[q].status] += 1
    return dict(sorted(counts.items()))


def write_index(path: Path, keys: Sequence[str], support: Mapping[Literal, int],
                properties: Iterable[str]) -> None:
    """The bit in position i always means the same witness across all literals."""
    masks = {_name((p, s)): hex(support.get((p, s), 0)) for p in sorted(properties)
             for s in (False, True)}
    with path.open('w', encoding='utf8') as out:
        json.dump({'examples': keys, 'support': masks}, out)


def witness(path: Path, literals: Sequence[str]) -> str | None:
    data = json.loads(path.read_text())
    hits = (1 << len(data['examples'])) - 1
    for lit in literals:
        if lit not in data['support']:
            raise SystemExit(f'Unknown literal {lit}')
        hits &= int(data['support'][lit], 16)
    return data['examples'][(hits & -hits).bit_length() - 1] if hits else None


def conditional_recipes(path: Path) -> Iterable[tuple[tuple[str, ...], str]]:
    """Read one explicit, nonempty context per extra construction."""
    with path.open(encoding='utf-8', newline='') as stream:
        rows = csv.reader(stream, delimiter='\t')
        if next(rows, None) != ['assumptions', 'recipe']:
            raise ValueError(f'{path}: expected assumptions and recipe columns')
        for i, row in enumerate(rows, 2):
            if len(row) != 2 or not row[1].strip():
                raise ValueError(f'{path}:{i}: expected assumptions and a recipe')
            terms = tuple(s.strip() for s in row[0].split(','))
            if not all(terms):
                raise ValueError(f'{path}:{i}: empty assumption')
            yield terms, row[1].strip()


def main() -> None:
    from argparse import ArgumentParser

    from . import REPO_ROOT
    from .content import load_content

    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument('--properties', type=Path, help='whitespace-separated property IDs')
    mode.add_argument('--example', nargs='+', help='query the existing index for one signed conjunction')
    parser.add_argument('--recipes', type=Path, action='append', help='add a list of construction recipes')
    parser.add_argument('--conditional-recipes', type=Path,
                        help='add a TSV of assumptions and recipes for the conditional search')
    parser.add_argument('--split', nargs='*', default=[], help='retain these properties and list the positive slice')
    parser.add_argument('--limit', type=int, default=10000, help='maximum slice size')
    parser.add_argument('--zfc-only', action='store_true', help='omit the follow-up on conditional evidence')
    args = parser.parse_args()
    index = args.out / 'support.json'
    if args.example:
        print(witness(index, args.example) or 'No recorded unconditional witness')
        return
    content = load_content()
    if content.problems:
        raise ValueError(content.problems[:10])
    focus = args.properties.read_text().split()
    coords = focus + args.split
    if (not focus or set(coords) - content.properties.keys()
            or len(set(coords)) != len(coords) or args.limit < 1):
        parser.error('expected distinct known property IDs, a nonempty focus and a positive limit')
    args.out.mkdir(parents=True, exist_ok=True)
    selected = set(focus)
    queries = (q for q in assignments(sorted(content.properties))
               if len(q) == 2 and any(p in selected for p, _ in q))
    lists = [REPO_ROOT / 'notes/pair-completion/recipes.txt',
             REPO_ROOT / 'notes/property-expansion/recipes.txt', *(args.recipes or ())]
    extra = {expr for path in lists for expr in path.read_text().splitlines() if expr}
    counting = extract_theory_cnf(content)
    rows = []
    summary = {}
    slice_rows = {}

    def inspect(theory, keys, support, answers):
        summary['profiles'] = len(keys)
        write_index(index, keys, support, content.properties)
        summary['projection'] = projection(args.out, counting, focus, args.split,
                                           keys, support, args.limit, slice_rows=slice_rows)
        rows.extend(implications(theory, support, content.properties, focus, answers))
        pending = [q for q, a in slice_rows.items() if q not in answers and a.unresolved]
        for q, rules in theory.refutations(pending):
            slice_rows[q].refutations[''] = rules
        for q, a in slice_rows.items():
            answers.setdefault(q, a)

    guarded = conditional_recipes(args.conditional_recipes) if args.conditional_recipes else ()
    answers = coverage(content, extra=extra, conditional_extra=guarded, queries=queries, progress=print,
                       inspect_profiles=inspect, counting=counting, conditional=not args.zfc_only)
    pairs = {q: a for q, a in answers.items() if len(q) == 2}
    write_csv(args.out / 'signed-pairs.csv', pairs)
    summary['conditional_search'] = not args.zfc_only
    summary['signed_pairs'] = dict(Counter(a.status for a in pairs.values()))
    if args.split:
        summary['slice_evidence'] = slice_evidence(args.out / 'slice-evidence.tsv', slice_rows, answers)
    summary['implications'] = report(args.out, rows, answers, content.properties, focus)
    text = json.dumps(summary, indent=2, sort_keys=True)
    (args.out / 'summary.json').write_text(text + '\n')
    print(text)


if __name__ == '__main__':
    main()
