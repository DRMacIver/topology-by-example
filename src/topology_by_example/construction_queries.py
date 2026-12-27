"""Validated construction-query inputs from saved study inventories.

Inventory rows and witness labels are suggestions, not evidence. This loader
replays recipes against an isolated Lean-status content view before omitting
any query. Source refutations and source-supported property claims cannot
remove a candidate. No SAT enumeration, construction expansion or Lean build
runs here.
"""
from __future__ import annotations

from collections import Counter
from dataclasses import dataclass, replace
import json
import re
from pathlib import Path
from typing import Any

from .catalogue_recipes import solution_id, solution_ids, with_carriers
from .construction_knowledge import lean_only_content
from .content import Content, Expr, axiom_closure, evaluate, expr_str
from .frontier import _expr_size
from .profile_seeds import witness_values
from .recipe_validation import validate_recipe


@dataclass(frozen=True)
class StudyInventoryQueries:
    """Remaining inputs plus an audit of the recipes replayed to obtain them.

    ``patterns`` and ``queries`` are aligned and contain only remaining rows.
    ``witnesses`` records current re-evaluated coverage, not inventory claims.
    Counts distinguish raw row records from unique merged candidate patterns.
    """

    properties: tuple[str, ...]
    patterns: tuple[str, ...]
    queries: tuple[str, ...]
    recipes: tuple[str, ...]
    witnesses: dict[str, str]
    skipped_recipes: tuple[dict[str, Any], ...]
    stale_witnesses: tuple[dict[str, Any], ...]
    counts: dict[str, int]


def _strings(value: Any, field: str) -> list[str]:
    if not isinstance(value, list) or any(not isinstance(item, str) for item in value):
        raise ValueError(f'{field} must be a list of strings')
    return value


def _pattern(value: Any, width: int, field: str) -> str:
    if not isinstance(value, str) or len(value) != width or set(value) - {'0', '1'}:
        raise ValueError(f'{field} must be a {width}-character binary pattern')
    return value


def parse_recipe(text: str) -> Expr:
    """Parse a complete recipe without discarding punctuation or truncated input.

    Names, arities and existence are checked separately by ``validate_recipe``.
    Source-like identifiers reach that check unchanged at every nesting depth;
    their spelling alone never decides whether they are canonical spaces.
    """
    tokens = re.findall(r'[A-Za-z0-9-]+|\S', text)
    position = 0

    def invalid() -> ValueError:
        return ValueError(f'invalid recipe syntax: {text.strip()!r}')

    def parse() -> Expr:
        nonlocal position
        if position == len(tokens) or not re.fullmatch(r'[A-Za-z0-9-]+', tokens[position]):
            raise invalid()
        name = tokens[position]
        position += 1
        if position == len(tokens) or tokens[position] != '(':
            return name
        position += 1
        args = [parse()]
        while position < len(tokens) and tokens[position] == ',':
            position += 1
            args.append(parse())
        if position == len(tokens) or tokens[position] != ')':
            raise invalid()
        position += 1
        expr = name, tuple(args)
        if name == 'solution':
            # A proved existential is a leaf, including inside a compound.
            # Its public spelling also round-trips through search checkpoints.
            label = expr_str(expr)
            solution_id(label)  # validate the complete argument
            return label
        return expr

    expression = parse()
    if position != len(tokens):
        raise invalid()
    return expression


def load_recipe_file(path: str | Path) -> tuple[str, ...]:
    """Read normalized recipes, one per nonblank, non-comment UTF-8 line.

    A comment starts with ``#`` after leading whitespace. Syntax errors include
    the file and line number. The caller must still validate recipe existence
    under its current content and axiom context before adding any seed.
    """
    path = Path(path)
    recipes: dict[str, None] = {}
    for line_number, line in enumerate(path.read_text(encoding='utf-8').splitlines(), 1):
        text = line.strip()
        if not text or text.startswith('#'):
            continue
        try:
            recipe = expr_str(parse_recipe(text))
        except (ValueError, KeyError) as exc:
            raise ValueError(f'{path}:{line_number}: {exc}') from exc
        recipes.setdefault(recipe, None)
    return tuple(recipes)


def load_study_inventory(content: Content, path: str | Path, *, assume=()) -> StudyInventoryQueries:
    """Replay an inventory in a fresh isolated Lean-only knowledge view."""
    view = with_solution_seeds(content, requested_solutions((), path))
    return _load_study_inventory(lean_only_content(view), path, assume=assume)


def requested_solutions(recipes, inventory_path=None) -> tuple[str, ...]:
    """Collect proof leaves from actual recipe fields, never from saved evidence."""
    ids = set()
    if inventory_path is not None:
        *_, requests = _inventory_inputs(inventory_path)
        recipes = (*recipes, *requests)
    for text in recipes:
        if 'solution' in text:
            try:
                ids.update(solution_ids(expr_str(parse_recipe(text))))
            except ValueError:
                # The inventory reader reports individual malformed suggestions.
                continue
    return tuple(sorted(ids))


