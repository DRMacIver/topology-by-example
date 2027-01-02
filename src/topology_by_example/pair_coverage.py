"""All singleton and two-property existence questions, including nonminimal ones.

A profile is evidence about *one* space. Boolean satisfiability never supplies an
example. It only rules out an inference or, by unsatisfiability, rules out a sign
or a combination of signs. Different conditional contexts are checked separately.
"""
from __future__ import annotations

from collections import defaultdict
from contextlib import closing
from dataclasses import dataclass, field
from itertools import combinations, product

from pysat.solvers import Solver

from .construct import Refutations
from .content import established_conditions, space_requirements, space_row
from .neighborhood import _row_bool_map

Literal = tuple[str, bool]
Assignment = tuple[Literal, ...]


def assignments(properties):
    """Both signs, then all four entries of each unordered pair."""
    properties = tuple(properties)
    for arity in (1, 2):
        for group in combinations(properties, arity):
            for values in product((True, False), repeat=arity):
                yield tuple(zip(group, values, strict=True))


@dataclass
class Answer:
    examples: dict[str, str] = field(default_factory=dict)
    refutations: dict[str, tuple[str, ...]] = field(default_factory=dict)
    open_problems: tuple[str, ...] = ()
    literature: tuple[str, ...] = ()

    @property
    def unresolved(self):
        return not (self.examples or self.refutations)

    @property
    def status(self):
        if '' in self.examples:
            return 'witness'
        if '' in self.refutations:
            return 'impossible'
        for results, status in ((self.examples, 'witness by cases'),
                                (self.refutations, 'impossible by cases')):
            if any('~' + a in results for a in results if a and ',' not in a):
                return status
        if self.examples and self.refutations:
            return 'both conditional'
        if self.examples:
            return 'conditional witness'
        if self.refutations:
            return 'conditional exclusion'
        if self.literature:
            return 'literature only'
        return 'open' if self.open_problems else 'missing'


def link_open_questions(answers, problems):
    """Match exact signed assignments. A question about a stronger hypothesis won't do."""
    unresolved = defaultdict(set)
    published = defaultdict(set)
    for problem in problems:
        if problem.status not in ('open', 'solved-elsewhere'):
            continue
        index = published if problem.status == 'solved-elsewhere' else unresolved
        for combination in problem.combinations:
            index[frozenset(combination)].add(problem.id)
    for q, result in answers.items():
        if result.unresolved:
            result.open_problems = tuple(sorted(unresolved.get(frozenset(q), ())))
            result.literature = tuple(sorted(published.get(frozenset(q), ())))


class Theory:
    """One SAT context, with unguarded clauses and a separate proof index."""

    def __init__(self, variables, rules):
        self.variables = variables
        self.literals = {v * sign: (p, sign > 0) for p, v in variables.items()
                         for sign in (-1, 1)}
        self.rules = {}
        for label, clause in rules:
            self.rules.setdefault(tuple(sorted(set(clause))), label)
        self.solver = Solver(name='g4', bootstrap_with=sorted(self.rules))
        if not self.solver.solve():
            self.solver.delete()
            raise ValueError('Inconsistent implication theory')
        self.cache = {}

    def close(self):
        self.solver.delete()

    def encode(self, facts):
        return [self.variables[p] if yes else -self.variables[p] for p, yes in facts]

    def consequences(self, facts, name='profile'):
        """Compute all forced signs. A different model eliminates many candidates at once."""
        key = frozenset(facts)
        if key in self.cache:
            return self.cache[key]
        seed = sorted(self.encode(key))
        sat = self.solver
        if not sat.solve(assumptions=seed):
            conflict = [self.literals[n] for n in sat.get_core()]
            raise ValueError(f'Inconsistent {name}: {conflict}')
        model = set(sat.get_model() or ())
        _, propagated = sat.propagate(assumptions=seed)
        fixed = set(seed).union(propagated)
        # Variables absent from the theory might not appear in the model at all.
        candidates = model.difference(fixed)
        for _ in range(3):
            if not candidates:
                break
            sat.set_phases(sorted(-n for n in candidates))
            if not sat.solve(assumptions=seed):
                raise RuntimeError('A previously satisfiable profile became inconsistent')
            candidates.intersection_update(sat.get_model())
        while candidates:
            n = candidates.pop()
            if sat.solve(assumptions=[*seed, -n]):
                candidates.intersection_update(sat.get_model())
            else:
                fixed.add(n)
        result = frozenset(self.literals[n] for n in fixed if n in self.literals)
        self.cache[key] = result
        # A construction can occur both as an operand and as a reported
        # witness. Closing the very same profile twice is unnecessary.
        self.cache[result] = result
        return result

    def refutations(self, queries):
        """Return sufficient rule labels, checking the extracted core independently."""
        with Solver(name='m22') as prover:
            labels = {}
            for selector, clause in enumerate(sorted(self.rules), max(self.variables.values(), default=0) + 1):
                labels[selector] = self.rules[clause]
                prover.add_clause([-selector, *clause])
            for q in queries:
                seed = self.encode(q)
                if self.solver.solve(assumptions=seed):
                    continue
                if prover.solve(assumptions=[*seed, *labels]):
                    raise RuntimeError(f'Solvers disagree on {q}')
                core = sorted(s for s in prover.get_core() if s in labels)
                if prover.solve(assumptions=[*seed, *core]):
                    raise RuntimeError(f'Invalid core for {q}')
                yield q, tuple(labels[s] for s in core)


