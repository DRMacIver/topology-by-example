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
    ("TBE-OP-11198", "Every choice of accumulation points gives character greater than 2^𝔠."),
    ("TBE-OP-11199", "Does every choice of accumulation points give countable pseudocharacter?"),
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
    unfloored_functions = cf.UNFLOORED
    symbols = cf.SYMBOLS
    orders = cf.ORDERS
    namespace = cf.NS
    keys = (*cf.FUNCTIONS, *(k for k in cf.CONSTANTS if k not in cf.SMALL))
    conditional = tuple(
        rule for rule in cf.RULES
        if rule.guards and not rule.needs and (rule.left, rule.right, *rule.guards) not in cf.ORDERS
        and rule.left in cf.FUNCTIONS and rule.right in cf.FUNCTIONS
    )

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
        val_cache: dict[int, tuple[cf.Value, str | None, frozenset[str], frozenset[str]]] = {}
        prof_summary_cache: dict[int, tuple[cf.Profile, tuple[str, ...], frozenset[str], frozenset[str], tuple[tuple[str, bool, str | None, frozenset[str], frozenset[str]], ...]]] = {}
        order_between_cache: dict[int, tuple[cf.Order, set[str]]] = {}
        ch_cov_cache: dict[tuple[str, ...], bool] = {}
        le_eq = {"≤", "="}
        aleph1_c = {"aleph1", "c"}
        used_add = self.used.add
        used_update = self.used.update
        ch_add = self.ch.add
        witness_add = self.witness.add
        counts = self.counts
        for sid, items, facts, only, gen_facts in space_data:
            self.relative[sid] = tuple(item for item in items if not set(item[:3]).intersection(cf.CONSTANTS)) if items else ()
            if "finite" in facts:
                self.finite.add(sid)
                used_add((sid, "finite"))
            p = cf.profile(facts, items)
            if gen_facts is not None:
                # Prefer a proof from the hypotheses of the entire family
                # whenever it yields the same displayed value or bounds.
                general = cf.profile(gen_facts)
                p = cf.Profile(p.order, {
                    key: general.values[key] if v.label(key) == general.values[key].label(key) else v
                    for key, v in p.values.items()})
            self.profiles[sid] = p
            names = {item[-1] for item in items} if (items and published.spaces[sid].family) else ()
            req = space_requirements(published, sid)
            req_ch = ch_cov_cache.get(req)
            if req_ch is None:
                req_ch = ch_cov_cache[req] = consistency_covered(published, (*req, "ch"))
            between = None
            if req_ch:
                oid = id(p.order)
                ohit = order_between_cache.get(oid)
                if ohit is None or ohit[0] is not p.order:
                    cmp = p.order.compare
                    bset = {k for k in cf.FUNCTIONS if cmp("aleph1", k) in le_eq and cmp(k, "c") in le_eq}
                    ohit = order_between_cache[oid] = (p.order, bset)
                between = ohit[1]
            has_not_t1 = "~t1" in facts
            pid_p = id(p)
            phit = prof_summary_cache.get(pid_p)
            if phit is None or phit[0] is not p:
                exact_keys: list[str] = []
                all_props_s: set[str] = set()
                has_domain = False
                entries: list[tuple[str, bool, str | None, frozenset[str], frozenset[str]]] = []
                for key, v in p.values.items():
                    vid = id(v)
                    vhit = val_cache.get(vid)
                    if vhit is None or vhit[0] is not v:
                        proof = v.proof
                        vhit = val_cache[vid] = (
                            v,
                            v.exact,
                            frozenset(f.removeprefix("~") for f in proof.facts),
                            frozenset(proof.results),
                        )
                    _, exact, props, results = vhit
                    if exact:
                        exact_keys.append(key)
                    dom = bool(v.domain)
                    if dom:
                        has_domain = True
                    all_props_s.update(props)
                    entries.append((key, dom, exact, props, results))
                all_props_f = frozenset(all_props_s)
                all_props_t1 = (all_props_f | {"t1"}) if has_domain else all_props_f
                phit = prof_summary_cache[pid_p] = (p, tuple(exact_keys), all_props_f, all_props_t1, tuple(entries))
            _, exact_keys_t, all_props_f, all_props_t1, entries_t = phit
            for key in exact_keys_t:
                counts[key] += 1
            used_props = all_props_t1 if has_not_t1 else all_props_f
            if used_props:
                used_update((sid, pid) for pid in used_props)
            if between is not None:
                for key, dom, exact, _, _ in entries_t:
                    if not dom and exact not in aleph1_c and key in between:
                        ch_add((sid, key))
            if only or names:
                for key, dom, _, props, results in entries_t:
                    if dom and has_not_t1 and "t1" not in props:
                        if (only and ("t1" in only or not props.isdisjoint(only))) or (names and not names.isdisjoint(results)):
                            witness_add((sid, key))
                    elif (only and not props.isdisjoint(only)) or (names and not names.isdisjoint(results)):
                        witness_add((sid, key))

    def comparisons(self, sid: str) -> str:
        """Row-major matrix. Keep incomparable or inapplicable pairs unknown."""
        p = self.profiles[sid]
        keys = self.keys
        # (spaces with the same verified premises share an order: its matrix is made once)
        held = self.__dict__.setdefault("_matrices", {})
        hit = held.get(id(p.order))
        if hit is None or hit[0] is not p.order:
            order = p.order
            closure = getattr(order, "_closure", None)
            if closure is not None and not getattr(order, "_live", True) and hasattr(closure, "comparison_matrix"):
                key_idx = self.__dict__.get("_key_indices")
                if key_idx is None:
                    from ..cardinals import _INDEX
                    key_idx = self.__dict__["_key_indices"] = [_INDEX.get(k, -1) for k in keys]
                mat = closure.comparison_matrix(key_idx)
            else:
                compare = order.compare
                mat = "".join([compare(a, b) for a in keys for b in keys])
            hit = held[id(order)] = (order, mat)
        matrix = hit[1]
        unknown = {k for k, v in p.values.items() if v.domain}
        if not unknown:
            return matrix
        bad = [k in unknown for k in keys]
        marks = iter(matrix)
        return "".join(["?" if a or b else x for a in bad for b, x in zip(bad, marks)])

    def warm_matrices(self) -> None:
        """Pre-populate the order comparison matrix cache once before forking workers."""
        for sid in self.profiles:
            self.comparisons(sid)
