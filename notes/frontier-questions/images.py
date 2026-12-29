"""Test whether one Boolean profile can have all the required operator images.

This independent rejection test uses the inputs of the release, with no reserve,
score or graph. Assign a block of variables to each space. Block zero is the
unknown space, shared across all the constructions simultaneously.
"""
import argparse
from collections import defaultdict
import json
from pathlib import Path

from pysat.solvers import Minisat22


BASES = """empty-space one-point-space sierpinski-space two-point-indiscrete
three-point-discrete discrete-naturals cofinite-naturals rationals real-line
sorgenfrey-line unit-interval plane plane-two-origins two-branch-line real-branching-line
circle sphere torus real-projective-plane klein-bottle cantor-set
knaster-kuratowski-fan omega-one long-ray""".split()


def dimacs(code):
    return (1 + code // 2) * (-1 if code % 2 else 1)


def translate(lit, offset):
    return lit + offset if lit > 0 else lit - offset


def setup(solver, kb, pool, bases=BASES):
    """Include each applicable unary image, square and ordered mixed pair."""
    if kb["fingerprint"] != pool["kb_fingerprint"] or not pool["zero_shadow"]:
        raise ValueError("mismatched or hypothetical inputs")
    n = len(pool["prop_ids"])
    properties = {pid: i + 1 for i, pid in enumerate(pool["prop_ids"])}
    guards = {cid: n + i + 1 for i, cid in enumerate(pool["cond_ids"])}
    width = n + len(guards)

    def sign(pid, value):
        return properties[pid] if value else -properties[pid]

    # In addition to unconditional clauses, include the guarded implications.
    # A trigger suffices to prove a guard. Its absence imposes no constraint.
    theory = [[dimacs(l) for l in clause] for clause in pool["zfc_clauses"]]
    for ci, code in pool["cond_triggers"]:
        theory.append([-dimacs(code), n + ci + 1])
    # Two guards also have exact property definitions.
    for cond, pid in (("nonempty", "empty-space-property"), ("nontrivial", "subsingleton")):
        if pid in properties:
            theory.extend([[guards[cond], properties[pid]], [-guards[cond], -properties[pid]]])
    theory.append([-guards["nontrivial"], guards["nonempty"]])
    for rule in kb["implications"]:
        if rule["axioms"] or not rule["conditions"]:
            continue
        clause = [-sign(*p) for p in rule["hypotheses"]]
        clause.extend(-guards[c] for c in rule["conditions"])
        if rule["conclusion"]:
            clause.append(sign(*rule["conclusion"]))
        theory.append(clause)

    def space(block):
        start = block * width
        solver.append_formula([[translate(l, start) for l in cl] for cl in theory])
        return start

    # Use one profile per named argument, including the known side conditions.
    # Aliases of a profile have the same known signs. We may use its
    # representative in all the corresponding constructions.
    unknown = space(0)
    fixed = []
    for i in sorted({pool["named_indices"][name] for name in bases}):
        p = pool["profiles"][i]
        start = space(1 + len(fixed))
        fixed.append(start)
        mask = sum(word << (64 * j) for j, word in enumerate(p["bits"]["words"]))
        for code in range(2 * n):
            if mask >> code & 1:
                solver.add_clause([translate(dimacs(code), start)])
        for ci in range(len(guards)):
            if p["cond_bits"] >> ci & 1:
                solver.add_clause([start + n + ci + 1])

    transfers = defaultdict(list)
    for theorem in kb["transfers"]:
        if theorem["axioms"] or theorem.get("hypothetical"):
            continue
        for cl in theorem["clauses"]:
            literals = [(l["role"], sign(l["property"], l["positive"])) for l in cl["literals"]]
            # The compiled clauses carry the guards for their particular direction.
            literals.extend((role, -guards[c]) for role, c in cl["conditions"])
            transfers[theorem["operator"]].append(literals)
    preservation = defaultdict(list)
    for op, ci, mode in pool["op_cond_transfers"]:
        preservation[op].append((n + ci + 1, mode))

    images = 0
    for op in kb["operators"]:
        name, arity = op["id"], op["arity"]
        if op["stub"] or arity not in (1, 2) or name not in transfers:
            continue
        arguments = [(unknown,)] if arity == 1 else [(unknown, unknown)]
        if arity == 2:
            for base in fixed:
                arguments.extend([(base, unknown), (unknown, base)])
        for args in arguments:
            result = space(1 + len(fixed) + images)
            images += 1
            offsets = {"result": result, **{f"arg{k}": x for k, x in enumerate(args, 1)}}
            for clause in transfers[name]:
                solver.add_clause([translate(l, offsets[role]) for role, l in clause])
            for c, mode in preservation[name]:
                if mode == 0:  # always
                    solver.add_clause([result + c])
                elif mode == 1:  # all inputs
                    solver.add_clause([result + c] + [-(x + c) for x in args])
                elif mode == 2:  # any input
                    for x in args:
                        solver.add_clause([result + c, -(x + c)])
                else:
                    raise ValueError(f"unknown preservation mode {mode}")
    return len(fixed), images


def conflicts(solver, queries):
    """Test the signed conjunctions on the shared input, retaining learnt clauses."""
    if not solver.solve():
        raise ValueError("inconsistent background theory")
    for i, query in enumerate(queries):
        if not solver.solve(assumptions=[dimacs(l) for l in query]):
            yield i
        if (i + 1) % 1000 == 0:
            print(f"Checked {i + 1} questions.", flush=True)


def grouped_conflicts(solver, queries, clauses):
    """Reuse a model only when it explicitly contains every requested sign.

    The inexpensive theory of the input alone suggests groups of questions
    to try together. A failure for a group never rejects a member of it.
    """
    if not solver.solve():
        raise ValueError("inconsistent background theory")
    rows = [frozenset(map(dimacs, q)) for q in queries]
    pending = list(range(len(rows)))
    models = 0
    theory = [list(map(dimacs, clause)) for clause in clauses]
    with Minisat22(bootstrap_with=theory) as base:
        while pending:
            i = pending[0]
            attempt = rows[i]
            # A short look ahead usually finds several compatible questions.
            for j in pending[1:65]:
                combined = attempt | rows[j]
                if base.solve(assumptions=sorted(combined)):
                    attempt = combined
            if not solver.solve(assumptions=sorted(attempt)):
                if attempt == rows[i] or not solver.solve(assumptions=sorted(rows[i])):
                    yield i
                    pending.pop(0)
                    continue
            # Every image and fixed input in this assignment can be reused
            # unchanged. Check membership against the actual model, even for
            # the questions used to find it.
            model = set(solver.get_model())
            if not rows[i] <= model:
                raise ValueError("solver returned an incomplete model")
            pending = [j for j in pending if not rows[j] <= model]
            models += 1
            if models % 100 == 0:
                print(f"Checked {len(rows) - len(pending)} questions.", flush=True)
    print(f"Used {models} satisfying assignments for {len(rows)} questions.", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="directory containing the rebuilt inputs")
    parser.add_argument("--bundle", type=Path, required=True, help="unpacked archive")
    parser.add_argument("--individual", action="store_true", help="solve each question separately")
    args = parser.parse_args()
    pool = json.loads((args.work / "pool.json").read_bytes())
    kb = json.loads((args.work / "kb.json").read_bytes())
    manifest = json.loads((args.bundle / "manifest.json").read_bytes())
    if manifest["kb_fingerprint"] != pool["kb_fingerprint"]:
        raise ValueError("wrong release revision")
    codes = {prefix + pid: 2 * i + sign for i, pid in enumerate(pool["prop_ids"])
             for sign, prefix in enumerate(("", "~"))}
    queries = [[codes[lit] for lit in json.loads(line)["literals"]]
               for line in (args.bundle / "questions.jsonl").read_bytes().splitlines()]
    if len(queries) != manifest["question_count"] or len(queries) not in (1_000, 10_000):
        raise ValueError("unexpected number of questions in the archive")
    with Minisat22() as solver:
        fixed, images = setup(solver, kb, pool)
        if (fixed, images) != (24, 626):
            raise ValueError("unexpected operator inventory")
        print(f"Checking {images} images with {fixed} fixed arguments.", flush=True)
        rejected = list(conflicts(solver, queries) if args.individual
                        else grouped_conflicts(solver, queries, pool["zfc_clauses"]))
    if rejected:
        raise ValueError(f"{len(rejected)} incompatible profiles")
    print("All questions passed the joint operator check.")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
