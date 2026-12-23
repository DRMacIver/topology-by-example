"""From a single-carrier proof graph to ordinary Lean terms.

A signed edge records the *original* orientation of a theorem. During proof
search any literal of its clause can be the goal. The renderer applies the
original theorem, introducing a contradiction when following an edge backwards.
Only the subgraph needed by the requested conclusions is emitted.
"""
from __future__ import annotations

from dataclasses import dataclass
import json
from pathlib import Path
import re

from . import REPO_ROOT
from .content import Content, Literal
from .content_lean import _implication, _lit, needed_hand_written_modules
from .expand_open_problems import (
    MINED_SUPPLEMENTS, synthesize_existence_prop, synthesize_space_property_prop,
)
from .open_problems import DEFAULT_CATALOGUE_PATH, DEFAULT_SOLUTIONS_PATH, load_solutions

PROFILE_PREFIXES = tuple(module.removesuffix("s") for module in MINED_SUPPLEMENTS
                         if module.endswith("Profiles")) + ("Curated100Frontier",)
CELL = re.compile(r"Partial-match space cell \(([\w-]+) / ([\w-]+)\)")
EXISTS = "∃ (X : Type) (_ : TopologicalSpace X), "


def compact(text):
    return " ".join(text.split())


def targets(content, problems, source):
    """Match whole generated propositions, including ambient study hypotheses."""
    bodies = {name: compact(body) for name, body in re.findall(
        r"^def (\w+) : Prop :=\s*(.*?)(?=\n\s*\n|\Z)", source, re.M | re.S)}
    literals = {}
    for pid, prop in content.properties.items():
        if prop.lean:
            for sign in (True, False):
                lit = compact(synthesize_existence_prop(content, [(pid, sign)]))
                literals[lit.removeprefix(EXISTS)] = (pid, sign)
    # The ccc predicate itself contains a conjunction. Consume entire generated
    # literals instead of splitting those predicates at their internal connective.
    token = re.compile("(" + "|".join(map(re.escape, sorted(literals, key=len, reverse=True)))
                       + r")(?= ∧ |$)")
    rows, cells, skipped = {}, {}, []
    for item in problems:
        name = item["lean_name"].split(".")[-1]
        pid, body = item["id"], bodies.get(name, "")
        if match := CELL.fullmatch(item["locator"]):
            sid, prop = match.groups()
            if sid in content.spaces and prop in content.properties and body and body == compact(
                    synthesize_space_property_prop(content, sid, prop) or ""):
                cells[pid] = (sid, prop)
                continue
        elif "RowMUA" in name or name.startswith(PROFILE_PREFIXES):
            parts = token.findall(body)
            if parts and body == EXISTS + " ∧ ".join(parts):
                rows[pid] = [literals[p] for p in parts]
                continue
        else:
            continue
        skipped.append(pid)
    return rows, cells, skipped


def opposite(literal: Literal) -> Literal:
    p, sign = literal
    return p, not sign


@dataclass(frozen=True)
class Rule:
    """A proposal has no evidential status until its application passes Lean."""
    source: str
    premises: tuple[Literal, ...]
    conclusion: Literal | None
    proof: str
    imports: tuple[str, ...]
    kind: str = 'signature'

    # Catalogue counterexamples quantify over Type, never all universes.
    small_only: bool = False
    # Optional top-level helper declarations (e.g. `private theorem`s) emitted before
    # the rule theorem so class-typed helpers do not become local typeclass instances.
    preamble: str = ''

    @property
    def forbidden(self):
        return self.premises + (() if self.conclusion is None else (opposite(self.conclusion),))

    def render(self, content, name):
        args = ' '.join(f"(h{i} : {_lit(content, *lit, 'X')})" for i, lit in enumerate(self.premises))
        result = _lit(content, *self.conclusion, 'X') if self.conclusion else 'False'
        level = '' if self.small_only else ' u'
        if self.preamble:
            rename = lambda s: re.sub(r'\bdenyRule(\d+)\b', rf'{name}DenyRule\1', s)
            preamble = rename(self.preamble).rstrip() + '\n'
            proof = rename(self.proof)
        else:
            preamble = ''
            proof = self.proof
        return (f'{preamble}theorem {name} (X : Type{level}) [TopologicalSpace X] {args} :\n'
                f'    {result} := {proof}\n')


def canonical_rules(content):
    """Avoid assumptions that would be lost on a single unguarded carrier."""
    for t in content.theorems.values():
        if t.kind == 'implication' and t.status == 'lean' and not t.axioms and not t.conditions:
            yield Rule(t.id, t.hypotheses, t.conclusion, '', (), 'canonical')


class UnitConflict(ValueError):
    """A complete forbidden clause and the proof graph immediately before the conflict."""

    def __init__(self, rule, facts):
        super().__init__(f'Contradiction via {rule.source}')
        self.rule = rule
        self.facts = facts


