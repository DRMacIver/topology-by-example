"""Products of finite T₀ spaces with infinite rigid ordinal chains."""

from collections import defaultdict

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains


def literals(key, n, offset=0):
    return [(i + offset + 1) * (1 if key >> i & 1 else -1) for i in range(n)]


def guard(row):
    condition = chains.required_condition(row)
    return chains.AXIOM_LITERALS.get(condition, condition)


def products(c, th, decisions, evidence):
    """Use the full transfer matrix, including the precise closed-tail test."""
    result = {}
    n = th.nvars
    finite = defaultdict(list)
    for k, (hyp, _) in sorted(decisions.items()):
        r = decode_profile(k, th.all_props)
        if r["t0"] and r["finite"] and not r["subsingleton"]:
            assert hyp == "zfc" and r["alexandrov"]
            finite[r["pseudonormal"]].append(k)
    partners = []
    for k, e in sorted(evidence.items()):
        for v in chains.variants(e):
            r = decode_profile(k, th.all_props)
            assert r["t0"] and not r["finite"] and r["ultraconnected"]
            hyp, witness = decisions[k]
            if v["shape"]["tail"] == "times_omega":
                assert ",omega," in witness
                witness = witness.replace(",omega,", ",times_omega,")
            partners.append((k, v["all_closed_uncountable"], hyp, witness))
    with OperatorEngine(c, th, only={"product"}) as engine:
        op = engine.operators["product"]
        plan = engine.slice_plan(th.all_props)
        for pseudo, left in finite.items():
            inputs = [literals(x, n, op.arg1_offset) for x in left]
            right = []
            for y, large, _, _ in partners:
                extra = th.var["pseudonormal"] + op.result_offset
                right.append(literals(y, n, op.arg2_offset) + [extra if large or pseudo else -extra])
            matrix = engine.evaluate_edge_literals_matrix_indexed("product", inputs, right, plan)
            seen = set()
            for x, outputs in zip(left, matrix, strict=True):
                for (_, _, hyp, witness), z in zip(partners, outputs, strict=True):
                    assert z is not None, (x, witness)
                    seen.add(z)
                    if z in result:
                        continue
                    row = decode_profile(z, th.all_props)
                    assert row["artinian"] and row["t0"] and not row["finite"]
                    if guard(row) == hyp:
                        result[z] = hyp, f"product({decisions[x][1]},{witness})"
            assert seen <= result.keys(), len(seen - result.keys())
    return result

def hypotheses(guard):
    """Consequences used to combine witnesses with different cardinal requirements."""
    known = {guard, "zfc"}
    if guard == "continuum-at-least-aleph-omega":
        known.add("continuum-above-aleph-two")
    if "continuum-above-aleph-two" in known:
        known.add("~ch")
    if guard == "singular_gap_c_power":
        known.add("gap_c_power")
    return known


class Decisions:
    """Record a witness only when its hypotheses follow from the resulting signs."""

    def __init__(self, th):
        self.th = th
        self.complete = {}
        self.pending = defaultdict(dict)
        self.mask = sum(1 << (th.var[p] - 1) for p in (
            *chains.SIZE, "hereditarily-connected", "t0", "toronto", "lindelof"
        ))
        self.cache = {}

    def needed(self, key):
        state = key & self.mask
        if state not in self.cache:
            self.cache[state] = guard(decode_profile(state, self.th.all_props))
        return self.cache[state]

    def offer(self, key, witness, *requirements):
        if key in self.complete:
            return
        needed = self.needed(key)
        extra = set(requirements) - hypotheses(needed)
        if extra in ({"ch"}, {"~ch"}):
            side, = extra
            self.pending[key].setdefault(side, witness)
            cases = self.pending[key]
            if len(cases) == 2:
                witness = f"if-ch({cases['ch']},{cases['~ch']})"
                extra = set()
        if not extra:
            self.complete[key] = needed, witness
            self.pending.pop(key, None)


def uniform(c, th, decisions):
    """Products with each nontrivial indiscrete space in the chain list."""
    left, right = [], []
    for k in sorted(decisions):
        if k >> (th.var["subsingleton"] - 1) & 1:
            continue
        if k >> (th.var["t0"] - 1) & 1:
            left.append(k)
        if k >> (th.var["indiscrete"] - 1) & 1:
            right.append(k)
    out = Decisions(th)
    with OperatorEngine(c, th, only={"product"}) as engine:
        op = engine.operators["product"]
        plan = engine.slice_plan(th.all_props, ("artinian",))
        partners = [literals(y, th.nvars, op.arg2_offset) for y in right]
        for start in range(0, len(left), 2000):
            batch = left[start:start + 2000]
            inputs = [literals(x, th.nvars, op.arg1_offset) for x in batch]
            matrix = engine.evaluate_edge_literals_matrix_indexed("product", inputs, partners, plan)
            for x, outputs in zip(batch, matrix, strict=True):
                hx, wx = decisions[x]
                for y, z in zip(right, outputs, strict=True):
                    if z is None or z in out.complete or z in decisions:
                        continue
                    hy, wy = decisions[y]
                    out.offer(z, f"product({wx},{wy})", hx, hy)
    return out.complete
