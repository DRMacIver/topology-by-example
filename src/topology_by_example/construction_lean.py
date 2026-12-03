"""Reconstruct construction-query witnesses as checkable Lean declarations.

Rendering never certifies its output. Recipes and requested facts are replayed
against isolated Lean-status inputs; the generated conjunction and existential
proofs must subsequently compile, including their standard-axiom checks.
"""
from __future__ import annotations

from dataclasses import replace
import hashlib
import re
from typing import Any

from .conditional_lean import ConditionalProof, render_logic_pool, render_rules
from .construction_knowledge import lean_only_content
from .construction_queries import parse_recipe
from .content import (
    Content, axiom_closure, evaluate, expr_str, induced_clauses,
    space_requirements, space_row,
)
from .content_lean import (
    _induced, _lit, _proof, axiom_statement, hand_written_modules, required_axiom_name,
)
from .recipe_validation import validate_recipe
from .sparse_studies import register_recipe, recipe_type


NAMESPACE = 'ConstructionWitnessCertificate'


def _binders(content, assumptions):
    return ''.join(f' (branchAxiom{i} : {axiom_statement(content, axiom)})'
                   for i, axiom in enumerate(assumptions, 1))


def _application(name, assumptions):
    if not assumptions:
        return name
    return '(' + name + ' ' + ' '.join(f'branchAxiom{i}'
                                       for i in range(1, len(assumptions) + 1)) + ')'


class SharedProof(ConditionalProof):
    """Share reconstructed facts, with an explicit fixed axiom context per lemma.

    Local axiom-implication proofs belong to one lemma only. Saving/restoring
    ``ax`` prevents a later lemma from referring to an earlier lemma's local
    hypothesis; recursively shared premises receive the same explicit binders.
    """

    def __init__(self, content, axioms=(), *, logic_pool=None):
        super().__init__(
            content, tuple(axioms),
            logic_pool={} if logic_pool is None else logic_pool,
            initial_lines=[],
        )
        self.declarations = []
        self._base_axioms = dict(self.ax)

    def prove(self, sid, pid):
        key = sid, pid
        if key in self.done:
            return self.done[key]
        d = space_row(self.c, sid, self.axioms).derivations[pid]
        sp = self.c.spaces[sid]
        target = _lit(self.c, pid, d.value, sp.lean['type'])
        if d.asserted and not d.family and sp.values[pid].value != 'independent':
            v = sp.values[pid]
            term = _proof(v.lean, v.lean_proof)
            name = 'fact' + str(len(self.declarations))
            self.declarations.append(
                f'theorem {name}{_binders(self.c, self.axioms)} : {target} := {term}'
            )
            self.done[key] = _application(name, self.axioms)
            return self.done[key]
        outer_lines, outer_axioms = self.lines, self.ax
        self.lines, self.ax = [], dict(self._base_axioms)
        try:
            result = super().prove(sid, pid)
            name = 'fact' + str(len(self.declarations))
            order_props = ('linearly-orderable', 'complete-linearly-orderable')
            uses_order = d.value and (
                pid in order_props or any(p in order_props for _, p, _ in d.premises)
            )
            if uses_order:
                order_witness = (
                    '  | exact ⟨inferInstance, inferInstance⟩\n' if pid in order_props else ''
                )
                self.declarations.append(
                    f'theorem {name}{_binders(self.c, self.axioms)} : {target} := by\n'
                    '  first\n  | infer_instance\n' + order_witness + '  |\n'
                    + '\n'.join('    ' + line for block in self.lines for line in block.splitlines())
                    + '\n    exact ' + result
                )
            else:
                self.declarations.append(
                    f'theorem {name}{_binders(self.c, self.axioms)} : {target} := by\n'
                    + '\n'.join('  ' + line for block in self.lines for line in block.splitlines())
                    + '\n  exact ' + result
                )
            self.done[key] = _application(name, self.axioms)
            return self.done[key]
        finally:
            self.lines, self.ax = outer_lines, outer_axioms