def canonical_rules(content, assumptions=()):
    with closing(Refutations(content, assumptions)) as ref:
        rules = []
        for index, clause in ref.clauses.items():
            meta = ref.selectors[index]
            label = meta.get('theorem')
            if label is None:
                p, yes = meta['implied_by']
                label = ('' if yes else '~') + p + ' implies ?' + meta['condition']
            rules.append((label, clause))
        # These two conditions have matching named properties. Do not identify other
        # conditions by name or assume the converses of arbitrary implied_by entries.
        for cid, pid, sign in (('nonempty', 'empty-space-property', -1),
                               ('nontrivial', 'nondegenerate', 1)):
            if cid in content.conditions and pid in content.properties:
                a = ref.variables['?' + cid]
                b = sign * ref.variables[pid]
                label = '?' + cid + ' iff ' + ('~' if sign < 0 else '') + pid
                rules.extend(((label, [-a, b]), (label, [a, -b])))
        return ref.variables, rules


def _witness_spaces(content):
    """A named construction can have a verified carrier through its operands alone."""
    from functools import cache

    @cache
    def available(key):
        space = content.spaces.get(key)
        if space is None:
            return False
        if space.lean:
            return True
        op = content.operators.get(space.operator)
        return bool(op and not op.stub and op.arity == len(space.args) and all(map(available, space.args)))

    return (key for key in content.spaces if available(key))


def named_profiles(content):
    for key in _witness_spaces(content):
        if space_requirements(content, key):
            continue
        row = space_row(content, key)
        if row.contradictions:
            raise ValueError(f'Contradiction on {key}')
        facts = set(_row_bool_map(row).items())
        facts.update(('?' + cid, True) for cid, status in established_conditions(content, key).items()
                     if status == 'lean')
        yield key, facts


def record(answers, theory, profiles, assumption='', *, check_exclusions=True):
    """Add a single model's evidence. Prefer cheaper profiles earlier in the input."""
    keys = []
    support = defaultdict(int)
    for key, facts in profiles.items():
        bit = 1 << len(keys)
        keys.append(key)
        for lit in theory.consequences(facts, key):
            support[lit] |= bit
    remaining = []
    for q, answer in answers.items():
        if assumption and ('' in answer.examples or '' in answer.refutations):
            continue
        hits = support[q[0]]
        for lit in q[1:]:
            hits &= support[lit]
        if hits:
            # Each row has already been checked for consistency with the whole theory.
            answer.examples[assumption] = keys[(hits & -hits).bit_length() - 1]
        elif check_exclusions:
            remaining.append(q)
    for q, rules in theory.refutations(remaining):
        answers[q].refutations[assumption] = rules
    return keys, support


