"""Compile signed recipe derivations to indices for Slices.Recipe, without emitting proofs."""

from dataclasses import replace

from topology_by_example.content import (
    CONDITION_TRANSFERS,
    established_conditions,
    parse_expr,
    space_row,
    space_requirements,
)
from topology_by_example.sparse_studies import (
    register_recipe,
    solution_id,
    solution_literals,
    word,
)


class Compiler:
    """Intern operators, base profiles, and directed uses of transfer clauses."""

    def __init__(self, content, axioms=(), shared=None):
        self.axioms = axioms
        self.shared = shared
        self.common = {}
        self.content = replace(content, spaces=dict(content.spaces))
        self.named = set(content.spaces)
        self.bases = {}
        self.seeds = {}
        self.operators = {} if shared is None else shared.operators
        self.rules = {None: {}} if shared is None else shared.rules
        self.atoms = {} if shared is None else shared.atoms
        self.steps = {}
        self.known = {}

    def atom(self, prop, value=True):
        return self.atoms.setdefault((prop, value), len(self.atoms))

    def shared_base(self, sid):
        if self.shared is None or sid not in self.named:
            return False
        if sid not in self.common:
            c = self.content
            # A branch may reuse the whole unconditional profile only if none of
            # its Lean facts require this branch's additional hypotheses.
            if space_requirements(c, sid):
                self.common[sid] = False
                return False
            facts = space_row(c, sid).derivations
            self.common[sid] = all(
                pid in facts
                and facts[pid].value == d.value
                and facts[pid].status == "lean"
                for pid, d in space_row(c, sid, self.axioms).derivations.items()
                if d.status == "lean"
            )
        return self.common[sid]

    def register(self, sid):
        if self.shared_base(sid):
            self.shared.register(sid)
            return
        if sid in self.bases:
            return
        sp = self.content.spaces[sid]
        if sp.operator:
            self.operators.setdefault(sp.operator, len(self.operators))
            for arg in sp.args:
                self.register(arg)
        if sid in self.named:
            self.bases[sid] = len(self.bases)
            self.seeds[sid] = []

    def require(self, sid, prop):
        if self.shared_base(sid):
            return self.shared.require(sid, prop)
        c = self.content
        sp = c.spaces[sid]
        cond = prop.startswith("?")
        d = None if cond else space_row(c, sid, self.axioms).derivations[prop]
        atom = self.atom(prop, True if cond else d.value)
        known = self.known.setdefault(sid, set())
        if atom in known:
            return atom
        if sid in self.named and (
            d.asserted
            if d
            else (prop[1:] in sp.conditions or sp.family or not sp.operator)
        ):
            self.seeds[sid].append(atom)
        else:
            op = sp.operator
            inputs = [[], [], []]
            if cond:
                cid = prop[1:]
                transfer = CONDITION_TRANSFERS[cid, op]
                for i, arg in enumerate(sp.args):
                    if transfer == "always":
                        break
                    if established_conditions(c, arg).get(cid) == "lean":
                        inputs[i].append(self.require(arg, prop))
                        if transfer == "any":
                            break
                origin = prop
            else:
                t = c.theorems[d.theorem]
                origin = t.id
                if t.axioms:
                    raise ValueError(f"Rule {t.id} requires an explicit axiom context")
                if t.kind == "implication":
                    op = None
                roles = {None: 2, "result": 2, "arg1": 0, "arg2": 1}
                forward = False
                if t.kind == "transfer" and t.forward_lean is not None:
                    subjects = {
                        "result": sid,
                        **{f"arg{i}": a for i, a in enumerate(sp.args, 1)},
                    }
                    step = {(s, p, not v) for s, p, v in d.premises} | {
                        (sid, prop, d.value)
                    }
                    forward = any(
                        {(subjects[r], p, v) for r, p, v in clause} == step
                        and not t.clause_conditions(clause)
                        for clause in t.clauses
                    )
                for role, cid in () if forward else t.conditions:
                    slot = roles[role]
                    arg = sid if slot == 2 else sp.args[slot]
                    inputs[slot].append(self.require(arg, "?" + cid))
                for subj, pid, value in d.premises:
                    slot = 2 if subj == sid else sp.args.index(subj)
                    premise = self.require(subj, pid)
                    if premise != self.atom(pid, value):
                        raise ValueError(f"wrong premise sign for {subj}/{pid}")
                    inputs[slot].append(premise)
                    if slot == 0 and sp.args.count(subj) == 2:
                        inputs[1].append(premise)
            rule = (origin, *map(tuple, inputs), atom)
            bank = self.rules.setdefault(op, {})
            self.steps.setdefault(sid, []).append(
                2 * bank.setdefault(rule, len(bank)) + int(op is not None)
            )
        known.add(atom)
        return atom

    def add(self, study, witness):
        wanted = solution_literals(study.properties, witness["pattern"], study.ambient)
        if problem := solution_id(witness["recipe"]):
            # A solution is one existential, hence one seed for the entire profile.
            sid = (problem, tuple(wanted))
            self.bases.setdefault(sid, len(self.bases))
            self.seeds[sid] = [self.atom(*literal) for literal in wanted]
        else:
            sid = register_recipe(self.content, parse_expr(witness["recipe"]))
            self.register(sid)
            profile = space_row(self.content, sid, self.axioms)
            if profile.contradictions:
                raise ValueError(f"contradictory profile for {sid}")
            for prop, value in wanted:
                fact = profile.derivations.get(prop)
                if fact is None or fact.status != "lean" or fact.value != value:
                    raise ValueError(
                        f"{study.id}: {sid} does not establish {prop}={value}"
                    )
                self.require(sid, prop)
        return sid, word(witness["pattern"])

    def term(self, sid):
        if self.shared_base(sid):
            return self.shared.term(sid)
        if sid in self.bases:
            return self.bases[sid] + (len(self.shared.bases) if self.shared else 0)
        sp = self.content.spaces[sid]
        return [
            self.operators[sp.operator],
            *map(self.term, sp.args),
            self.steps.get(sid, []),
        ]


