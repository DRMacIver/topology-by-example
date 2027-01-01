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
import math
import os
import tempfile
import sys
import fcntl
import heapq
import signal
from contextlib import contextmanager
from functools import cached_property

from pysat.solvers import Solver

from .content import (
    CONTENT_DIR, CONDITION_TRANSFERS, axiom_closure, evaluate, expr_str, induced_implications,
    load_content,
)
from .construction_knowledge import lean_only_content
from .construction_agenda import FairAgenda, StateAntichain
from .construction_queries import (
    _load_study_inventory, format_summary, load_recipe_file, parse_recipe,
    requested_solutions, with_solution_seeds,
)
from .frontier import Node, _Bits, _CandidateEvaluator, _apply, _expr_size
from .recipe_validation import ConditionalRecipe, validate_recipe

VERSION = 2


@contextmanager
def _defer_sigint():
    """Finish a short state mutation before delivering Ctrl-C to the caller."""
    previous = signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGINT})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK, previous)


_PRIMITIVE_TYPES = (str, int, float, bool, type(None))
_DC_FIELDS: dict[type, tuple[str, ...]] = {}


def _jsonable(value):
    cls = type(value)
    if cls in _PRIMITIVE_TYPES:
        return value
    if cls is dict:
        return {k if type(k) is str else str(k): _jsonable(v) for k, v in value.items()}
    if cls is tuple or cls is list:
        return [_jsonable(v) for v in value]
    if cls is set or cls is frozenset:
        return sorted((_jsonable(v) for v in value), key=str)
    dc = _DC_FIELDS.get(cls)
    if dc is not None:
        return {name: _jsonable(getattr(value, name)) for name in dc}
    if is_dataclass(value) and not isinstance(value, type):
        dc = tuple(f.name for f in fields(cls) if not f.name.startswith('_'))
        _DC_FIELDS[cls] = dc
        return {name: _jsonable(getattr(value, name)) for name in dc}
    if isinstance(value, Path):
        return str(value)
    if isinstance(value, dict):
        return {str(k): _jsonable(v) for k, v in value.items()}
    if isinstance(value, (tuple, list)):
        return [_jsonable(v) for v in value]
    if isinstance(value, (set, frozenset)):
        return sorted((_jsonable(v) for v in value), key=str)
    return value


_FILE_BYTES_CACHE: dict[str, tuple[tuple[int, int, int], bytes]] = {}


def _cached_read_bytes(path: Path) -> bytes:
    key = str(path)
    st = path.stat()
    stamp = (st.st_mtime_ns, st.st_size, st.st_ino)
    hit = _FILE_BYTES_CACHE.get(key)
    if hit is not None and hit[0] == stamp:
        return hit[1]
    data = path.read_bytes()
    if len(_FILE_BYTES_CACHE) >= 512:
        _FILE_BYTES_CACHE.clear()
    _FILE_BYTES_CACHE[key] = (stamp, data)
    return data


_PKG_DIR = str(Path(__file__).parent)
_PKG_PY_DIGEST_CACHE: tuple[Any, bytes] | None = None
_CONDITION_TRANSFERS_BYTES = json.dumps(
    sorted((cid, op, rule) for (cid, op), rule in CONDITION_TRANSFERS.items())
).encode()


def _pkg_py_digest() -> bytes:
    global _PKG_PY_DIGEST_CACHE
    entries = []
    with os.scandir(_PKG_DIR) as it:
        for entry in it:
            name = entry.name
            if name.endswith('.py'):
                st = entry.stat()
                entries.append((name, st.st_mtime_ns, st.st_size, st.st_ino, entry.path))
    entries.sort()
    sig = tuple((name, mtime, size, ino) for name, mtime, size, ino, _ in entries)
    if _PKG_PY_DIGEST_CACHE is not None and _PKG_PY_DIGEST_CACHE[0] == sig:
        return _PKG_PY_DIGEST_CACHE[1]
    h = hashlib.sha256()
    for name, _, _, _, path in entries:
        h.update(name.encode())
        h.update(_cached_read_bytes(Path(path)))
    out = h.digest()
    _PKG_PY_DIGEST_CACHE = (sig, out)
    return out


