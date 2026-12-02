"""Query and resume the finite abstract closure of recorded constructions.

This is deduction/search evidence, not a Lean kernel certificate. Exhaustion is
relative to the selected operators, canonical lean-status facts, and fixed axiom
context. It does not establish nonexistence of a topological space.
"""
from __future__ import annotations

import argparse
from dataclasses import asdict, fields, is_dataclass
import hashlib
import json
from pathlib import Path
import time

from pysat.solvers import Solver

from .content import (
    CONTENT_DIR, CONDITION_TRANSFERS, axiom_closure, evaluate, expr_str, induced_implications,
    load_content, parse_expr,
)
from .construction_knowledge import lean_only_content
from .frontier import Node, _Bits, _CandidateEvaluator, _apply, _expr_size
from .recipe_validation import ConditionalRecipe, validate_recipe

VERSION = 1


def _jsonable(value):
    if is_dataclass(value):
        return {f.name: _jsonable(getattr(value, f.name)) for f in fields(value)
                if not f.name.startswith('_')}
    if isinstance(value, dict):
        return {str(k): _jsonable(v) for k, v in value.items()}
    if isinstance(value, (tuple, list)):
        return [_jsonable(v) for v in value]
    if isinstance(value, (set, frozenset)):
        return sorted((_jsonable(v) for v in value), key=str)
    if isinstance(value, Path):
        return str(value)
    return value


def fingerprint(content):
    """Conservatively invalidate on content or evaluator/search implementation changes."""
    digest = hashlib.sha256(json.dumps(_jsonable(content), sort_keys=True).encode())
    digest.update(json.dumps({name: list(getattr(content, name))
                              for name in ('properties', 'theorems', 'operators', 'axioms',
                                           'spaces', 'conditions', 'families')}).encode())
    digest.update(json.dumps(sorted((cid, op, rule) for (cid, op), rule
                                    in CONDITION_TRANSFERS.items())).encode())
    for path in sorted(Path(__file__).parent.glob('*.py')):
        digest.update(path.name.encode())
        digest.update(path.read_bytes())
    for name in ('lean-toolchain', 'lake-manifest.json'):
        path = content.root.parent / 'lean' / name
        if path.exists():
            digest.update(path.read_bytes())
    return digest.hexdigest()


def parse_assignment(content, text):
    """A comma-separated conjunction; contradictory literals are retained for refutation."""
    if not text.strip():
        raise ValueError('an assignment must contain at least one literal')
    result = []
    for literal in text.split(','):
        literal = literal.strip()
        prop = literal.removeprefix('~')
        if prop not in content.properties:
            raise ValueError(f'unknown property: {prop}')
        pair = (prop, not literal.startswith('~'))
        if pair not in result:
            result.append(pair)
    return tuple(result)


class Refutations:
    """Canonical implication clauses with selector-labelled SAT explanations."""

    def __init__(self, content, assume):
        self.solver = Solver(name='g4')
        self.variables = {p: i + 1 for i, p in enumerate(content.properties)}
        for cid in content.conditions:
            self.variables['?' + cid] = len(self.variables) + 1
        self.selectors = {}
        self.clauses = {}
        axioms = set(assume)
        for theorem in list(content.theorems.values()) + induced_implications(content, assume):
            if (theorem.kind != 'implication' or theorem.status != 'lean'
                    or not set(theorem.axioms) <= axioms):
                continue
            clause = [self.literal(p, v) for p, v in theorem.implication_clause()]
            clause += [-self.variables['?' + cid] for _, cid in theorem.conditions]
            self.add(clause, {'theorem': theorem.id, 'assumptions': list(theorem.axioms)})
        for cid, condition in content.conditions.items():
            for p, v in condition.implied_by:
                if p in content.properties:
                    self.add([-self.literal(p, v), self.variables['?' + cid]],
                             {'condition': cid, 'implied_by': [p, v]})
        if not self.solver.solve(assumptions=list(self.selectors)):
            self.close()
            raise ValueError('canonical implication theory is inconsistent in this context')

    def literal(self, p, v):
        n = self.variables[p]
        return n if v else -n

    def add(self, clause, label):
        selector = len(self.variables) + len(self.selectors) + 1
        self.selectors[selector] = label
        self.clauses[selector] = clause
        self.solver.add_clause([-selector, *clause])

    def refute(self, assignment):
        assumptions = [self.literal(p, v) for p, v in assignment]
        if self.solver.solve(assumptions=[*self.selectors, *assumptions]):
            return None
        core = set(self.solver.get_core())
        names = {v: k for k, v in self.variables.items()}
        return {'method': 'SAT unsatisfiable core (not a Lean certificate)',
                'query_core': [[p, v] for p, v in assignment if self.literal(p, v) in core],
                'rules': [dict(label, clause=[('' if n > 0 else '~') + names[abs(n)]
                                             for n in self.clauses[s]])
                          for s, label in self.selectors.items() if s in core]}

    def close(self):
        self.solver.delete()


