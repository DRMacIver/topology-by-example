"""Views of cardinal profiles shared by the catalogue and individual spaces."""
from __future__ import annotations

from .. import cardinals as cf
from ..classic_six import Ledger
from ..content import consistency_covered, space_requirements, witness_only


class CardinalTables:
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
        for sid in published.spaces:
            items = direct.get(sid, ())
            facts = cf.premises(published, sid)
            self.relative[sid] = tuple(item for item in items if not set(item[:3]).intersection(cf.CONSTANTS))
            if "finite" in facts:
                self.finite.add(sid)
                self.used.add((sid, "finite"))
            p = cf.profile(facts, items)
            only = witness_only(published, sid)
            if published.spaces[sid].family and (only or items):
                # Prefer a proof from the hypotheses of the entire family
                # whenever it yields the same displayed value or bounds.
                general = cf.profile(frozenset(
                    lit for lit in facts if lit.removeprefix("~") not in only))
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
        bad = {k for k, v in p.values.items() if v.domain}
        return "".join("?" if a in bad or b in bad else p.order.compare(a, b)
                       for a in self.keys for b in self.keys)