def compile_catalogue(content, selections=None):
    """Create one shared numbering for all studies in canonical file order."""
    from topology_by_example.sparse_studies import load_witnesses_config

    compiler = Compiler(content)
    tables = {}
    branches = {}
    groups = {}
    for sid, study in content.slices.items():
        if not study.sparse or not study.sparse.witnesses_path:
            continue
        witnesses = (selections or {}).get(sid)
        if witnesses is None:
            witnesses = load_witnesses_config(
                study.sparse.witnesses_path, study.properties
            )["witnesses"]
        tables[sid] = [compiler.add(study, w) for w in witnesses]
        groups[sid] = {}
        for entry in study.sparse.conditional_recipes:
            ax = entry.axioms
            if ax not in branches:
                branches[ax] = Compiler(content, ax, compiler)
            branch = branches[ax]
            key = register_recipe(branch.content, parse_expr(entry.recipe))
            row = space_row(branch.content, key, ax)
            pattern = "".join(
                str(int(row.derivations[p].value)) for p in study.properties
            )
            groups[sid].setdefault(ax, []).append(
                branch.add(study, {"recipe": entry.recipe, "pattern": pattern})
            )
    # Finalise terms after visiting every root so that shared subterms have all
    # facts needed by any caller. Supply both signs even on constant columns.
    for sid in tables:
        for p in content.slices[sid].properties:
            for value in (True, False):
                compiler.atom(p, value)
    atoms = [list(a) for a in compiler.atoms]
    tables = {
        k: (
            [(compiler.term(s), w) for s, w in rows],
            [
                (
                    list(branches).index(ax),
                    len(branches[ax].bases),
                    ax,
                    [(branches[ax].term(s), w) for s, w in group],
                )
                for ax, group in groups[k].items()
            ],
        )
        for k, rows in tables.items()
    }
    return atoms, compiler, branches, tables
