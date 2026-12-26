/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.QSet

/-!
# A `Q`-set from splitting along infinite sets

Let `x` be a sequence of `ω₁` functions whose graphs are almost disjoint. Suppose that for each set
`Y` of indices there are an infinite set `T` of natural numbers and a set `D` such that `D` contains
almost all points of the graph of the function with index `l` over `T` if `l ∈ Y`, and almost none
if `l ∉ Y`. Then the graphs form an uncountable `Q`-set. The set `T` may depend on `Y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel PartitionForcing CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}} {P : ℕ → ℕ}

/-- Over the infinite set `T`, the set `D` contains almost all pairs in the graph of the function
with index `l` if `l ∈ Y`, and almost none if `l ∉ Y`, for each `l ∈ w`. -/
@[expose] def SplitsAlong (T w x D Y : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega T ∧ ∀ l ∈ w, ∀ᶠ j : ℕ in Filter.atTop, zfNat j ∈ T →
    ∀ a, ZFSet.pair l (ZFSet.pair (zfNat j) a) ∈ x → (ZFSet.pair (zfNat j) a ∈ D ↔ l ∈ Y)

/-- **A `Q`-set from splitting along infinite sets.** -/
theorem existsQSetIn_of_splitsAlong (hx : IsFamily V P x)
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ D ∈ V, ∃ T ∈ V, SplitsAlong T (aleph1In V) x D Z) :
    ExistsQSetIn V := by
  refine hx.existsQSetIn_of_codesAlong fun Z hZ hZs ↦ ?_
  obtain ⟨D, hD, T, hT, hTi, h⟩ := hsep Z hZ hZs
  -- We add all pairs over the complement of `T`.
  refine ⟨D ∪ ZFSet.prod (ZFSet.omega \ T) ZFSet.omega,
    union_mem hD (prod_mem (sdiff_mem omega_mem hT) omega_mem), fun l hl ↦ ⟨fun hlZ ↦ ?_,
    fun h' ↦ ?_⟩⟩
  · filter_upwards [h l hl] with j hj _ a ha
    by_cases hjT : zfNat j ∈ T
    · exact ZFSet.mem_union.mpr (.inl ((hj hjT a ha).mpr hlZ))
    · have := (ZFSet.pair_mem_prod.mp (hx.sub ha)).2
      exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sdiff.mpr ⟨zfNat_mem_omega j, hjT⟩, (ZFSet.pair_mem_prod.mp this).2⟩))
  · obtain ⟨n, hn⟩ := Filter.eventually_atTop.mp ((h l hl).and h')
    obtain ⟨j, hjT, hj⟩ := hTi.2 _ (zfNat_mem_omega n)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hTi.1 hjT)
    obtain ⟨h₁, h₂⟩ := hn j (zfNat_mem_iff.mp hj).le
    obtain ⟨a, -, ha⟩ := hx.val l hl j
    have := (ha _).mpr rfl
    refine (h₁ hjT _ this).mp ((ZFSet.mem_union.mp (h₂ (zfNat_mem_omega j) _ this)).resolve_right
      fun h ↦ (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp h).1).2 hjT)

end TopologyByExample.Forcing.CreatureTower