class ConstructionSearch:
    """Append-only full-information states and a resumable, fair operator agenda.

    Exact state equality is the only pruning. Displayed study coordinates are
    never used for pruning. At pivot i, apply every unary operator to i and every
    binary operator to (i,j) and (j,i), j <= i. New states extend the agenda.
    """

    def __init__(self, content, *, assume=(), operators=None, recipes=()):
        assume = tuple(assume)
        self.digest = fingerprint(content)
        content = lean_only_content(content)
        self.content = content
        for lit in assume:
            if lit.removeprefix('~') not in content.axioms:
                raise ValueError(f'unknown axiom: {lit}')
        self.assume = tuple(sorted(axiom_closure(content, assume)))
        if any(('~' + a) in self.assume for a in self.assume if not a.startswith('~')):
            raise ValueError('contradictory axiom assumptions')
        available = {k for k, op in content.operators.items() if not op.stub and op.arity in (1, 2)}
        selected = available if operators is None else set(operators)
        if selected - available:
            raise ValueError(f'unknown, stub or unsupported operators: {sorted(selected - available)}')
        self.operators = tuple(sorted(selected))
        self.bits = _Bits(content)
        self.evaluator = _CandidateEvaluator(content, self.assume, 'lean', self.bits)
        self.nodes = []
        self.states = set()
        self.pivot = self.offset = self.evaluations = 0
        self.restored_cursor = False
        self.refutations = Refutations(content, self.assume)
        try:
            for sid in sorted(content.spaces):
                try:
                    validate_recipe(content, sid, self.assume)
                except ConditionalRecipe:
                    continue
                self.add_seed(sid)
            for recipe in recipes:
                self.add_seed(recipe)
        except Exception:
            self.close()
            raise

    def close(self):
        self.refutations.close()

    def _retain(self, expr, row, depth):
        if row.contradictions:
            raise ValueError(f'contradictory construction: {expr_str(expr)}: {row.contradictions}')
        state = self.bits.of(self.content, row.subject, row, 'lean')
        if state in self.states:
            return False
        self.nodes.append(Node(expr, row, depth, _expr_size(expr), state))
        self.states.add(state)
        return True

    def add_seed(self, text):
        expr = parse_expr(text)
        validate_recipe(self.content, expr, self.assume)
        return self._retain(expr, evaluate(self.content, expr, self.assume), 0)

    def _job_count(self, i):
        return sum(1 if self.content.operators[op].arity == 1 else 2 * i + 1
                   for op in self.operators)

    def _job(self):
        while self.pivot < len(self.nodes):
            offset = self.offset
            for op in self.operators:
                arity = self.content.operators[op].arity
                count = 1 if arity == 1 else 2 * self.pivot + 1
                if offset < count:
                    if arity == 1:
                        return op, [self.nodes[self.pivot]]
                    j = offset // 2
                    args = [self.nodes[self.pivot], self.nodes[j]]
                    return op, args if offset % 2 == 0 else list(reversed(args))
                offset -= count
            self.pivot += 1
            self.offset = 0
        return None

    def matches(self, assignment):
        mask = sum(1 << (2 * self.bits.prop[p] + (not v)) for p, v in set(assignment))
        return [n for n in self.nodes if n.bits & mask == mask]

    def advance(self, *, max_evaluations=100000, max_states=20000, seconds=10,
                queries=(), stop_when_found=True):
        if max_evaluations < 0 or max_states < 1 or seconds < 0:
            raise ValueError('budgets must be nonnegative; max_states must be positive')
        pending = []
        for q in queries:
            if self.refutations.refute(q) is None and not self.matches(q):
                pending.append(sum(1 << (2 * self.bits.prop[p] + (not v)) for p, v in set(q)))
        start = time.monotonic()
        used = 0
        while True:
            if stop_when_found and queries and not pending:
                return 'queries_answered'
            job = self._job()
            if job is None:
                if self._exhausted():
                    return 'exhausted'
                continue
            if len(self.nodes) >= max_states:
                return 'state_limit'
            if used >= max_evaluations:
                return 'evaluation_limit'
            if time.monotonic() - start >= seconds:
                return 'time_limit'
            op, args = job
            state = self.evaluator.apply(op, args)
            if state is None or state not in self.states:
                expr = (op, tuple(a.expr for a in args))
                row = _apply(self.content, op, args, self.assume)
                actual = self.bits.of(self.content, row.subject, row, 'lean')
                if state is not None and state != actual:
                    raise ValueError(f'compiled and canonical evaluator disagree: {expr_str(expr)}')
                if self._retain(expr, row, 1 + max(a.depth for a in args)):
                    pending = [mask for mask in pending if actual & mask != mask]
            self.offset += 1
            self.evaluations += 1
            used += 1

    def _exhausted(self):
        if self._job() is not None:
            return False
        if not self.restored_cursor:
            return True
        # A restored cursor is scheduling information, not a closure certificate.
        # Replay the finite transition agenda within advance's normal budgets
        # before allowing a negative answer. Witness queries need no such replay.
        self.pivot = self.offset = 0
        self.restored_cursor = False
        return self._job() is None

    def _trace(self, expr):
        rows = {}
        def visit(e):
            text = expr_str(e)
            if text in rows:
                return
            if isinstance(e, str):
                space = self.content.spaces[e]
                if space.operator:
                    for arg in space.args:
                        visit(arg)
            else:
                for arg in e[1]:
                    visit(arg)
            row = evaluate(self.content, e, self.assume)
            rows[text] = {p: asdict(d) for p, d in row.derivations.items() if d.status == 'lean'}
        visit(expr)
        return rows

    def answer(self, assignment, *, near=5):
        refutation = self.refutations.refute(assignment)
        if refutation is not None:
            return {'status': 'refuted', 'refutation': refutation}
        matches = self.matches(assignment)
        if matches:
            n = min(matches, key=lambda n: (n.size, n.text))
            # Replay the retained witness through the ordinary evaluator.
            validate_recipe(self.content, n.expr, self.assume)
            row = evaluate(self.content, n.expr, self.assume)
            if not all(p in row.derivations and row.derivations[p].status == 'lean'
                       and row.derivations[p].value == v for p, v in assignment):
                raise ValueError('witness replay failed')
            return {'status': 'witness', 'recipe': n.text,
                    'derivations': {p: asdict(row.derivations[p]) for p, _ in assignment},
                    'trace': self._trace(n.expr)}
        compatible, conflicting = [], []
        for n in self.nodes:
            missing, conflicts = [], []
            for p, v in assignment:
                d = n.row.derivations.get(p)
                if d is None or d.status != 'lean':
                    missing.append(('' if v else '~') + p)
                elif d.value != v:
                    conflicts.append(('' if v else '~') + p)
            item = {'recipe': n.text, 'missing': missing, 'conflicts': conflicts}
            key = (len(missing) + len(conflicts), n.size, n.text)
            (conflicting if conflicts else compatible).append((key, item))
        return {'status': 'construction_exhausted' if self._exhausted() else 'search_incomplete',
                'near_misses': [v for _, v in sorted(compatible)[:near]],
                'conflicting_recipes': [v for _, v in sorted(conflicting)[:near]]}

    def save(self, path):
        data = {'version': VERSION, 'fingerprint': self.digest, 'assume': self.assume,
                'operators': self.operators, 'pivot': self.pivot, 'offset': self.offset,
                'evaluations': self.evaluations,
                'nodes': [{'recipe': n.text, 'bits': str(n.bits), 'depth': n.depth} for n in self.nodes]}
        data['checksum'] = hashlib.sha256(json.dumps(data, sort_keys=True).encode()).hexdigest()
        path = Path(path)
        path.parent.mkdir(parents=True, exist_ok=True)
        temporary = path.with_suffix(path.suffix + '.tmp')
        temporary.write_text(json.dumps(data, indent=2) + '\n')
        temporary.replace(path)

    def restore(self, path, *, refresh=False):
        data = json.loads(Path(path).read_text())
        checksum = data.pop('checksum', None)
        if checksum != hashlib.sha256(json.dumps(data, sort_keys=True).encode()).hexdigest():
            raise ValueError('search cache checksum mismatch')
        if data.get('version') != VERSION:
            raise ValueError('unsupported search cache version')
        if tuple(data['assume']) != self.assume or tuple(data['operators']) != self.operators:
            raise ValueError('cache assumptions/operators differ; use a separate cache')
        stale = data['fingerprint'] != self.digest
        if stale and not refresh:
            raise ValueError('stale search cache; use --refresh to replay recipes and restart closure')
        if refresh:
            old_nodes, old_states = list(self.nodes), set(self.states)
            try:
                skipped = []
                for entry in data['nodes']:
                    try:
                        validate_recipe(self.content, parse_expr(entry['recipe']), self.assume)
                    except (ValueError, KeyError) as exc:
                        skipped.append({'recipe': entry['recipe'], 'reason': str(exc)})
                        continue
                    self.add_seed(entry['recipe'])
            except BaseException:
                self.nodes, self.states = old_nodes, old_states
                raise
            self.pivot = self.offset = self.evaluations = 0
            self.restored_cursor = False
            return {'refreshed': True, 'skipped': skipped}
        nodes, states = self.nodes, self.states
        self.nodes, self.states = [], set()
        try:
            for entry in data['nodes']:
                if not self.add_seed(entry['recipe']):
                    raise ValueError('duplicate cache state')
                if self.nodes[-1].bits != int(entry['bits']):
                    raise ValueError('cache state does not match canonical replay')
                self.nodes[-1].depth = entry['depth']
            if not states <= self.states:
                raise ValueError('cache omits canonical seed states')
            pivot, offset = data['pivot'], data['offset']
            if not (0 <= pivot <= len(self.nodes) and 0 <= offset <= self._job_count(pivot)):
                raise ValueError('invalid cache cursor')
            if pivot == len(self.nodes) and offset != 0:
                raise ValueError('invalid completed cache cursor')
            self.pivot, self.offset, self.evaluations = pivot, offset, data['evaluations']
            self.restored_cursor = True
        except BaseException:
            self.nodes, self.states = nodes, states
            raise
        return {'refreshed': False, 'skipped': []}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--query', action='append', default=[], help='comma-separated signed properties')
    parser.add_argument('--queries', type=Path, help='JSON list of query strings')
    parser.add_argument('--content', type=Path, default=CONTENT_DIR)
    parser.add_argument('--assume', action='append', default=[], help='explicit axiom literal; repeatable')
    parser.add_argument('--operators', help='comma-separated operator subset (empty means none)')
    parser.add_argument('--recipe', action='append', default=[], help='additional valid seed recipe')
    parser.add_argument('--cache', type=Path)
    parser.add_argument('--refresh', action='store_true')
    parser.add_argument('--max-evaluations', type=int, default=100000)
    parser.add_argument('--max-states', type=int, default=20000)
    parser.add_argument('--seconds', type=float, default=10)
    parser.add_argument('--saturate', action='store_true', help='continue beyond answered queries')
    parser.add_argument('--near', type=int, default=5)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args(argv)
    search = None
    can_checkpoint = False
    try:
        texts = list(args.query)
        if args.queries:
            batch = json.loads(args.queries.read_text())
            if not isinstance(batch, list) or not all(isinstance(q, str) for q in batch):
                raise ValueError('--queries must contain a JSON list of strings')
            texts.extend(batch)
        if not texts:
            raise ValueError('provide --query or --queries')
        if args.near < 0:
            raise ValueError('--near must be nonnegative')
        content = load_content(args.content)
        if content.problems:
            raise ValueError(f'content load errors: {content.problems}')
        queries = [parse_assignment(content, q) for q in texts]
        operators = None if args.operators is None else list(filter(None, args.operators.split(',')))
        search = ConstructionSearch(content, assume=args.assume, operators=operators)
        cache = search.restore(args.cache, refresh=args.refresh) if args.cache and args.cache.exists() else None
        can_checkpoint = True
        for recipe in args.recipe:
            search.add_seed(recipe)
        stopped = search.advance(max_evaluations=args.max_evaluations, max_states=args.max_states,
                                 seconds=args.seconds, queries=queries, stop_when_found=not args.saturate)
        results = [dict(query=text, **search.answer(q, near=args.near)) for text, q in zip(texts, queries)]
        if args.cache:
            search.save(args.cache)
        opportunities = {}
        for index, result in enumerate(results):
            for item in result.get('near_misses', []):
                expr = parse_expr(item['recipe'])
                operator = expr[0] if not isinstance(expr, str) else 'named-space'
                for literal in item['missing']:
                    entry = opportunities.setdefault((operator, literal), {'queries': set(), 'recipes': set()})
                    entry['queries'].add(index)
                    entry['recipes'].add(item['recipe'])
        ranked = sorted(({'operator': op, 'missing_literal': lit,
                          'query_indices': sorted(v['queries']), 'recipe_count': len(v['recipes'])}
                         for (op, lit), v in opportunities.items()),
                        key=lambda v: (-len(v['query_indices']), v['operator'], v['missing_literal']))
        report = {'verification': 'canonical lean-status deduction; not a new Lean kernel certificate',
                  'exhaustion_scope': 'recorded unary/binary transfer calculus, not all topological spaces',
                  'fingerprint': search.digest, 'assumptions': search.assume,
                  'operators': search.operators, 'states': len(search.nodes),
                  'evaluations': search.evaluations, 'stopped': stopped, 'cache': cache,
                  'missing_fact_opportunities': ranked,
                  'opportunity_scope': 'returned near misses only; potential gains, not proved realizations',
                  'results': results}
        output = json.dumps(report, indent=2) + '\n'
        if args.output:
            args.output.parent.mkdir(parents=True, exist_ok=True)
            args.output.write_text(output)
        else:
            print(output, end='')
    except KeyboardInterrupt:
        if search is not None and args.cache and can_checkpoint:
            search.save(args.cache)
            parser.exit(130, 'Interrupted; search checkpoint saved.\n')
        parser.exit(130, 'Interrupted; existing checkpoint left unchanged.\n')
    except (ValueError, KeyError, OSError) as exc:
        parser.error(str(exc))
    finally:
        if search is not None:
            search.close()


if __name__ == '__main__':
    main()