def propagate(rules, seed):
    """Return each signed literal's first justification, in topological order."""
    facts = dict.fromkeys(seed)
    if any(opposite(lit) in facts for lit in facts):
        raise ValueError('Contradictory seed')
    clauses = [(r, r.forbidden) for r in rules]
    while True:
        n = len(facts)
        for rule, bad in clauses:
            missing = [lit for lit in bad if lit not in facts]
            if not missing:
                raise UnitConflict(rule, facts)
            if len(missing) == 1:
                facts.setdefault(opposite(missing[0]), rule)
        if n == len(facts):
            return facts


def _tuple(terms):
    if not terms:
        raise ValueError('Empty conjunction')
    return terms[0] if len(terms) == 1 else '⟨' + ', '.join(terms) + '⟩'


def conjunction(content, wanted):
    return ' ∧\n    '.join(f"({_lit(content, *l, 'X')})" for l in wanted)


def reconstruct(content, seed, wanted, *, extra=(), name='deriveProfile', universe='', used_inputs=None):
    """Produce a self-contained implication, its imports and dependency list.

    Explicit arguments to wrappers avoid depending on unrelated local instances.
    Helper names are local to this block and stable under unrelated additions.
    """
    facts = propagate([*canonical_rules(content), *extra], seed)
    return _render_derivation(content, seed, wanted, facts, name, universe, used_inputs=used_inputs)


def _render_derivation(content, seed, wanted, facts, name, universe, conflict=None, used_inputs=None):
    names = {lit: f'h{i}' for i, lit in enumerate(seed)}
    helpers, steps, modules = {}, [], set()

    used = set()

    def prove(lit):
        used.add(lit)
        if lit in names:
            return names[lit]
        rule = facts.get(lit)
        if not rule:
            raise ValueError(f'No reconstruction for {lit}')
        term = apply_rule(rule, lit)
        names[lit] = f'h{len(names)}'
        steps.append(f"  have {names[lit]} : {_lit(content, *lit, 'X')} := {term}")
        return names[lit]

    def apply_rule(rule, lit=None):
        if rule not in helpers:
            tag = f'{name}Rule{len(helpers)}'
            if rule.kind == 'canonical':
                t = content.theorems[rule.source]
                decl = '\n'.join(_implication(content, t)).replace('example ', f'theorem {tag} ', 1)
            else:
                decl = rule.render(content, tag)
            modules.update(rule.imports)
            helpers[rule] = tag, decl
        tag = helpers[rule][0]
        missing = opposite(lit) if lit else None
        args = ['hx' if b == missing else prove(b) for b in rule.premises]
        term = f"(@{tag} X t {' '.join(args)})"
        if lit != rule.conclusion:
            if rule.conclusion:
                neg = prove(opposite(rule.conclusion))
                term = f'{neg} {term}' if rule.conclusion[1] else f'{term} {neg}'
            if lit:
                term = ('Classical.byContradiction ' if lit[1] else '') + f'(fun hx ↦ {term})'
        return term

    terms = apply_rule(conflict) if conflict else _tuple([prove(lit) for lit in wanted])
    result = 'False' if conflict else conjunction(content, wanted)
    # The caller supplies the original profile in catalogue order. A smaller
    # conclusion may use only part of it, leaving some binders intentionally unused.
    args = ' '.join(f"({'' if l in used else '_'}h{i} : {_lit(content, *l, 'X')})"
                    for i, l in enumerate(seed))
    if any(rule.small_only for rule in helpers):
        universe = ''
    body = '\n'.join(decl for _, decl in helpers.values())
    body += f'\ntheorem {name} (X : Type{universe}) [t : TopologicalSpace X] {args} :\n'
    body += f'    {result} := by\n'
    body += ''.join(step + '\n' for step in steps) + f'  exact {terms}\n'
    modules.update(needed_hand_written_modules(body))
    if used_inputs is not None:
        used_inputs.update(used.intersection(seed))
    return sorted(modules), body, [r.source for r in helpers]