def _with_induced_rules(content):
    """Reuse the existing homeomorphism proof generator for induced clauses.

    The ordinary evaluator defers these to characterisations. Materialising
    checked implication templates in this scratch view lets ConditionalProof
    replay them by its normal implication path, including contraposition.
    Only used templates are reconstructed, against the original view, after
    the proof tree is known. Unrelated characterisations cannot obstruct or
    enlarge an export whose proofs do not need them.
    """
    additions, clauses = {}, {}
    for clause in induced_clauses(content):
        if clause.status != 'lean':
            continue
        name = f'construction_induced.{clause.characterisation}.{clause.property}.{clause.value}'
        if name in content.theorems:
            raise ValueError(f'generated implication identifier collision: {name}')
        declaration = '«' + name + '»'
        clauses[name] = clause
        additions[name] = replace(clause.theorem, id=name, lean=declaration,
                                  lean_proof=None, induced_by=None)
    # replace drops runtime caches computed before the additional templates.
    return replace(content, theorems={**content.theorems, **additions}), clauses


def _required_context(content, sids, assumptions, *, name_prefix=''):
    """Bind requirement names occurring in carriers and direct proof metadata.

    A carrier can itself depend on an axiom proof. Derived requirements are
    reconstructed as closed helper theorems; they are never added as extra
    hypotheses. Substitution is confined to this renderer's private content.
    """
    names, declarations = {}, []
    required = sorted({a for sid in sids for a in space_requirements(content, sid)})
    for axiom in required:
        if axiom in assumptions:
            term = f'branchAxiom{assumptions.index(axiom) + 1}'
        else:
            prover = ConditionalProof(content, assumptions)
            proof = prover.axiom(axiom)
            name = name_prefix + 'contextAxiom' + str(len(declarations))
            declarations.append(
                f'theorem {name}{_binders(content, assumptions)} : {axiom_statement(content, axiom)} := by\n'
                + '\n'.join('  ' + line for block in prover.lines for line in block.splitlines())
                + f'\n  exact {proof}\nassert_standard_axioms {name}'
            )
            term = _application(name, assumptions)
        names[required_axiom_name(axiom)] = term
    if not names:
        return declarations
    pattern = re.compile(r'(?<![\w\'])(' + '|'.join(re.escape(n) for n in names) + r')(?![\w\'])')

    def substitute(text):
        return pattern.sub(lambda match: names[match[0]], text) if text is not None else None

    # Recursive argument spaces occur in direct premises and condition proofs.
    visited = set()

    def visit(sid):
        if sid in visited:
            return
        visited.add(sid)
        space = content.spaces[sid]
        if space.lean is not None:
            space.lean = {**space.lean, 'type': substitute(space.lean['type'])}
        space.witness = {k: substitute(v) for k, v in space.witness.items()}
        space.witness_proofs = {k: substitute(v) for k, v in space.witness_proofs.items()}
        space.values = {
            pid: replace(value, lean=substitute(value.lean), lean_proof=substitute(value.lean_proof),
                         cases=tuple(replace(case, lean=substitute(case.lean),
                                             lean_proof=substitute(case.lean_proof)) for case in value.cases))
            for pid, value in space.values.items()
        }
        space.conditions = {cid: replace(condition, lean=substitute(condition.lean),
                                         lean_proof=substitute(condition.lean_proof))
                            for cid, condition in space.conditions.items()}
        for argument in space.args:
            visit(argument)

    for sid in sids:
        visit(sid)
    return declarations


