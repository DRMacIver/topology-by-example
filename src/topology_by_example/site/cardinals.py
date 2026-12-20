"""Views of cardinal profiles shared by the catalogue and individual spaces."""
from __future__ import annotations

from .. import cardinals as cf
from ..classic_six import Ledger
from ..content import consistency_covered, space_requirements, witness_only


_TREE = ("TBE-OP-11195", "Formalisation problem. Can changing the tree ultrafilters "
         "give π-weights ℵ₁ and 𝔠 in the same model with ℵ₁ < 𝔠?")
_NOVAK = ("TBE-OP-11197", "Formalisation problem. Can two choices in Novák’s construction "
          "give extent ℵ₀ for the square and the countable power in one case, "
          "and 𝔠 for both in the other?")


_TIGHT_NOVAK = [
    ("TBE-OP-11198", "Does every choice of accumulation points give character at most 2^𝔠?"),
    ("TBE-OP-11199", "Does every such choice give countable pseudocharacter?"),
]


class CardinalTables:
    questions = {
        "tight-novak": _TIGHT_NOVAK,
        "double-tight-novak": _TIGHT_NOVAK,
        "stone-cech-remainder": [("TBE-OP-11193", "Formalise the Bell–Kunen consistency "
                                  "result giving πχ < 𝔠.")],
        "countable-power-real-cofinite-fan": [("TBE-OP-11194", "Can its tightness be less than 𝔠?")],
        "ordinal-fan": [("TBE-OP-11196", "Formalisation problem. Can changing the enumerations "
                         "give threshold cofinalities ℵ₁ and ℵ₂ in the same model with 2^ℵ₁ = ℵ₂?")],
        **{sid: [_TREE] for sid in ("rigid-tree-layer", "rigid-tree-naturals-continuum-power",
                                   "rigid-tree-stone-cech-naturals")},
        **{sid: [_NOVAK] for sid in ("novak-space", "novak-space-square", "countable-power-novak-space",
                                    "novak-cofinite-extension-square", "countable-power-novak-cofinite-extension")},
    }
    functions = cf.FUNCTIONS
    symbols = cf.SYMBOLS
    orders = cf.ORDERS
    namespace = cf.NS
    keys = (*cf.FUNCTIONS, *(k for k in cf.CONSTANTS if k not in cf.SMALL))
    conditional = tuple(rule for rule in cf.RULES if rule.theorem.startswith("Standard."))

    def __init__(self, content, published):
        self.ledger = Ledger(content.root.parent)
        direct = cf.read_computations(content)
        self.profiles = {}
        self.relative = {}
        self.finite = set()
        self.unfloored = cf.finite_profiles(content)
        self.witness = set()
        self.used = set()
        self.ch = set()
        self.counts = dict.fromkeys(cf.FUNCTIONS, 0)
        self.explanations = {cf.NS + r.theorem: f"{cf.SYMBOLS[r.left]} ≤ {cf.SYMBOLS[r.right]}"
                             for r in cf.RULES if not r.needs}
        self.explanations.update({b.proof: f"Criterion for {cf.SYMBOLS[b.left]} {b.op} {cf.SYMBOLS[b.right]}"
                                  for b in cf.BRIDGES.values()})
        self.explanations[cf.NS + "card"] = "Infinite floor"
        self.explanations["Cardinal.aleph_one_le_iff"] = "Successor of ℵ₀"
        for k, (lo, hi, lower, upper) in cf.INTERVALS.items():
            self.explanations[lower] = f"{cf.SYMBOLS[lo]} ≤ {cf.SYMBOLS[k]}"
            self.explanations[upper] = f"{cf.SYMBOLS[k]} ≤ {cf.SYMBOLS[hi]}"
        self.explanations.update({
            "Order.succ_le_iff": "Successor bound", "Order.lt_succ_iff": "Successor bound",
            "Cardinal.power_le_power_left": "Monotonicity of exponentiation",
            cf.STANDARD + "continuum_lt_dominatingReal": "𝔠 < cof(ℕ^𝔠, ≤)",
            cf.STANDARD + "dominatingReal_le_power": "cof(ℕ^𝔠, ≤) ≤ 2^𝔠",
        })
        for rule in cf.RULES:
            if rule.needs:
                self.explanations[cf.NS + rule.theorem] = f"Bound on {cf.SYMBOLS[rule.left]}"
        from ..content import prefetch_space_rows
        prefetch_space_rows(published, published.spaces)
        space_data = []
        contexts = []
        for sid in published.spaces:
            items = direct.get(sid, ())
            facts = cf.premises(published, sid)
            only = witness_only(published, sid)
            gen_facts = None
            contexts.append((facts, items))
            if published.spaces[sid].family and (only or items):
                gen_facts = frozenset(lit for lit in facts if lit.removeprefix("~") not in only)
                contexts.append((gen_facts, ()))
            space_data.append((sid, items, facts, only, gen_facts))
        cf.prefetch_profiles(contexts)
        for sid, items, facts, only, gen_facts in space_data:
            self.relative[sid] = tuple(item for item in items if not set(item[:3]).intersection(cf.CONSTANTS))
            if "finite" in facts:
                self.finite.add(sid)
                self.used.add((sid, "finite"))
            p = cf.profile(facts, items)
            if gen_facts is not None:
                # Prefer a proof from the hypotheses of the entire family
                # whenever it yields the same displayed value or bounds.
                general = cf.profile(gen_facts)
                p = cf.Profile(p.order, {
                    key: general.values[key] if v.label(key) == general.values[key].label(key) else v
                    for key, v in p.values.items()})
            self.profiles[sid] = p
            names = {item[-1] for item in items} if published.spaces[sid].family else set()
            req = space_requirements(published, sid)
            for key, v in p.values.items():
                if v.exact:
                    self.counts[key] += 1
                if (not v.domain and v.exact not in {"aleph1", "c"}
                        and p.order.compare("aleph1", key) in {"≤", "="}
                        and p.order.compare(key, "c") in {"≤", "="}
                        and consistency_covered(published, (*req, "ch"))):
                    self.ch.add((sid, key))
                proof = v.proof
                props = {f.removeprefix("~") for f in proof.facts}
                if v.domain and "~t1" in facts:
                    props.add("t1")
                if props & only or names.intersection(proof.results):
                    self.witness.add((sid, key))
                self.used.update((sid, pid) for pid in props)

    def comparisons(self, sid: str) -> str:
        """Row-major matrix. Keep incomparable or inapplicable pairs unknown."""
        p = self.profiles[sid]
        keys = self.keys
        # (spaces with the same verified premises share an order: its matrix is made once)
        held = self.__dict__.setdefault("_matrices", {})
        hit = held.get(id(p.order))
        if hit is None or hit[0] is not p.order:
            compare = p.order.compare
            hit = held[id(p.order)] = (p.order, "".join([compare(a, b) for a in keys for b in keys]))
        matrix = hit[1]
        unknown = {k for k, v in p.values.items() if v.domain}
        if not unknown:
            return matrix
        bad = [k in unknown for k in keys]
        marks = iter(matrix)
        return "".join(["?" if a or b else x for a in bad for b, x in zip(bad, marks)])