def failed_literal(content, seed, goal, extra):
    """Turn a refutation of seed + ¬goal into a reusable implication template.

    Deletion minimization is local to this unit-propagation proof. The template
    is still a proposal and must pass the ordinary Lean checker before reuse.
    """
    from textwrap import indent

    rules = [*canonical_rules(content), *extra]
    negative = opposite(goal)

    def conflict(premises):
        try:
            propagate(rules, [*premises, negative])
        except UnitConflict as err:
            return err

    core = sorted(set(seed))
    if goal in core or negative in core:
        return None
    # Discard premises outside the first conflict's dependency graph before
    # testing individual deletions on a potentially long space profile.
    initial = conflict(core)
    if initial is None:
        return None
    needed = set()
    stack = list(initial.rule.forbidden)
    while stack:
        lit = stack.pop()
        if lit in needed:
            continue
        needed.add(lit)
        reason = initial.facts[lit]
        if reason:
            stack.extend(x for x in reason.forbidden if x != opposite(lit))
    core = [x for x in core if x in needed]
    for premise in core.copy():
        trial = [x for x in core if x != premise]
        if conflict(trial):
            core = trial
    final = conflict(core)
    imports, block, deps = _render_derivation(
        content, [*core, negative], (), final.facts, 'deny', ' u', final.rule)
    small_only = any(r.small_only and r.source in deps for r in rules)
    if small_only:
        # Nested helpers share the ambient universe parameters.
        block = block.replace('(X : Type u)', '(X : Type)')
    marker = '\ntheorem deny '
    if marker in block:
        helpers_block, deny_block = block.split(marker, 1)
        preamble = re.sub(r'^theorem ', 'private theorem ', helpers_block.strip(), flags=re.M)
        deny_text = 'theorem deny ' + deny_block.strip()
    else:
        preamble = ''
        deny_text = block.strip()
    local = re.sub(r'^theorem ', 'have ', deny_text, flags=re.M)
    args = ' '.join(f'h{i}' for i in range(len(core)))
    finish = f'deny X {args}' if not goal[1] else f'Classical.byContradiction (deny X {args})'
    proof = 'by\n' + indent(local, '  ') + '\n  exact ' + finish
    return Rule(' / '.join(deps), tuple(core), goal, proof, tuple(imports), 'refutation',
                small_only, preamble)


def generated_targets(content, problems, directory=REPO_ROOT / "lean/TopologyByExample/OpenProblems"):
    """Read generated problems in their own modules so short names cannot collide."""
    rows, cells, skipped = {}, {}, []
    paths = sorted((directory / "FrontierMined").glob("*.lean"))
    paths.extend(directory / f"{name}.lean" for name in MINED_SUPPLEMENTS)
    for path in paths:
        module = ".".join(path.relative_to(directory).with_suffix("").parts)
        subset = [p for p in problems if p["lean_module"] == f"TopologyByExample.OpenProblems.{module}"]
        if subset:
            found, named, rest = targets(content, subset, path.read_text())
            rows.update(found)
            cells.update(named)
            skipped.extend(rest)
    return rows, cells, skipped


def catalogue_targets(content):
    problems = json.loads(DEFAULT_CATALOGUE_PATH.read_text())['problems']
    rows, cells, skipped = generated_targets(content, problems)
    # Half awards (one direction consistent) leave a problem open.
    records = {r.problem_id: r for r in load_solutions(DEFAULT_SOLUTIONS_PATH) if not r.is_half}
    return rows, cells, records, skipped


def catalogue_rows(content):
    rows, _, records, _ = catalogue_targets(content)
    return rows, {k: records[k] for k in rows if k in records}


def _solution(content, problem_id, catalogue=None):
    rows, records = catalogue or catalogue_rows(content)
    record = records.get(problem_id)
    if record is None or record.resolution != 'proved':
        raise ValueError(f'{problem_id} is not a proved single-carrier existence row')
    return rows[problem_id], record.lean_declaration


def existence_profile(content: Content, problem_id: str) -> list[Literal]:
    return _solution(content, problem_id)[0]


def can_reconstruct(content, problem_id, wanted):
    seed = existence_profile(content, problem_id)
    return set(wanted) <= propagate(canonical_rules(content), seed).keys()


def solution_module(declaration):
    """Resolve nested namespaces without assuming the solution filename is its ID."""
    parts = declaration.split('.')
    for end in range(len(parts) - 1, 3, -1):
        path = REPO_ROOT / 'lean' / Path(*parts[:end]).with_suffix('.lean')
        if path.is_file():
            return '.'.join(parts[:end])
    from .lean_index import DEFAULT_CACHE, LeanIndex
    matches = {d.module for d in LeanIndex.build(cache_path=DEFAULT_CACHE).declarations
               if d.name == declaration}
    if len(matches) != 1:
        raise ValueError(f'Cannot resolve solution module for {declaration}')
    return next(iter(matches))


def existence_proof(content, problem_id, wanted, *, extra=(), catalogue=None):
    """Return module names, helper declarations and a proof of the requested existential."""
    seed, declaration = _solution(content, problem_id, catalogue)
    imports, body, _ = reconstruct(content, seed, wanted, extra=extra)
    module = getattr(catalogue[1][problem_id], 'module', None) if catalogue else None
    imports = sorted(set(imports) | {module or solution_module(declaration)})
    variables = [f'a{i}' for i in range(len(seed))]
    proof = (f"by\n  obtain ⟨X, t, {', '.join(variables)}⟩ := {declaration}\n"
             f"  exact ⟨X, t, deriveProfile X {' '.join(variables)}⟩")
    return imports, body, proof
