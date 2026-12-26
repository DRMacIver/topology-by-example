"""Proof-producing searches and replayable recipes for the subspace survey.

The engine's assignment display is a source of *candidates*. We re-establish
the space facts and find a single embedding by its structural rule before
crediting a row. No theorem, label, or signed fact in a saved reply is trusted.
"""
from __future__ import annotations

from collections import Counter, defaultdict
import csv
from dataclasses import dataclass
import json
import re

from .. import REPO_ROOT
from ..content import expr_str
from ..construction_queries import parse_recipe
from ..pair_coverage import constructions
from ..recipe_validation import validate_unconditional_recipe
from .examples import product_slices, universal
from .theory import applies, embeddings, qualifiers

RECIPES = REPO_ROOT / 'notes/subspaces/query-recipes.tsv'


def _atom(signed, side):
    name = signed.removeprefix('~')
    if not name.startswith(side + '.'):
        raise ValueError(f'Expected {side} property: {signed}')
    return ('~' if signed.startswith('~') else '') + name[2:] + '(' + side.lower() + ')'


def query(a, b):
    """Build an existence question in the embedding direction Y → X."""
    return f"exists(x,y,{_atom(a, 'X')} & {_atom(b, 'Y')} & embeds(y,x))"


def search(engine, report, output, *, timeouts=(220, 1800), verify=None):
    """Keep complete structured replies, including failed attempts and proof metadata."""
    pending = [(r['first'], r['second']) for r in csv.DictReader(report, delimiter='\t')
               if r['group'] == 'XY' and r['status'].endswith('gap')]
    for ms in timeouts:
        retry = []
        counts = Counter()
        for a, b in pending:
            text = query(a, b)
            try:
                result = engine.run(text, timeout_ms=ms, sweep_axioms=False, max_witnesses=1)
            except (RuntimeError, ValueError, TimeoutError) as exc:
                if 'timed out' not in str(exc).lower():
                    raise
                result = {'status': 'timeout', 'error': str(exc)}
            entry = dict(first=a, second=b, query=text, timeout_ms=ms, result=result)
            if verify is not None and result['status'] in ('yes', 'no'):
                ok, log = verify(result['proof']['lean'])
                entry.update(verified=ok, verification_log=log)
            print(json.dumps(entry), file=output, flush=True)
            if entry.get('verified') is False:
                raise ValueError(f'Lean rejected the proof for {text}: {log}')
            counts[result['status']] += 1
            if result['status'] in ('unknown', 'timeout'):
                retry.append((a, b))
        yield ms, counts
        pending = retry
        if not pending:
            break


def _recipe(display):
    """Normalise the query printer's infix sums and products, innermost first."""
    stack = ['']
    for token in re.split(r'([()])', display):
        if token == '(':
            stack.append('')
        elif token == ')':
            if len(stack) == 1:
                raise ValueError(f'Unbalanced expression {display!r}')
            inner = stack.pop()
            if match := re.fullmatch(r'(.+) (×|\+) (.+)', inner):
                op = 'product' if match[2] == '×' else 'sum'
                stack[-1] += f'{op}({match[1]},{match[3]})'
            else:
                stack[-1] += f'({inner})'
        else:
            stack[-1] += token
    if len(stack) != 1:
        raise ValueError(f'Unbalanced expression {display!r}')
    return expr_str(parse_recipe(stack[0])).replace(' ', '')


def save_recipes(replies, out):
    """Group successful queries by the *ordered* pair of displayed operands.

    Preserve the actual goals too, so replay fails loudly if any stops following.
    More elaborate expressions outside the recipe language need a separate argument.
    """
    groups = defaultdict(set)
    for line in replies:
        entry = json.loads(line)
        result = entry['result']
        if entry.get('verified') is False or result.get('status') != 'yes' or result.get('axioms'):
            continue
        proof = result.get('proof')
        if not proof or not proof.get('lean'):
            continue
        assignment = dict(proof['witness_assignments'])
        x, y = _recipe(assignment['x']), _recipe(assignment['y'])
        groups[x, y].add((entry['first'], entry['second']))
    writer = csv.writer(out, delimiter='\t', lineterminator='\n')
    writer.writerow(['ambient', 'subspace', 'goals'])
    for (x, y), goals in sorted(groups.items()):
        writer.writerow([x, y, ' '.join(f'{a},{b}' for a, b in sorted(goals))])


@dataclass(frozen=True)
class Recipe:
    ambient: str
    subspace: str
    goals: tuple[tuple[str, str], ...]


def load_recipes(stream):
    for r in csv.DictReader(stream, delimiter='\t'):
        goals = tuple(tuple(pair.split(',')) for pair in r['goals'].split())
        if not goals:
            raise ValueError(f'No query goals: {r}')
        for a, b in goals:
            query(a, b)  # Check the role of each sign.
        yield Recipe(r['ambient'], r['subspace'], goals)


def _arguments(term):
    return tuple(expr_str(a).replace(' ', '') for a in term[1]) if isinstance(term, tuple) else ()


def structural_embedding(x, y, kb, source_facts=None, *, operands=None):
    """Recover one embedding, never taking the union of two sets of qualifiers."""
    ambient, subspace = parse_recipe(x), parse_recipe(y)
    if ambient == subspace:
        return 'identity', ('~proper',)
    if isinstance(ambient, tuple):
        op, args = ambient
        names = _arguments(ambient)
        for rule in embeddings(kb['operator_relations']):
            if (rule['operator'] == op and applies(rule, names, operands or {})
                    and args[rule['arg_index']] == subspace):
                return rule['id'], tuple(qualifiers(rule))
        if op == 'product' and operands is not None:
            for inc in product_slices(x, names, operands):
                if inc.subspace == y:
                    return inc.reference, tuple(inc.signs.split())
    for rule in embeddings(kb['concrete_relations']):
        if rule['target'] == x and rule['source'] == y and applies(rule, (), {}):
            return rule['id'], tuple(qualifiers(rule))
    if source_facts is not None:
        for inc in universal({y: source_facts}, kb):
            if inc.ambient == x:
                return inc.reference.removeprefix('query/'), tuple(inc.signs.split())
    raise ValueError(f'No unconditional embedding rule for {y} in {x}')


def replay_recipes(content, ordinary, profiles, kb, recipes):
    """Re-evaluate the expressions on the ordinary theory, before the inclusion step."""
    recipes = tuple(recipes)
    operands = {v for r in recipes for v in (r.ambient, r.subspace)}
    # The other summand or factor can determine existence or the image signs.
    # Check its own profile, even when it appears nowhere else in the report.
    for r in recipes:
        if r.ambient != r.subspace:
            operands.update(_arguments(parse_recipe(r.ambient)))
    for op in sorted(operands):
        validate_unconditional_recipe(content, parse_recipe(op))
    rows = constructions(content, ordinary, profiles, operands)
    for r in recipes:
        name, signs = structural_embedding(r.ambient, r.subspace, kb, rows[r.subspace],
                                           operands=rows)
        for pair in r.goals:
            for signed, key in zip(pair, (r.ambient, r.subspace), strict=True):
                fact = signed.removeprefix('~')[2:], not signed.startswith('~')
                if fact not in rows[key]:
                    raise ValueError(f'Cannot replay {signed} on {key} for {pair}')
        yield r, name, signs, rows[r.ambient], rows[r.subspace]
