"""Compile signed recipe derivations to indices for Slices.Recipe, without emitting proofs."""

from dataclasses import replace

from topology_by_example.content import (
    CONDITION_TRANSFERS,
    established_conditions,
    parse_expr,
    space_row,
)
from topology_by_example.sparse_studies import (
    register_recipe,
    solution_id,
    solution_literals,
    word,
)


class Compiler:
    """Intern operators, base profiles, and directed uses of transfer clauses."""

    def __init__(self, content):
        self.content = replace(content, spaces=dict(content.spaces))
        self.named = set(content.spaces)
        self.bases = {}
        self.seeds = {}
        self.operators = {}
        self.rules = {}
        self.atoms = {}
        self.steps = {}
        self.known = {}

    def atom(self, prop, value=True):
        return self.atoms.setdefault((prop, value), len(self.atoms))

    def require(self, sid, prop):
        c = self.content
        sp = c.spaces[sid]
        cond = prop.startswith("?")
        d = None if cond else space_row(c, sid).derivations[prop]
        atom = self.atom(prop, True if cond else d.value)
        known = self.known.setdefault(sid, set())
        if atom in known:
            return atom
        if sid in self.named:
            self.bases.setdefault(sid, len(self.bases))
            self.seeds.setdefault(sid, []).append(atom)
        else:
            op = sp.operator
            self.operators.setdefault(op, len(self.operators))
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
            self.steps.setdefault(sid, []).append(bank.setdefault(rule, len(bank)))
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
            profile = space_row(self.content, sid)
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
        if sid in self.bases:
            return self.bases[sid]
        sp = self.content.spaces[sid]
        return [self.operators[sp.operator], *map(self.term, sp.args), self.steps[sid]]


def compile_catalogue(content, selections=None):
    """Create one shared numbering for all studies in canonical file order."""
    from topology_by_example.sparse_studies import load_witnesses_config

    compiler = Compiler(content)
    tables = {}
    for sid, study in content.slices.items():
        if not study.sparse or not study.sparse.witnesses_path:
            continue
        witnesses = (selections or {}).get(sid)
        if witnesses is None:
            witnesses = load_witnesses_config(
                study.sparse.witnesses_path, study.properties
            )["witnesses"]
        tables[sid] = [compiler.add(study, w) for w in witnesses]
    # Finalise terms after visiting every root so that shared subterms have all
    # facts needed by any caller. Supply both signs even on constant columns.
    for sid in tables:
        for p in content.slices[sid].properties:
            for value in (True, False):
                compiler.atom(p, value)
    return (
        [list(a) for a in compiler.atoms],
        compiler.seeds,
        {
            op: [
                (origin, list(left), list(right), list(current), out)
                for origin, left, right, current, out in compiler.rules[op]
            ]
            for op in compiler.operators
        },
        {k: [(compiler.term(s), w) for s, w in rows] for k, rows in tables.items()},
    )