class _ConditionalProfiles:
    """Reclose unconditional profiles once per distinct set of relevant extra clauses.

    A clause already true on a profile puts no constraint on its completions.
    Other clauses must be considered jointly, even if none propagates by itself.
    Only a strict extension of the original closure can answer a missing query.
    """

    def __init__(self, theory, closed, support):
        self.base = frozenset(theory.rules)
        self.closed = closed
        self.support = support
        self.bits = {}
        self.relevant = [0] * len(closed)
        self.cache = {}

    def _bit(self, clause, literals):
        if clause not in self.bits:
            bit = self.bits[clause] = 1 << len(self.bits)
            satisfied = 0
            for n in clause:
                satisfied |= self.support.get(literals[n], 0)
            # Bit i in the support index refers to the ith unconditional profile.
            packed = satisfied.to_bytes((len(self.closed) + 7) // 8, 'little')
            for i in range(len(self.closed)):
                if not packed[i // 8] & (1 << (i % 8)):
                    self.relevant[i] |= bit
        return self.bits[clause]

    def strengthened(self, theory):
        """Return only changes. Guarded facts about particular spaces are added separately."""
        extra = 0
        for clause in theory.rules.keys() - self.base:
            extra |= self._bit(clause, theory.literals)
        changes = {}
        if extra:
            for i, (key, facts) in enumerate(self.closed.items()):
                active = self.relevant[i] & extra
                if not active:
                    continue
                index = (i, active)
                if index not in self.cache:
                    inferred = theory.consequences(facts, key)
                    self.cache[index] = inferred - facts if inferred != facts else None
                if delta := self.cache[index]:
                    changes[key] = facts | delta
        return changes


def _signed_solutions(entries, *directories):
    """Recover the polarity of older literature awards only from explicit signatures.

    Some awards predate signed records. Accept a unique exact reference to the
    stated problem or its negation, never infer a direction from the title.
    """
    import re

    old = {k: (a.lean_declaration.rsplit('.', 1)[-1], entry.short_lean_name)
           for k, entry in entries.items() for a in entry.awards if a.side == 'resolved'}
    if not old:
        return {}
    declarations = defaultdict(list)
    pattern = re.compile(r'\b(?:theorem|lemma|def)\s+(\w+)\s*:\s*(¬\s*)?([\w.]+)\s*:=')
    for path in sorted(path for root in directories for path in root.rglob('*.lean')):
        if 'LinkCheck' in path.parts:
            continue
        for name, neg, target in pattern.findall(path.read_text()):
            declarations[name, target.rsplit('.', 1)[-1]].append('disproved' if neg else 'proved')
    return {k: declarations[key][0] for k, key in old.items() if len(declarations[key]) == 1}


def _separable_dowker(entries):
    """The literature question 67 predates the structured row questions.

    Its IsDowkerSpace uses normality and T₁, so expose precisely those two
    hypotheses and failure of countable paracompactness. The canonical rules
    supply T₂ and the project's DowkerSpace predicate.
    """
    key = 'TBE-OP-0067'
    entry = entries.get(key)
    if (entry and entry.lean_name == 'TopologyByExample.OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc'
            and any(a.side == 'proved' and a.lean_declaration == 'TopologyByExample.SeparableDowker.proved'
                    for a in entry.awards)):
        return {key: {('normal', True), ('t1', True), ('countably-paracompact', False), ('separable', True)}}
    return {}


def _quasi_polish_products(content, variables, entries):
    """The specific negative model for Michael's problem works for all Lindelöf partners.

    The problem statement alone only tests regular T₁ spaces. In this model
    TbeOp0006.compact_alternatives_of_univ and TbeOp0006.product_lindelof give
    the unrestricted right side of all_productivelyLindelof_iff_products.
    Keep this clause local to that consistency result.
    """
    key = 'TBE-OP-0006'
    entry = entries.get(key)
    theorem = content.theorems.get('quasi-polish-productively-lindelof')
    prefix = 'TopologyByExample.OpenProblems.Resolved.TbeOp0006.'
    if (entry and entry.lean_name == 'TopologyByExample.OpenProblems.SetTheoreticFlagship.MichaelLindelofProductProblem'
            and theorem and theorem.status == 'lean' and not theorem.axioms
            and theorem.lean == 'TopologyByExample.QuasiPolishSpace.all_productivelyLindelof_iff_products'
            and any(a.side == 'consistent_not' and a.lean_declaration == prefix + 'disproved'
                    and a.forcing_declaration == prefix + 'consistent' for a in entry.awards)):
        return {key: [-variables['quasi-polish'], variables['productively-lindelof']]}
    return {}


def catalogue_evidence(content, variables, profiles, rules):
    """Separate existence statements and models, merging only facts on the same named space."""
    import json

    from . import REPO_ROOT
    from .open_problems import DEFAULT_CATALOGUE_PATH, load_open_problems_catalogue
    from .reconstruction import generated_targets

    rows, cells, _ = generated_targets(content, json.loads(DEFAULT_CATALOGUE_PATH.read_text())['problems'])
    entries = load_open_problems_catalogue().by_id
    profiles.update(_separable_dowker(entries))
    root = REPO_ROOT / 'lean/TopologyByExample/OpenProblems'
    legacy = _signed_solutions({k: entries[k] for k in rows.keys() | cells.keys()},
                               root / 'Solutions', root / 'Resolved')
    possible, excluded = {}, _quasi_polish_products(content, variables, entries)
    for key in sorted(rows.keys() | cells.keys()):
        entry = entries[key]
        sides = set(entry.known_sides) | set(entry.survivor_sides)
        if key in legacy:
            sides.add(legacy[key])
        if key in cells:
            space, prop = cells[key]
            if space not in profiles:
                continue
            for yes, proven, consistent in ((True, 'proved', 'consistent'), (False, 'disproved', 'consistent_not')):
                if proven in sides:
                    profiles[space].add((prop, yes))
                if sides & {consistent, 'independent'}:
                    possible[key + (' positive' if yes else ' negative')] = (space, {(prop, yes)})
            continue
        facts = rows[key]
        if 'proved' in sides:
            profiles[key] = set(facts)
        clause = [-variables[p] if yes else variables[p] for p, yes in facts]
        if 'disproved' in sides:
            rules.append((key, clause))
        if sides & {'consistent', 'independent'}:
            possible[key] = (key, set(facts))
        if sides & {'consistent_not', 'independent'}:
            excluded[key] = clause
    return possible, excluded


def supplemental_rules(variables, profiles, directory):
    """Earlier Lean lemmas checked in ForbiddenTriples, including two guarded by ¬CH."""
    from collections import Counter
    counts = Counter()
    clauses = defaultdict(list)
    for line in (directory / 'rules.txt').read_text().splitlines():
        label, *facts = line.split()
        counts[label] += 1
        clause = [variables[t[1:]] if t.startswith('~') else -variables[t] for t in facts]
        guard = '~ch' if label in {'M2', 'M3'} else ''
        clauses[guard].append((f'ForbiddenTriples.{label.lower()}_{counts[label]}', clause))
    for line in (directory / 'examples.txt').read_text().splitlines():
        key, *facts = line.split()
        profiles[key].update((t.lstrip('~'), not t.startswith('~')) for t in facts)
    c, a = variables['cardinality-c'], variables['cardinality-aleph-one']
    clauses['ch'].extend([('ForbiddenTriples.aleph_one_of_ch', [-c, a]),
                          ('continuum = aleph 1', [-a, c])])
    return clauses


_MEASURABLE = ('measurable cardinal',)


def recipes(content, conditional_extra=()):
    """Study and extra witnesses, kept separate for each set of hypotheses."""
    from .construction_queries import parse_recipe
    from .content import axiom_closure, consistency_covered
    from .sparse_studies import solution_ids
    result = defaultdict(set)
    for study in content.slices.values():
        if study.sparse:
            for row in study.sparse.manifest['witnesses']:
                key = row['recipe']
                if key not in content.spaces and not solution_ids(key):
                    result[()].add(key)
            for row in study.sparse.conditional_recipes:
                result[tuple(sorted(row.axioms))].add(row.recipe)
    for requirements, key in conditional_extra:
        context = tuple(sorted(requirements))
        if context != _MEASURABLE:
            if (not context or len(set(context)) != len(context)
                    or any(lit.removeprefix('~') not in content.axioms for lit in context)):
                raise ValueError(f'Invalid assumptions for {key}: {context}')
            axioms = axiom_closure(content, context)
            if any('~' + a in axioms for a in axioms) or not consistency_covered(content, context):
                raise ValueError(f'No joint consistency for {key}: {context}')
        parse_recipe(key)
        result[context].add(key)
    return result


def _quotient_transfers(content, axioms):
    """Which blow-ups preserve which properties via a common Kolmogorov quotient?

    Use the same bridge as the counting engine. An equivalence with the
    quotient transfers either sign even when the operand is not T₀. A
    one-way theorem or a theorem with a side condition does not suffice.
    """
    from .profile_dag import SAME_QUOTIENT

    bridge = content.theorems.get(SAME_QUOTIENT)
    if (bridge is None or bridge.status != 'lean' or bridge.axioms or bridge.conditions
            or bridge.lean != 'TopologyByExample.blowUps_separationQuotient'):
        return set(), set()
    operators = set(bridge.concerns.get('operators', ())) - {'kolmogorov-quotient'}
    # The same equivalence can be written as an iff-all rule or as two
    # clauses, sometimes in a theorem about several different properties.
    clauses = {frozenset(clause)
               for t in content.transfers('kolmogorov-quotient', axioms) if t.status == 'lean'
               for clause in t.clauses if len(clause) == 2 and not t.clause_conditions(clause)}
    properties = {
        p for p, prop in content.properties.items() if prop.lean_invariant
        and all(frozenset({('arg1', p, sign), ('result', p, not sign)}) in clauses
                for sign in (True, False))
    }
    return operators, properties


def constructions(content, theory, profiles, expressions, axioms=()):
    """Apply checked transfer clauses, taking consequences at every intermediate node.

    An unconditional proved existence question can supply an operand. All the
    operators are total, so choosing an arbitrary such witness suffices.
    """
    from functools import cache
    from .construction_queries import parse_recipe
    from .frontier import Node, _Bits, _CandidateEvaluator

    blowups, preserved = _quotient_transfers(content, axioms)
    bits = _Bits(content)
    evaluator = _CandidateEvaluator(content, tuple(axioms), 'lean', bits)
    positions = {(p, yes): 2 * i + int(not yes) for p, i in bits.prop.items() for yes in (True, False)}
    positions.update({('?' + c, True): i for c, i in bits.cond.items()})
    literals = {i: fact for fact, i in positions.items()}

    @cache
    def visit(expr):
        if isinstance(expr, str):
            if expr not in profiles:
                raise ValueError(f'No witness for operand {expr} in {axioms}')
            facts = profiles[expr]
        else:
            op, args = expr
            operator = content.operators.get(op)
            if not operator or operator.stub or operator.arity != len(args):
                raise ValueError(f'Invalid operator or arity in {expr}')
            inputs = tuple(visit(arg) for arg in args)
            state = evaluator.apply(op, tuple(node for node, _ in inputs))
            if state is None:
                raise ValueError(f'Inconsistent or unsupported transfer for {expr}')
            facts = set()
            if op in blowups and len(inputs) == 1:
                facts.update(lit for lit in inputs[0][1] if lit[0] in preserved)
            while state:
                bit = state & -state
                facts.add(literals[bit.bit_length() - 1])
                state ^= bit
        closed = theory.consequences(facts, str(expr))
        value = sum(1 << positions[lit] for lit in closed if lit in positions)
        return Node(expr, None, 0, 1, value, _bits_prop=bits.prop), closed

    return {key: visit(parse_recipe(key))[1]
            for key in sorted(expressions, key=lambda s: (s.count('('), len(s), s))}


# A single conditional result does not establish independence of a cell.
# Identify its signed conclusion from the checked space theorem instead.
_CONDITIONAL_RESULTS = {
    ('branch-vectors', 'cozero'): ('TopologyByExample.BranchVectors.not_cozero',
                                   ('martins-axiom-aleph-one',), ('cozero-complemented', False)),
}


def _extra_facts(space):
    for result_id, result in space.results.items():
        entry = _CONDITIONAL_RESULTS.get((space.id, result_id))
        if entry and result.status == 'lean':
            lean, axioms, literal = entry
            if (result.lean, result.axioms) != (lean, axioms):
                raise ValueError(f'Check the signed conclusion of {space.id}/{result_id}')
            yield axioms, literal


def conditional_profiles(content):
    from .content import axiom_closure, consistency_covered
    profiles = defaultdict(dict)
    for key in _witness_spaces(content):
        space = content.spaces[key]
        req = set(space_requirements(content, key))
        contexts = {tuple(sorted(req))} if req else set()
        extra = list(_extra_facts(space))
        contexts.update(tuple(sorted(req.union(assumptions))) for assumptions, _ in extra)
        for value in space.values.values():
            contexts.update(tuple(sorted(req.union(case.axioms))) for case in value.cases)
        for context in sorted(contexts):
            if not context or not consistency_covered(content, context):
                continue
            assumptions = axiom_closure(content, context)
            row = space_row(content, key, axioms=assumptions)
            if row.contradictions:
                raise ValueError(f'Contradiction on {key} under {context}')
            facts = set(_row_bool_map(row).items())
            facts.update(literal for required, literal in extra if set(required) <= assumptions)
            facts.update(('?' + cid, True) for cid, status in established_conditions(content, key).items()
                         if status == 'lean')
            profiles[context][key] = facts
    return profiles


def _joint_theory(content, variables, rules, guards):
    """Eliminate the CH switch. (CH → A) and (¬CH → B) imply A ∨ B."""
    _, implied = canonical_rules(content, ('ch',))
    _, base = canonical_rules(content)
    plain = {tuple(sorted(clause)) for _, clause in base}
    ch = guards['ch'] + [(k, c) for k, c in implied if tuple(sorted(c)) not in plain]
    for left, a in ch:
        for right, b in guards['~ch']:
            rules.append((f'CH cases ({left} / {right})', [*a, *b]))
    return Theory(variables, rules)


def _consistency(answers, theory, profiles, possible, excluded):
    """Each signed consistency award is its own context. Never conjoin two of them."""
    candidates = {}
    for label, (key, row) in possible.items():
        candidates[label] = profiles.get(key, set()) | row
    matches = {q: Answer() for q in answers}
    record(matches, theory, candidates, check_exclusions=False)
    for q, result in matches.items():
        if result.examples:
            key = result.examples['']
            answers[q].examples['consistent by ' + key] = possible[key][0]
    # A consistent model refuting ∃X, R(X) also refutes ∃X, Q(X) if Q entails R.
    # The (small) extra rule must never be used in an unrelated context.
    for q, result in answers.items():
        if result.refutations:
            continue
        forced = set(theory.encode(theory.consequences(q)))
        for key, clause in excluded.items():
            if all(-n in forced for n in clause):
                result.refutations['consistent by ' + key] = (key,)
                break


# The general theorems have no machine-readable conclusion. Keep each exact
# declaration paired with the properties it proves for ONE existential witness.
_LARGE_SPACES = {
    'discrete': ('BelowMeasurable.exists_discrete_iff', ('discrete',)),
    'quasi-metrizable': ('BelowMeasurable.exists_quasiMetrizable_iff', ('quasi-metrizable',)),
    'completely-quasi-metrizable': ('BelowMeasurable.exists_completelyQuasiMetrizable_iff',
                                    ('completely-quasi-metrizable',)),
    'convergently-strongly-choquet': ('BelowMeasurable.exists_convergentlyStronglyChoquet_iff',
                                      ('convergently-strongly-choquet',)),
    'indiscrete': ('BelowMeasurable.exists_indiscrete_iff', ('indiscrete',)),
    'rigid': ('BelowMeasurable.exists_rigid', ('rigid',)),
    'ordinal': ('BelowMeasurable.exists_ordinal', ('ordinal-space', 'compact')),
    'fort': ('BelowMeasurable.exists_fort', ('almost-discrete', 'eberlein-compact')),
    'stonean': ('BelowMeasurable.exists_stonean', ('stonean',)),
    'dyadic': ('BelowMeasurable.exists_dyadic', ('dyadic',)),
    'cube': ('BelowMeasurable.exists_cube', ('compact', 't2', 'path-connected')),
    'cofinite': ('BelowMeasurable.exists_cofinite', ('has-cofinite-topology',)),
    'ultrafilter': ('BelowMeasurable.exists_ultrafilter',
                    ('door', 't1', 'hyperconnected', 'p-space', 'compact-bounded')),
    'uniquely-homogeneous': ('SharpCayley.exists_not_below', ('uniquely-homogeneous',)),
}


def _measurable_examples(content):
    """Witnesses given a measurable cardinal, with their exact existence results."""
    examples = {}
    for kind, (declaration, properties) in _LARGE_SPACES.items():
        key = f'existence-{kind}-above-measurable'
        theorem = content.theorems.get(key)
        if (theorem and theorem.status == 'lean' and not theorem.axioms
                and theorem.lean == 'TopologyByExample.' + declaration):
            examples[key] = {(p, True) for p in properties} | {('below-measurable', False)}
    # The door space uses the reverse direction of an equivalence.
    for key, declaration, positive, negative in (
        ('existence-door-not-countable-dimensional',
         'TopologyByExample.DoorSpace.exists_not_countableDimensional_iff',
         'door', 'countable-dimensional'),
        ('existence-eberlein-not-hereditarily-realcompact',
         'TopologyByExample.BelowMeasurable.exists_eberlein_not_hereditary',
         'eberlein-compact', 'hereditarily-realcompact'),
    ):
        theorem = content.theorems.get(key)
        if theorem and theorem.status == 'lean' and not theorem.axioms and theorem.lean == declaration:
            examples[key] = {(positive, True), (negative, False)}
    return examples


def _measurable_profiles(content, theory, profiles, extra=()):
    """Build in the measurable context without leaking the operands into ZFC."""
    examples = _measurable_examples(content)
    recipes = {
        'open-extension(existence-discrete-above-measurable)',
        'sum(marked-balogh,existence-discrete-above-measurable)',
        'product(existence-discrete-above-measurable,real-line)',
        'product(existence-discrete-above-measurable,rationals)',
        'product(circle,existence-indiscrete-above-measurable)',
        'attached-lines(existence-cofinite-above-measurable)',
    }
    recipes.update(extra)
    return examples | constructions(content, theory, profiles | examples, recipes)


def _counting_rules(variables, cnf):
    """Import unconditional counting clauses, preserving the audit's numbering."""
    names = {i: p for p, i in cnf.var.items()}
    for clause in cnf.zfc_clauses:
        literals = [(names[abs(i)], i > 0) for i in clause]
        label = 'profile clause ' + ' '.join(('' if yes else '~') + p for p, yes in literals)
        yield label, tuple(variables[p] if yes else -variables[p] for p, yes in literals)


def add_evidence(content, profiles, counting=None):
    """Extend named profiles with audited facts and load the corresponding rules.

    Keep conditional directions separate. Shared by the pair audit and the
    frontier sampler, which streams its constructions in smaller batches.
    """
    from . import REPO_ROOT

    variables, rules = canonical_rules(content)
    guards = supplemental_rules(variables, profiles, REPO_ROOT / 'notes/forbidden-triples')
    rules.extend(guards[''])
    possible, excluded = catalogue_evidence(content, variables, profiles, rules)
    if counting is not None:
        rules.extend(_counting_rules(variables, counting))
    return variables, rules, guards, possible, excluded


def coverage(content, *, extra=(), queries=None, progress=lambda _: None, inspect_profiles=None,
             counting=None, conditional=True, conditional_extra=()):
    """Audit specific nonempty signed conjunctions, defaulting to all singles and pairs.

    Supply the counting CNF to include its checked facts (e.g. finite-space
    obstructions). The inspection callback can register further unanswered
    assignments for the conditional pass after computing unconditional support.
    """
    from .content import axiom_closure, consistency_covered

    profiles = dict(named_profiles(content))
    progress(f'{len(profiles)} unconditional spaces')
    variables, rules, guards, possible, excluded = add_evidence(content, profiles, counting)
    expressions = recipes(content, conditional_extra)
    large = expressions.pop(_MEASURABLE, ())
    expressions[()].update(extra)
    answers = {q: Answer() for q in (assignments(content.properties) if queries is None else queries)}
    with closing(_joint_theory(content, variables, rules, guards)) as theory:
        progress(f'{len(profiles)} spaces and existence results, {len(theory.rules)} clauses')
        profiles.update(constructions(content, theory, profiles, expressions.pop(())))
        progress(f'{len(profiles)} profiles including constructions')
        keys, support = record(answers, theory, profiles)
        if inspect_profiles is not None:
            inspect_profiles(theory, keys, support, answers)
        if not conditional:
            link_open_questions(answers, content.open_problems.values())
            return answers
        remaining = {q: a for q, a in answers.items() if a.status == 'missing'}
        progress(f'{len(remaining)} assignments before conditional evidence')
        _consistency(remaining, theory, profiles, possible, excluded)
        small = variables['below-measurable']
        # The two directions of BelowMeasurable.iff_no_measurable_subset. The
        # existence of a measurable cardinal has no relative consistency claim.
        record(remaining, theory, _measurable_profiles(content, theory, profiles, large),
               _MEASURABLE[0], check_exclusions=False)
        closed = {k: theory.consequences(profiles[k], k) for k in keys}
        index = _ConditionalProfiles(theory, closed, support)
        with closing(Theory(variables, [*rules, ('BelowMeasurable.iff_no_measurable_subset', [small])])) as sub:
            record(remaining, sub, closed, '~measurable cardinal')
    guarded = conditional_profiles(content)
    contexts = set(guarded) | set(expressions) | {('ch',), ('~ch',)}
    contexts.update(tuple(sorted(t.axioms)) for t in content.theorems.values() if t.axioms)
    contexts.update(tuple(sorted(rec.axioms)) for rec in content.consistency)
    for context in sorted(contexts, key=lambda c: (len(c), c)):
        if not context or not consistency_covered(content, context):
            continue
        axioms = axiom_closure(content, context)
        if any('~' + a in axioms for a in axioms):
            raise ValueError(f'Inconsistent context {context}')
        changed = {}
        for req, rows in guarded.items():
            if set(req) <= axioms:
                for key, facts in rows.items():
                    changed.setdefault(key, set(closed.get(key, ()))).update(facts)
        relevant = [t for t in content.theorems.values() if t.axioms and set(t.axioms) <= axioms]
        if not (changed or relevant or context in expressions or axioms.intersection(guards)):
            continue
        _, more = canonical_rules(content, axioms) if relevant else (None, [])
        for ax in sorted(axioms):
            more.extend(guards.get(ax, ()))
        with closing(Theory(variables, rules + more)) as sub:
            available = closed | changed
            built = constructions(content, sub, available, expressions.get(context, ()), sorted(axioms))
            stronger = index.strengthened(sub)
            record(remaining, sub, stronger | changed | built, ','.join(context),
                   check_exclusions=bool(more))
    link_open_questions(remaining, content.open_problems.values())
    return answers


def write_csv(path, answers, *, missing_only=False):
    import csv
    import json
    with path.open('w', encoding='utf-8', newline='') as stream:
        writer = csv.writer(stream)
        writer.writerow(['property_a', 'a_true', 'property_b', 'b_true', 'status',
                         'examples_by_assumption', 'exclusions_by_assumption', 'open_problems', 'literature'])
        for q, answer in answers.items():
            if missing_only and not answer.unresolved:
                continue
            fields = [x for p, yes in q for x in (p, int(yes))]
            writer.writerow([*fields, *(['', ''] if len(q) == 1 else []), answer.status,
                             json.dumps(answer.examples, sort_keys=True),
                             json.dumps(answer.refutations, sort_keys=True),
                             ' '.join(answer.open_problems), ' '.join(answer.literature)])


def main():
    from argparse import ArgumentParser
    from collections import Counter
    from pathlib import Path

    from . import REPO_ROOT
    from .content import load_content

    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True, help='output directory for all.csv and gaps.csv')
    parser.add_argument('--recipes', type=Path,
                        help='use this recipe file in place of the pair and property expansion lists')
    parser.add_argument('--triples-with', type=Path, metavar='FILE',
                        help='also audit unconditional triples touching the property IDs in FILE')
    args = parser.parse_args()
    content = load_content()
    if content.problems:
        raise ValueError(content.problems[:10])
    args.out.mkdir(parents=True, exist_ok=True)
    inspect_profiles = None
    if args.triples_with:
        from .triple_coverage import report

        focus = args.triples_with.read_text().split()
        if not focus or set(focus) - content.properties.keys():
            parser.error('expected at least one property ID and no unknown IDs')

        def inspect_profiles(theory, keys, support, pairs):
            report(args.out, theory, support, pairs, content.properties, focus, progress=print)

    lists = [args.recipes] if args.recipes else [
        REPO_ROOT / 'notes/pair-completion/recipes.txt',
        REPO_ROOT / 'notes/property-expansion/recipes.txt',
    ]
    extra = [name for path in lists for name in path.read_text().splitlines()]
    answers = coverage(content, extra=extra, progress=print,
                       inspect_profiles=inspect_profiles)
    write_csv(args.out / 'all.csv', answers)
    write_csv(args.out / 'gaps.csv', answers, missing_only=True)
    for n in (1, 2):
        counts = Counter(a.status for q, a in answers.items() if len(q) == n)
        print(f'{sum(counts.values())} assignments of size {n}', dict(counts))
    missing = {tuple(p for p, _ in q) for q, a in answers.items()
               if len(q) == 2 and a.unresolved}
    print(f'{len(missing)} incomplete squares')


if __name__ == '__main__':
    main()