try:
    from ._query import json_dumps as _NATIVE_JSON_DUMPS
except ImportError:
    _NATIVE_JSON_DUMPS = None


def fingerprint(content):
    """Conservatively invalidate on content or evaluator/search implementation changes."""
    jc = _jsonable(content)
    dumped = (_NATIVE_JSON_DUMPS(jc, sort_keys=True, ensure_ascii=True, compact=False, script=False)
              if _NATIVE_JSON_DUMPS is not None else None)
    if dumped is None:
        dumped = json.dumps(jc, sort_keys=True)
    digest = hashlib.sha256(dumped.encode())
    digest.update(json.dumps({name: list(getattr(content, name))
                              for name in ('properties', 'theorems', 'operators', 'axioms',
                                           'spaces', 'conditions', 'families')}).encode())
    digest.update(_CONDITION_TRANSFERS_BYTES)
    digest.update(_pkg_py_digest())
    for name in ('lean-toolchain', 'lake-manifest.json', 'vendor/mathlib/snapshot.json'):
        path = content.root.parent / 'lean' / name
        if path.exists():
            digest.update(_cached_read_bytes(path))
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
        try:
            from ._query import SatSolver as _NativeSat
        except ImportError:
            _NativeSat = None
        self.variables = {p: i + 1 for i, p in enumerate(content.properties)}
        for cid in content.conditions:
            self.variables['?' + cid] = len(self.variables) + 1
        self.selectors = {}
        self.clauses = {}
        axioms = set(assume)
        no_axioms = not axioms
        batch = []
        batch_append = batch.append
        vars_dict = self.variables
        selectors = self.selectors
        clauses = self.clauses
        cond_vars = {cid: -vars_dict['?' + cid] for cid in content.conditions}
        next_sel = len(vars_dict) + 1
        for theorem in (*content.theorems.values(), *induced_implications(content, assume)):
            if theorem.kind != 'implication' or theorem.status != 'lean':
                continue
            t_axioms = theorem.axioms
            if t_axioms and (no_axioms or not axioms.issuperset(t_axioms)):
                continue
            clause = [vars_dict[p] if v else -vars_dict[p] for p, v in theorem.implication_clause()]
            if theorem.conditions:
                for _, cid in theorem.conditions:
                    clause.append(cond_vars[cid])
            selector = next_sel
            next_sel += 1
            selectors[selector] = {'theorem': theorem.id, 'assumptions': list(t_axioms)}
            clauses[selector] = clause
            batch_append([-selector, *clause])
        for cid, condition in content.conditions.items():
            for p, v in condition.implied_by:
                if p in content.properties:
                    clause = [-(vars_dict[p] if v else -vars_dict[p]), vars_dict['?' + cid]]
                    selector = next_sel
                    next_sel += 1
                    selectors[selector] = {'condition': cid, 'implied_by': [p, v]}
                    clauses[selector] = clause
                    batch_append([-selector, *clause])
        if _NativeSat is not None:
            self.solver = _NativeSat(batch)
        else:
            self.solver = Solver(name='g4', bootstrap_with=batch)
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


class _SearchNode(Node):
    @cached_property
    def text(self):
        return expr_str(self.expr)