def _assignment(content, value):
    if not isinstance(value, (list, tuple)) or not value:
        raise ValueError('witness assignment must be a nonempty list of (property, bool) pairs')
    result = {}
    for literal in value:
        if not isinstance(literal, (list, tuple)) or len(literal) != 2:
            raise ValueError('witness assignment must contain (property, bool) pairs')
        prop, bit = literal
        if not isinstance(prop, str) or prop not in content.properties:
            raise ValueError(f'unknown witness property: {prop!r}')
        if not isinstance(bit, bool):
            raise ValueError(f'witness property value must be bool: {prop}')
        if content.properties[prop].lean is None:
            raise ValueError(f'property lacks a Lean expression: {prop}')
        if prop in result and result[prop] != bit:
            raise ValueError(f'contradictory witness assignment: {prop}')
        result[prop] = bit
    return tuple(result.items())


def _check_values(row, assignment, recipe):
    if row.contradictions:
        raise ValueError(f'contradictory witness recipe: {recipe}')
    for prop, bit in assignment:
        value = row.derivations.get(prop)
        if value is None or value.status != 'lean' or value.value != bit:
            raise ValueError(f'witness value is not verified: {recipe}/{prop}={bit}')


def render_witnesses(content: Content, witnesses, *, assume=()) -> tuple[str, dict[str, Any]]:
    """Render partial-query conjunctions and actual-space existence proofs.

    ``witnesses`` is an iterable of mappings with a unique nonnegative integer
    ``query_index``, a recipe string, and nonempty ``assignment`` pairs
    ``(canonical_property_id, bool)``. Queries need not share their properties.
    Duplicate equal literals are normalised; contradictory literals are errors.
    Only explicitly supplied axioms become hypothesis binders. Every requested
    value is replayed before proof reconstruction; no search status is trusted.
    Returned manifest status remains ``generated-unchecked`` until Lean runs.
    """
    supplied_assumptions = tuple(assume)
    for axiom in supplied_assumptions:
        if not isinstance(axiom, str) or axiom.removeprefix('~') not in content.axioms:
            raise ValueError(f'unknown axiom: {axiom!r}')
        if content.axioms[axiom.removeprefix('~')].lean is None:
            raise ValueError(f'axiom lacks a Lean statement: {axiom}')
    assumptions = tuple(dict.fromkeys(supplied_assumptions))
    view = lean_only_content(content)
    closure = axiom_closure(view, assumptions)
    if any('~' + a in closure for a in closure if not a.startswith('~')):
        raise ValueError('contradictory axiom assumptions')
    for axiom in closure:
        if view.axioms[axiom.removeprefix('~')].lean is None:
            raise ValueError(f'axiom lacks a Lean statement: {axiom}')
    original_view = view
    view, induced_clauses_by_id = _with_induced_rules(view)
    entries, seen = [], set()
    for witness in witnesses:
        if not isinstance(witness, dict):
            raise ValueError('each witness must be an object')
        index = witness.get('query_index')
        if type(index) is not int or index < 0 or index in seen:
            raise ValueError('witness query_index must be a unique nonnegative integer')
        seen.add(index)
        text = witness.get('recipe')
        if not isinstance(text, str):
            raise ValueError('witness recipe must be a string')
        assignment = _assignment(view, witness.get('assignment'))
        expression = parse_recipe(text)
        validate_recipe(view, expression, assumptions)
        recipe = expr_str(expression)
        recipe_type(view, expression)  # Reject absent carrier metadata before registering.
        _check_values(evaluate(view, expression, assumptions), assignment, recipe)
        sid = register_recipe(view, expression)
        _check_values(space_row(view, sid, assumptions), assignment, recipe)
        entries.append((index, recipe, assignment, sid))
    context = _required_context(view, [sid for _, _, _, sid in entries], assumptions)
    prover = SharedProof(view, assumptions)
    bodies, manifest_witnesses = [], []
    binders = _binders(view, assumptions)
    for index, recipe, assignment, sid in entries:
        typ = view.spaces[sid].lean['type']
        names = [prover.prove(sid, prop) for prop, _ in assignment]
        terms = [_lit(view, prop, bit, typ) for prop, bit in assignment]
        conjunction = ' ∧ '.join('(' + term + ')' for term in terms)
        proof = names[0] if len(names) == 1 else '⟨' + ', '.join(names) + '⟩'
        witness_name, exists_name = f'witness{index}', f'existsWitness{index}'
        abstract = ' ∧ '.join('(' + _lit(view, prop, bit, 'X') + ')' for prop, bit in assignment)
        existence = [f'  ⟨({typ}), inferInstance, {_application(witness_name, assumptions)}⟩']
        # Ordinal subtypes can live in Type 1 while being small in Type 0.
        # Keep the existential in Type: transport to a small homeomorphic copy
        # using the property's checked invariance theorem, never a universe axiom.
        invariants = [view.properties[prop].lean_invariant for prop, _ in assignment]
        if all(invariants):
            transported = []
            for invariant, (_, bit), name in zip(invariants, assignment, names):
                iff = f'({invariant} smallEquiv.homeomorph)'
                if not bit:
                    iff = f'(not_congr {iff})'
                transported.append(f'{iff}.mpr {name}')
            small_proof = (transported[0] if len(transported) == 1 else
                           '⟨' + ', '.join(transported) + '⟩')
            existence = [
                '  first', f'  | exact {existence[0].strip()}',
                f'  | let smallEquiv := (equivShrink.{{0}} ({typ})).symm',
                '    let := smallEquiv.topologicalSpace',
                f'    refine ⟨Shrink.{{0}} ({typ}), inferInstance, ?_⟩',
                f'    exact {small_proof}',
            ]
        bodies += [
            f'-- Query {index}: {recipe}',
            f'theorem {witness_name}{binders} : {conjunction} := {proof}',
            f'assert_standard_axioms {witness_name}',
            f'theorem {exists_name}{binders} : ∃ (X : Type) (_t : TopologicalSpace X), {abstract} :=' +
            (' by' if all(invariants) else ''),
            '\n'.join(existence),
            f'assert_standard_axioms {exists_name}', '',
        ]
        manifest_witnesses.append({
            'query_index': index, 'recipe': recipe,
            'assignment': [[prop, bit] for prop, bit in assignment], 'carrier': typ,
            'witness': NAMESPACE + '.' + witness_name,
            'existence': NAMESPACE + '.' + exists_name,
        })
    induced = []
    for name in sorted(prover.rules & induced_clauses_by_id.keys()):
        lines = _induced(original_view, induced_clauses_by_id[name])
        lines[0] = lines[0].replace('example ', f'private theorem «{name}» ', 1)
        lines[0] = lines[0].replace('(X : Type u)', '{X : Type _}')
        induced.append('\n'.join(lines))
    imports = ['Mathlib', 'TopologyByExample.Crosswalk.AssertDecl', *hand_written_modules()]
    header = '''/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
'''
    header += '\n'.join('import ' + module for module in dict.fromkeys(imports))
    header += '''
/-!
# Construction-query witnesses

GENERATED, UNCHECKED: compile this file before treating it as a certificate.
Each theorem proves only its requested signed properties of its actual carrier.
All additional set-theoretic assumptions are explicit proposition hypotheses.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
set_option maxHeartbeats 0
-- Generated proof branches can become unnecessary after instance search.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Every shared fact retains the same explicit context, even if it needs less.
set_option linter.unusedVariables false
set_option Elab.async false
'''
    source = header + f'namespace {NAMESPACE}\n\n'
    source += '\n\n'.join(induced + context + render_rules(view, prover.rules)
                          + render_logic_pool(prover.logic_pool)
                          + prover.declarations + bodies)
    source += f'\nend {NAMESPACE}\n'
    manifest = {
        'status': 'generated-unchecked', 'namespace': NAMESPACE,
        'assumptions': list(assumptions), 'assumption_closure': sorted(closure),
        'witnesses': manifest_witnesses,
        'source_sha256': hashlib.sha256(source.encode('utf-8')).hexdigest(),
    }
    return source, manifest