def fresh_catalogue(content):
    """Recheck statement and award files even when a caller reuses its Content."""
    from .reconstruction import catalogue_rows

    # The per-Content memo uses directory mtimes, unchanged by in-place edits.
    return catalogue_rows(replace(content))


def with_solution_seeds(content, ids, *, catalogue=None):
    """Give the search private carriers for just the requested proved statements.

    Unavailable proofs stay unknown to ordinary recipe validation. In particular,
    a partial award, a refutation or a saved pattern supplies no carrier.
    """
    if not ids:
        return content
    if catalogue is None:
        catalogue = fresh_catalogue(content)
    rows, records = catalogue
    proved = [pid for pid in ids if pid in rows and pid in records and records[pid].side == 'proved']
    return with_carriers(content, catalogue, proved, key_for=lambda pid: f'solution({pid.lower()})')


def study_values(content, expression, row, required, assume=()):
    """Match the replay rules for a standalone proof and for a construction."""
    if not assume and isinstance(expression, str) and solution_id(expression):
        from .reconstruction import reconstructed_values

        # Bare proofs use exactly check_solution's unguarded calculus. A compound
        # can also exploit the carrier's independently established conditions.
        facts = content.spaces[expression].values
        return reconstructed_values(content, [(p, v.bool_value) for p, v in facts.items()])
    return witness_values(content, expression, row, required)


def _inventory_inputs(path):
    data = json.loads(Path(path).read_text(encoding='utf-8'))
    if not isinstance(data, dict):
        raise ValueError('study inventory must be a JSON object')
    properties = _strings(data.get('properties'), 'properties')
    if not properties or len(set(properties)) != len(properties):
        raise ValueError('study properties must be nonempty and distinct')
    ambient = _strings(data.get('ambient', []), 'ambient')
    if len(set(ambient)) != len(ambient):
        raise ValueError('ambient properties must be distinct')
    rows = data.get('rows')
    if not isinstance(rows, list):
        raise ValueError('rows must be a list of objects')
    patterns: dict[str, None] = {}
    claims: list[tuple[str, str]] = []
    requests: dict[str, set[str]] = {}

    def request(recipe: str, origin: str) -> None:
        requests.setdefault(recipe, set()).add(origin)

    for index, row in enumerate(rows):
        if not isinstance(row, dict):
            raise ValueError(f'rows[{index}] must be an object')
        pattern = _pattern(row.get('pattern'), len(properties), f'rows[{index}].pattern')
        patterns.setdefault(pattern, None)
        for name in ('verified_witnesses', 'source_supported_witnesses'):
            for recipe in _strings(row.get(name, []), f'rows[{index}].{name}'):
                request(recipe, name)
                if name == 'verified_witnesses':
                    claims.append((pattern, recipe))
    source_refuted = _strings(data.get('source_refuted_rows', []), 'source_refuted_rows')
    for index, pattern in enumerate(source_refuted):
        patterns.setdefault(_pattern(pattern, len(properties), f'source_refuted_rows[{index}]'), None)
    for recipe in _strings(data.get('witness_recipes', []), 'witness_recipes'):
        request(recipe, 'witness_recipes')
    incomplete = data.get('incomplete_witnesses', {})
    if not isinstance(incomplete, dict):
        raise ValueError('incomplete_witnesses must be an object')
    for recipe, missing in incomplete.items():
        # These lists are checked for shape only: missingness is re-evaluated.
        if not isinstance(recipe, str):
            raise ValueError('incomplete_witnesses keys must be recipe strings')
        _strings(missing, f'incomplete_witnesses[{recipe!r}]')
        request(recipe, 'incomplete_witnesses')

    return properties, ambient, rows, patterns, source_refuted, claims, requests