class ConstructionSearch:
    """Full-state dominance and a fair, resumable operator agenda.

    Only active maximal states are expanded. Retired IDs become holes, preserving
    stable agenda IDs without keeping obsolete derivation trees in memory.
    """

    def __init__(self, content, *, assume=(), operators=None, recipes=()):
        assume = tuple(assume)
        recipes = tuple(recipes)
        if recipes:
            content = with_solution_seeds(content, requested_solutions(recipes))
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
        self.antichain = StateAntichain()
        self.agenda = FairAgenda((op, content.operators[op].arity) for op in self.operators)
        self.evaluations = self.dominated = self.generated_expansions = 0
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
        except BaseException:
            self.close()
            raise

    def close(self):
        self.refutations.close()

    @property
    def states(self):
        return set(self.antichain.active.values())

    def active_nodes(self):
        return (self.nodes[i] for i in self.antichain.active)

    @_defer_sigint()
    def _retain(self, expr, row, depth):
        if row.contradictions:
            raise ValueError(f'contradictory construction: {expr_str(expr)}: {row.contradictions}')
        state = self.bits.of(self.content, row.subject, row, 'lean')
        index = len(self.nodes)
        admission = self.antichain.insert(index, state)
        if not admission.accepted:
            self.dominated += 1
            return False
        self.nodes.append(_SearchNode(expr, row, depth, _expr_size(expr), state))
        self.agenda.append()
        self.agenda.deactivate(admission.retired)
        for retired in admission.retired:
            self.evaluator.inputs.pop(self.nodes[retired].expr, None)
            self.nodes[retired] = None
        self.dominated += len(admission.retired)
        return True

    def add_seed(self, text):
        expr = parse_recipe(text)
        validate_recipe(self.content, expr, self.assume)
        return self._retain(expr, evaluate(self.content, expr, self.assume), 0)

    @_defer_sigint()
    def _job(self):
        job = self.agenda.peek()
        if job is None:
            return None
        return job.operator, [self.nodes[i] for i in job.arguments]

    def statistics(self):
        return {'states': len(self.antichain.active), 'retired': len(self.nodes) - len(self.antichain.active),
                'dominated': self.dominated, 'evaluations': self.evaluations,
                'generated_state_expansions': self.generated_expansions,
                'max_depth': max((n.depth for n in self.active_nodes()), default=0),
                'agenda': self.agenda.progress()}

    def matches(self, assignment):
        mask = sum(1 << (2 * self.bits.prop[p] + (not v)) for p, v in set(assignment))
        return [n for n in self.active_nodes() if n.bits & mask == mask]

    def advance(self, *, max_evaluations=100000, max_states=20000, seconds=10,
                queries=(), stop_when_found=True, progress=None):
        if max_evaluations < 0 or max_states < 1 or seconds < 0 or not math.isfinite(seconds):
            raise ValueError('budgets must be nonnegative; max_states must be positive')
        pending = []
        for q in queries:
            if self.refutations.refute(q) is None and not self.matches(q):
                pending.append(sum(1 << (2 * self.bits.prop[p] + (not v)) for p, v in set(q)))
        start = time.monotonic()
        last_progress = start
        used = 0
        while True:
            now = time.monotonic()
            if progress and now - last_progress >= 1:
                progress(dict(self.statistics(), elapsed=now - start))
                last_progress = now
            if stop_when_found and queries and not pending:
                return 'queries_answered'
            job = self._job()
            if job is None:
                if self._exhausted():
                    return 'exhausted'
                continue
            if len(self.antichain.active) >= max_states:
                return 'state_limit'
            if used >= max_evaluations:
                return 'evaluation_limit'
            if time.monotonic() - start >= seconds:
                return 'time_limit'
            op, args = job
            state = self.evaluator.apply(op, args)
            novel = state is None or self.antichain.dominator(state) is None
            if novel:
                expr = (op, tuple(a.expr for a in args))
                row = _apply(self.content, op, args, self.assume)
                actual = self.bits.of(self.content, row.subject, row, 'lean')
                if state is not None and state != actual:
                    raise ValueError(f'compiled and canonical evaluator disagree: {expr_str(expr)}')
            # A checkpoint may replay an interrupted evaluation, but never records
            # half an admission/retirement or half an agenda acknowledgement.
            with _defer_sigint():
                if novel:
                    if self._retain(expr, row, 1 + max(a.depth for a in args)):
                        pending = [mask for mask in pending if actual & mask != mask]
                else:
                    self.dominated += 1
                self.agenda.complete()
                self.generated_expansions += any(a.depth > 0 for a in args)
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
        self.agenda = self._fresh_agenda()
        self.restored_cursor = False
        return self._job() is None

    def _fresh_agenda(self):
        agenda = FairAgenda((op, self.content.operators[op].arity) for op in self.operators)
        for n in self.nodes:
            agenda.append(active=n is not None)
        return agenda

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
        wanted = sum(1 << (2 * self.bits.prop[p] + (not v)) for p, v in set(assignment))
        opposite = sum(1 << (2 * self.bits.prop[p] + v) for p, v in set(assignment))
        positive = sum(1 << (2 * i) for i in self.bits.prop.values())
        compatible, conflicting = [], []
        for i in self.antichain.active:
            n = self.nodes[i]
            conflicts = n.bits & opposite
            known = n.bits | ((conflicts & positive) << 1) | ((conflicts & (positive << 1)) >> 1)
            missing = wanted & ~known
            item = (missing.bit_count() + conflicts.bit_count(), n.size, n.text, i, missing, conflicts)
            (conflicting if conflicts else compatible).append(item)
        def describe(items):
            out = []
            for _, _, recipe, _, missing, conflicts in heapq.nsmallest(near, items):
                out.append({'recipe': recipe,
                    'missing': [('' if v else '~') + p for p, v in assignment
                                if missing & (1 << (2 * self.bits.prop[p] + (not v)))],
                    'conflicts': [('' if v else '~') + p for p, v in assignment
                                  if conflicts & (1 << (2 * self.bits.prop[p] + v))]})
            return out
        return {'status': 'construction_exhausted' if self._exhausted() else 'search_incomplete',
                'near_misses': describe(compatible), 'conflicting_recipes': describe(conflicting)}

    def save(self, path):
        data = {'version': VERSION, 'fingerprint': self.digest, 'assume': self.assume,
                'operators': self.operators, 'agenda': self.agenda.snapshot(),
                'evaluations': self.evaluations, 'dominated': self.dominated,
                'generated_expansions': self.generated_expansions,
                'nodes': [None if n is None else {'recipe': n.text, 'bits': str(n.bits), 'depth': n.depth}
                          for n in self.nodes]}
        # A proof leaf may have been dominated, yet still affect the fingerprint.
        proofs = sorted(s for s in self.content.spaces if s.startswith('solution('))
        if proofs:
            data['solution_seeds'] = proofs
        data['checksum'] = hashlib.sha256(json.dumps(data, sort_keys=True).encode()).hexdigest()
        path = Path(path)
        path.parent.mkdir(parents=True, exist_ok=True)
        temporary = None
        try:
            with tempfile.NamedTemporaryFile(mode='w', dir=path.parent, prefix=path.name + '.',
                                             suffix='.tmp', delete=False) as handle:
                temporary = Path(handle.name)
                json.dump(data, handle, indent=2)
                handle.write('\n')
                handle.flush()
            temporary.replace(path)
        finally:
            if temporary is not None:
                temporary.unlink(missing_ok=True)

    def restore(self, path, *, refresh=False, allow_operator_change=False):
        """Restore exact progress, or replay recipes into a fresh agenda.

        Orchestrators may explicitly allow a changed canonical operator set
        during refresh. This never carries the old cursor or axiom context over.
        Ordinary query-cache restoration retains strict operator isolation.
        """
        if allow_operator_change and not refresh:
            raise ValueError('operator changes require recipe refresh')
        data = json.loads(Path(path).read_text())
        if not isinstance(data, dict):
            raise ValueError('search cache must contain an object')
        checksum = data.pop('checksum', None)
        if checksum != hashlib.sha256(json.dumps(data, sort_keys=True).encode()).hexdigest():
            raise ValueError('search cache checksum mismatch')
        if type(data.get('version')) is not int or (data['version'] != VERSION and not (refresh and data['version'] == 1)):
            raise ValueError('unsupported search cache version; v1 caches require --refresh')
        for key in ('assume', 'operators'):
            if not isinstance(data.get(key), list) or not all(isinstance(x, str) for x in data[key]):
                raise ValueError(f'invalid cache {key}')
        if not isinstance(data.get('fingerprint'), str) or not isinstance(data.get('nodes'), list):
            raise ValueError('invalid cache fingerprint or nodes')
        for entry in data['nodes']:
            if entry is None:
                continue
            if (not isinstance(entry, dict) or not isinstance(entry.get('recipe'), str)
                    or not isinstance(entry.get('bits'), str) or not entry['bits'].isdigit()
                    or type(entry.get('depth')) is not int or entry['depth'] < 0):
                raise ValueError('invalid cached node')
        if (tuple(data['assume']) != self.assume
                or (tuple(data['operators']) != self.operators and not allow_operator_change)):
            raise ValueError('cache assumptions/operators differ; use a separate cache')
        stale = data['fingerprint'] != self.digest
        if stale and not refresh:
            raise ValueError('stale search cache; use --refresh to replay recipes and restart closure')
        # Build off to the side; commit only after complete validation. Interruptions
        # preserve the caller's original object and the on-disk checkpoint.
        old = (self.nodes, self.antichain, self.agenda, self.evaluations,
               self.dominated, self.generated_expansions, self.restored_cursor)
        seed_states = list(self.antichain.active.values())
        try:
            self.nodes = []
            self.antichain = StateAntichain()
            self.agenda = self._fresh_agenda()
            if refresh:
                # Include new canonical seeds, then replay admissible previous recipes.
                for n in old[0]:
                    if n is not None:
                        self.add_seed(n.text)
                skipped = []
                for entry in data['nodes']:
                    if entry is None:
                        continue
                    try:
                        validate_recipe(self.content, parse_recipe(entry['recipe']), self.assume)
                    except (ValueError, KeyError) as exc:
                        skipped.append({'recipe': entry['recipe'], 'reason': str(exc)})
                        continue
                    self.add_seed(entry['recipe'])
                self.evaluations = self.generated_expansions = 0
                self.restored_cursor = False
                return {'refreshed': True, 'skipped': skipped}
            for entry in data['nodes']:
                if entry is None:
                    self.nodes.append(None)
                    self.agenda.append(active=False)
                    continue
                index = len(self.nodes)
                if not self.add_seed(entry['recipe']) or self.nodes[index].bits != int(entry['bits']):
                    raise ValueError('cache state does not match canonical replay (duplicate/dominated state)')
                if len(self.antichain.active) != sum(n is not None for n in self.nodes):
                    raise ValueError('cache states are not an antichain')
                if not isinstance(entry['depth'], int) or entry['depth'] < 0:
                    raise ValueError('invalid cached depth')
                self.nodes[index].depth = entry['depth']
            expected = {i for i, entry in enumerate(data['nodes']) if entry is not None}
            if set(self.antichain.active) != expected:
                raise ValueError('cache contains retired nonempty records')
            if any(self.antichain.dominator(b) is None for b in seed_states):
                raise ValueError('cache omits canonical seed states')
            self.agenda = FairAgenda.restore(data['agenda'],
                operators=[(op, self.content.operators[op].arity) for op in self.operators],
                node_count=len(self.nodes), active_ids=set(self.antichain.active))
            for key in ('evaluations', 'dominated', 'generated_expansions'):
                if type(data[key]) is not int or data[key] < 0:
                    raise ValueError(f'invalid cache counter: {key}')
                setattr(self, key, data[key])
            self.restored_cursor = True
        except BaseException:
            (self.nodes, self.antichain, self.agenda, self.evaluations,
             self.dominated, self.generated_expansions, self.restored_cursor) = old
            raise
        return {'refreshed': False, 'skipped': []}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--query', action='append', default=[], help='comma-separated signed properties')
    parser.add_argument('--queries', type=Path, help='JSON list of query strings')
    parser.add_argument('--study-inventory', type=Path, help='query remaining study rows and replay saved recipes')
    parser.add_argument('--recipes-file', type=Path, help='seed recipes, one per line')
    parser.add_argument('--progress', action='store_true', help='JSON progress on stderr')
    parser.add_argument('--format', choices=['json', 'text'], default='json')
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
    lock = None
    def progress(info):
        if args.progress:
            print(json.dumps(info), file=sys.stderr, flush=True)
    try:
        if args.output and args.cache and args.output.resolve() == args.cache.resolve():
            raise ValueError('report output and search cache must be different files')
        outputs = [p.resolve() for p in (args.output, args.cache) if p]
        inputs = {p.resolve() for p in (args.queries, args.study_inventory, args.recipes_file) if p}
        if len(set(outputs)) != len(outputs) or inputs.intersection(outputs):
            raise ValueError('output, cache and input files must be different files')
        if args.cache and args.cache.with_suffix(args.cache.suffix + '.lock').resolve() in inputs | set(outputs):
            raise ValueError('cache lock must be a different file from inputs and outputs')
        if args.cache:
            args.cache.parent.mkdir(parents=True, exist_ok=True)
            lock = args.cache.with_suffix(args.cache.suffix + '.lock').open('a')
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError:
                raise ValueError('search cache is in use by another process') from None
        progress({'phase': 'loading'})
        texts = list(args.query)
        if args.queries:
            batch = json.loads(args.queries.read_text())
            if not isinstance(batch, list) or not all(isinstance(q, str) for q in batch):
                raise ValueError('--queries must contain a JSON list of strings')
            texts.extend(batch)
        if args.near < 0:
            raise ValueError('--near must be nonnegative')
        content = load_content(args.content)
        if content.problems:
            raise ValueError(f'content load errors: {content.problems}')
        operators = None if args.operators is None else list(filter(None, args.operators.split(',')))
        inventory = None
        recipes = list(args.recipe)
        if args.recipes_file:
            recipes.extend(load_recipe_file(args.recipes_file))
        proofs = []
        if args.cache and args.cache.exists():
            saved = json.loads(args.cache.read_text())
            if isinstance(saved, dict):
                proofs = saved.get('solution_seeds', [])
                if not isinstance(proofs, list) or not all(isinstance(p, str) for p in proofs):
                    raise ValueError('invalid cache solution seeds')
        content = with_solution_seeds(content, requested_solutions([*recipes, *proofs], args.study_inventory))
        search = ConstructionSearch(content, assume=args.assume, operators=operators)
        if args.study_inventory:
            progress({'phase': 'replaying_inventory'})
            # Share only this search's private Lean-only view. Its evaluator cache
            # avoids replaying thousands of inventory recipes again as seeds.
            inventory = _load_study_inventory(search.content, args.study_inventory, assume=search.assume)
            texts.extend(inventory.queries)
            recipes.extend(inventory.recipes)
        if not texts:
            if inventory is None:
                raise ValueError('provide --query, --queries or --study-inventory')
            # A fully covered inventory is a successful empty batch.
        queries = [parse_assignment(content, q) for q in texts]
        cache = search.restore(args.cache, refresh=args.refresh) if args.cache and args.cache.exists() else None
        can_checkpoint = True
        for recipe in recipes:
            search.add_seed(recipe)
        progress(dict(search.statistics(), phase='searching'))
        stopped = 'queries_answered' if not queries and not args.saturate else search.advance(max_evaluations=args.max_evaluations, max_states=args.max_states,
                                 seconds=args.seconds, queries=queries, stop_when_found=not args.saturate, progress=progress)
        progress(dict(search.statistics(), phase='reporting', stopped=stopped))
        results = [dict(query=text, **search.answer(q, near=args.near)) for text, q in zip(texts, queries)]
        if args.cache:
            search.save(args.cache)
        opportunities = {}
        for index, result in enumerate(results):
            for item in result.get('near_misses', []):
                expr = parse_recipe(item['recipe'])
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
                  'operators': search.operators, **search.statistics(),
                  'evaluations': search.evaluations, 'stopped': stopped, 'cache': cache,
                  'missing_fact_opportunities': ranked,
                  'opportunity_scope': 'returned near misses only; potential gains, not proved realizations',
                  'inventory': {'counts': inventory.counts, 'skipped_recipes': inventory.skipped_recipes,
                                'stale_witnesses': inventory.stale_witnesses}
                               if inventory is not None else None,
                  'results': results}
        output = format_summary(report) if args.format == 'text' else json.dumps(report, indent=2) + '\n'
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
        if lock is not None:
            lock.close()


if __name__ == '__main__':
    main()
