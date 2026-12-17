# Parcel B-lemma: `H δ` is Lindelöf (Lemma 3.1 of the paper)

Read `common.md` first. File: `lean/TopologyByExample/Wip/DiscretelyLindelofLindelof.lean`.

## Target

```lean
theorem ScaleData.isLindelof_HS (S : ScaleData) {δ : Ordinal.{0}} (hδ : δ < S.lam.ord) :
    IsLindelof (S.HS δ)
```

`ScaleData`, `Space`, its refined topology, `HS`, `H`, `D`, `B` and `toCube` are defined in
`DiscretelyLindelofDefs.lean`.

## Proof

`research.md`, "Proof of (B4)". It uses only:

- the cube is compact (a product of the compact `Set.Iic (κ n).ord`);
- `D β n` is closed in the cube (for `β < lam.ord`, `f β n < (κ n).ord`), and its complement is
  open;
- `S.f_mono` (monotonicity modulo finite sets);
- the shape of neighbourhoods in the refined topology. A neighbourhood of `x` contains a set
  `toCube ⁻¹' V ∩ ⋂_{j<q} toCube ⁻¹' B βⱼ kⱼ` with `V` open in the cube, `x ∈` it, and `βⱼ < lam.ord`.
  The topology is `induced ⊓ generateFrom tailSets`, so `nhds_inf`, `nhds_induced` and
  `TopologicalSpace.nhds_generateFrom` give this. The `B` sets are closed under nothing in
  particular, so a basic set is a finite intersection; induct on finsets or use
  `TopologicalSpace.IsTopologicalBasis` of finite intersections;
- `H γ ∩ B β k = ∅` when `γ ≤ β < lam.ord` (prove it here: you own it; parcel B-main proves its
  own copy if it needs one, and the integrator deduplicates).

You own every lemma used only here: the σ-ideal of countably coverable sets, `b(A)`, the tree
`𝒜`, the countability of `T`, the compactness argument. Formulate the σ-ideal concretely:
`A ∈ I ↔ ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ A ⊆ ⋃₀ 𝒱`. Start from Mathlib's definition of `IsLindelof`
(every open cover indexed by a type, or `isLindelof_iff_countable_subcover`), whichever is
easiest.

Hint for "`T` is countable": it suffices that `ρ` belongs to *some* countable set of ordinals
fixed before the `Aᵢ` are chosen. Any countable `T ⊇ {sup E : E ⊆ S nonempty}` works. You may
also replace the argument by any correct one: for example, `sup E` for `E ⊆ S` is determined by
the downward closure of `E` in `S`, and there are countably many downward-closed subsets of a
countable well-order.
