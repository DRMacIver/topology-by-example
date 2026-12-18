# Parcel A-eub: exact upper bounds above the continuum

Read `common.md` first. File: `lean/TopologyByExample/Wip/DiscretelyLindelofEub.lean`.

## Target

```lean
theorem eubTheorem : EubTheorem
```

`EubTheorem` is defined in `DiscretelyLindelofDefs.lean`. Informally: let `lam` be a regular
cardinal with `2 ^ ℵ₀ < lam`, and let `f : Ordinal → ℕ → Ordinal` be strictly increasing modulo
finite sets on `[0, lam.ord)`. Then there is `h` with `f α <* h` for all `α < lam.ord`, and every
`g <* h` lies `<*` below some `f α`.

## Proof

`research.md`, "Proof of (A3)". This is Kojman's Theorem 9 (*The ABC of pcf*, arXiv:math/9512201,
§4) with the pigeonhole principle (`2 ^ ℵ₀ < lam`) replacing `I[λ]`, as in his Exercise 1. Outline:

1. Stabilisation lemma: a `≤*`-monotone map from `[0, lam.ord)` into a set of fewer than `lam`
   functions (or `⊆*`-monotone into `Set ℕ`) is eventually constant modulo finite sets.
   Pigeonhole: `Cardinal.infinite_pigeonhole_card` or a direct regularity argument.
2. A lub exists. Suppose not, and build `g ζ` for `ζ < ω₁` by well-founded recursion:
   - `g 0 = sup (f α + 1)`;
   - at successors, `min` with a witness that `g ζ` is not least;
   - at limits, `h^ζ_{α_ζ}`, where `h^ζ_α n` is the least `g ξ n` (`ξ < ζ`) that is `≥ f α n`.

   Derive the contradiction from eventual constancy of the nonincreasing ordinal sequences
   `ζ ↦ h^ζ_{α*} n`.
3. Any lub is an eub (the sets `B_α = {n : g' n < f α n}` stabilise).

You own every lemma about `≤*`/`<*` on `ℕ → Ordinal` that you need. Keep them general, stated
with `Filter.atTop` (or `Filter.cofinite`; on `ℕ` they agree: `Nat.cofinite_eq_atTop`). The
recursion over `ζ < ω₁` is the delicate part. One option: define the whole sequence by
`WellFounded.fix` on `Ordinal` with `Classical.choice` at each step, giving a junk value when no
witness exists, and prove the invariants by `Ordinal.induction` under the "no lub" hypothesis.
Another: prove "no strictly `⪇*`-decreasing `ω₁`-sequence of upper bounds of this shape" as a
lemma about any sequence satisfying the step properties, and construct the sequence separately.