def _load_study_inventory(content: Content, path: str | Path, *, assume=()) -> StudyInventoryQueries:
    """Convert an existing inventory into current queries and canonical recipe seeds.

    Row duplicates and overlap with ``source_refuted_rows`` merge by pattern,
    preserving first occurrence order. All candidate property assignments are
    validated; stored counts, frontier claims and missing-property lists never
    establish a fact. Candidate recipes come from saved ``witness_recipes``,
    row witness lists and ``incomplete_witnesses`` keys. Invalid, unavailable or
    conditional recipes are reported and skipped using ``validate_recipe``.

    Every valid normalized recipe is retained as a seed: equal study patterns
    can differ on useful intermediate properties and side conditions. The
    cheapest recipe by expression size, normalized length and text is selected
    only for current coverage reporting. The search independently evaluates and
    prunes seeds by their full states when loading them.
    """
    properties, ambient, rows, patterns, source_refuted, claims, requests = _inventory_inputs(path)
    background = [p for p in ambient if p not in properties]
    required = properties + background
    unknown = [prop for prop in required if prop not in content.properties]
    if unknown:
        raise ValueError(f'unknown study properties: {unknown}')
    if any(bit == '0' and p in ambient for pattern in patterns for p, bit in zip(properties, pattern)):
        raise ValueError('inventory pattern contradicts ambient properties')

    assume = tuple(assume)
    for literal in assume:
        if not isinstance(literal, str) or literal.removeprefix('~') not in content.axioms:
            raise ValueError(f'unknown axiom: {literal}')
    assumptions = axiom_closure(content, assume)
    if any('~' + a in assumptions for a in assumptions if not a.startswith('~')):
        raise ValueError('contradictory axiom assumptions')
    view = content
    normalized: dict[str, str] = {}
    skipped: list[dict[str, Any]] = []
    candidates: dict[str, tuple[Any, dict[str, bool]]] = {}
    for text, origins in requests.items():
        try:
            expression = parse_recipe(text)
            name = expr_str(expression)
            validate_recipe(view, expression, assumptions)
        except (ValueError, KeyError) as exc:
            skipped.append({'recipe': text, 'origins': sorted(origins), 'reason': str(exc)})
            continue
        normalized[text] = name
        if name in candidates:
            continue
        row = evaluate(view, expression, assumptions)
        if row.contradictions:
            raise ValueError(f'contradictory inventory recipe: {name}: {row.contradictions}')
        values = study_values(view, expression, row, required, assumptions)
        candidates[name] = (expression, values)

    stale: list[dict[str, Any]] = []
    for pattern, text in dict.fromkeys(claims):
        name = normalized.get(text)
        if name is None:
            stale.append({'pattern': pattern, 'recipe': text, 'reason': 'recipe unavailable'})
            continue
        values = candidates[name][1]
        missing = [p for p in required if p not in values]
        conflicts = [('' if bit == '1' else '~') + p for p, bit in zip(properties, pattern)
                     if p in values and values[p] != (bit == '1')]
        conflicts.extend(p for p in background if values.get(p) is False)
        if missing or conflicts:
            stale.append({'pattern': pattern, 'recipe': name, 'missing': missing,
                          'conflicts': conflicts})

    def cost(name: str):
        return _expr_size(candidates[name][0]), len(name), name

    seeds = set(candidates)
    best: dict[str, str] = {}
    for name, (_, values) in candidates.items():
        if any(p not in values for p in required) or any(not values[p] for p in ambient):
            continue
        pattern = ''.join('1' if values[p] else '0' for p in properties)
        if pattern not in best or cost(name) < cost(best[pattern]):
            best[pattern] = name
    witnesses = {pattern: best[pattern] for pattern in patterns if pattern in best}
    remaining = tuple(pattern for pattern in patterns if pattern not in witnesses)
    queries = tuple(','.join([*(('' if bit == '1' else '~') + p
                                for p, bit in zip(properties, pattern)), *background])
                    for pattern in remaining)
    return StudyInventoryQueries(
        properties=tuple(properties), patterns=remaining, queries=queries,
        recipes=tuple(sorted(seeds, key=cost)), witnesses=witnesses,
        skipped_recipes=tuple(skipped), stale_witnesses=tuple(stale),
        counts={'row_records': len(rows), 'source_refuted_records': len(source_refuted),
                'candidate_patterns': len(patterns),
                'duplicate_patterns_merged': len(rows) + len(source_refuted) - len(patterns),
                'verified_rows': len(witnesses), 'query_rows': len(remaining),
                'seed_recipes': len(seeds), 'skipped_recipes': len(skipped),
                'stale_witness_claims': len(stale)},
    )


def format_summary(report: dict[str, Any], *, max_results: int = 10) -> str:
    """Format a short human companion to a construction JSON report.

    The JSON report remains authoritative and complete. This function performs
    no deductions and does not turn a budget stop into an exhaustion claim.
    """
    if max_results < 0:
        raise ValueError('max_results must be nonnegative')
    results = report.get('results', [])
    counts = Counter(item['status'] for item in results)
    lines = [f"{len(results)} queries: " + ', '.join(f'{n} {status}' for status, n in sorted(counts.items()))
             if results else '0 queries.']
    lines.append(f"Stopped: {report.get('stopped', 'not reported')}; "
                 f"states: {report.get('states', 'not reported')}; "
                 f"evaluations: {report.get('evaluations', 'not reported')}.")
    for item in results[:max_results]:
        suffix = f" — {item['recipe']}" if item['status'] == 'witness' else ''
        lines.append(f"{item['status']}: {item['query']}{suffix}")
    if len(results) > max_results:
        lines.append(f'{len(results) - max_results} further results are in the JSON report.')
    if report.get('lean_proof'):
        lines.append(f"Lean proofs: {report['lean_proof']['source']} (generated; not yet checked).")
    lines.append('Evidence is canonical deduction, not a new Lean certificate; '
                 'construction exhaustion is not topological nonexistence.')
    return '\n'.join(lines) + '\n'
