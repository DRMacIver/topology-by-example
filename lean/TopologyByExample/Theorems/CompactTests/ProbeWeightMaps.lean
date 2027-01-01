/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeight

/-!
# Probe weights under continuous maps

A map with finite fibres on compact subsets preserves every witnessed bound.
In particular, passing to a larger space can only decrease the minimum.
A binary product of nonempty spaces admits a probe exactly when one factor does,
at the same bound on the weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.CondensedTopology.Weight

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- A continuous map whose fibres meet compact sets in finite sets carries
infinite probe images to infinite probe images. -/
theorem HasProbeAtMost.map (h : HasProbeAtMost X κ) {f : X → Y} (hf : Continuous f)
    (hfin : ∀ A : Set X, IsCompact A → ∀ y : Y, (A ∩ f ⁻¹' {y}).Finite) :
    HasProbeAtMost Y κ := by
  obtain ⟨K, t, hc, ht, hw, g, hi⟩ := h
  refine ⟨K, t, hc, ht, hw, ⟨f ∘ g, hf.comp g.continuous⟩, fun hn ↦ hi ?_⟩
  refine (hn.biUnion (fun y _ ↦ hfin _ (isCompact_range g.continuous) y)).subset ?_
  rintro x ⟨k, rfl⟩
  exact mem_biUnion ⟨k, rfl⟩ ⟨mem_range_self k, rfl⟩

/-- Every probe bound passes along a continuous finite-to-one map. -/
theorem HasProbeAtMost.map_of_finite_fibres (h : HasProbeAtMost X κ) {f : X → Y}
    (hf : Continuous f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) : HasProbeAtMost Y κ :=
  h.map hf fun _ _ y ↦ (hfin y).subset inter_subset_right

/-- Every probe bound passes along a continuous injection. -/
theorem HasProbeAtMost.map_of_injective (h : HasProbeAtMost X κ) {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : HasProbeAtMost Y κ :=
  h.map_of_finite_fibres hf fun y ↦ (finite_singleton y).preimage hi.injOn

/-- Existence of a probe passes along a continuous injection. -/
theorem HasProbe.map_of_injective (h : HasProbe X) {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : HasProbe Y := by
  obtain ⟨κ, hκ⟩ := h
  exact ⟨κ, hκ.map_of_injective hf hi⟩

/-- The minimum cannot increase under continuous finite-to-one maps. -/
theorem leastWeight_le_of_finite_fibres (hx : HasProbe X) (hy : HasProbe Y) {f : X → Y}
    (hf : Continuous f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) :
    leastWeight hy ≤ leastWeight hx :=
  (hasProbeAtMost_iff hy).mp (HasProbeAtMost.map_of_finite_fibres
    (isLeast_leastWeight hx).1 hf hfin)

/-- In particular passing from a subspace to its ambient space cannot increase
the minimum. This applies to any compactification. -/
theorem leastWeight_le_of_injective (hx : HasProbe X) (hy : HasProbe Y) {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : leastWeight hy ≤ leastWeight hx :=
  (hasProbeAtMost_iff hy).mp (HasProbeAtMost.map_of_injective
    (isLeast_leastWeight hx).1 hf hi)

/-- A probe with infinite image in a binary product must have infinite image
in one factor. For nonempty spaces the converse uses a constant second coordinate. -/
theorem hasProbeAtMost_prod_iff [Nonempty X] [Nonempty Y] :
    HasProbeAtMost (X × Y) κ ↔ HasProbeAtMost X κ ∨ HasProbeAtMost Y κ := by
  constructor
  · rintro ⟨K, t, hc, ht, hw, f, hi⟩
    let g : C(K, X) := ⟨Prod.fst ∘ f, continuous_fst.comp f.continuous⟩
    let j : C(K, Y) := ⟨Prod.snd ∘ f, continuous_snd.comp f.continuous⟩
    by_cases hg : (range g).Finite
    · right
      refine ⟨K, t, hc, ht, hw, j, fun hj ↦ hi ((hg.prod hj).subset ?_)⟩
      rintro _ ⟨k, rfl⟩
      exact ⟨⟨k, rfl⟩, ⟨k, rfl⟩⟩
    · exact .inl ⟨K, t, hc, ht, hw, g, hg⟩
  · obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨y⟩ := ‹Nonempty Y›
    rintro (hx | hy)
    · exact hx.map_of_injective (f := fun x ↦ (x, y))
        (continuous_id.prodMk continuous_const) fun _ _ h ↦ congrArg Prod.fst h
    · exact hy.map_of_injective (f := fun y ↦ (x, y))
        (continuous_const.prodMk continuous_id) fun _ _ h ↦ congrArg Prod.snd h

/-- If both factors admit probes the product takes the smaller minimum. -/
theorem leastWeight_prod [Nonempty X] [Nonempty Y]
    (h : HasProbe (X × Y)) (hx : HasProbe X) (hy : HasProbe Y) :
    leastWeight h = min (leastWeight hx) (leastWeight hy) := by
  apply le_antisymm
  · rw [le_min_iff, ← hasProbeAtMost_iff h, ← hasProbeAtMost_iff h,
      hasProbeAtMost_prod_iff, hasProbeAtMost_prod_iff]
    exact ⟨.inl (isLeast_leastWeight hx).1, .inr (isLeast_leastWeight hy).1⟩
  · rw [min_le_iff, ← hasProbeAtMost_iff hx, ← hasProbeAtMost_iff hy,
      ← hasProbeAtMost_prod_iff]
    exact (isLeast_leastWeight h).1

end TopologyByExample.CondensedTopology.Weight
