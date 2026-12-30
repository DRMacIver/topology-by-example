/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import Mathlib.Topology.Order.Compact

/-!
# Images of cozero sets and cozero complementation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Function

variable {X Y K : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace K]

/-- A continuous surjection taking cozero sets to cozero sets
also preserves cozero complementation. -/
theorem complemented_image [CozeroComplementedSpace X] {f : X → Y}
    (hc : Continuous f) (hs : Surjective f) (him : ∀ U, IsCozero U → IsCozero (f '' U)) :
    CozeroComplementedSpace Y := by
  constructor
  intro U hu
  obtain ⟨V, hv, hd, h⟩ := CozeroComplementedSpace.out _ (hu.preimage hc)
  refine ⟨f '' V, him V hv, disjoint_left.mpr ?_, (hs.denseRange.dense_image hc h).mono ?_⟩
  · rintro _ hy ⟨x, hx, rfl⟩
    exact disjoint_left.mp hd (show x ∈ f ⁻¹' U from hy) hx
  rintro _ ⟨x, hx | hx, rfl⟩
  · exact Or.inl hx
  exact Or.inr (mem_image_of_mem _ hx)

/-- The supremum along a compact factor is a continuous witness for
the projection of a cozero set. -/
theorem project_cozero [CompactSpace Y] [Nonempty Y] {U : Set (K × Y)} (hu : IsCozero U) :
    IsCozero (Prod.fst '' U) := by
  obtain ⟨g, hg, he⟩ := hu
  let b (k : K) (y : Y) := |g (k, y)|
  have hb (k : K) : Continuous (b k) := (hg.comp (continuous_const.prodMk continuous_id)).abs
  refine ⟨fun k ↦ sSup (b k '' univ), isCompact_univ.continuous_sSup (f := b) hg.abs, ?_⟩
  ext k
  change sSup (b k '' univ) = 0 ↔ k ∉ Prod.fst '' U
  constructor
  · rintro hz ⟨⟨l, y⟩, hy, rfl⟩
    have ht : b l y ≤ 0 := hz ▸ le_csSup (isCompact_univ.image (hb l)).bddAbove
      (mem_image_of_mem _ (mem_univ y))
    exact (show (l, y) ∈ Uᶜ by rw [← he]; exact abs_nonpos_iff.mp ht) hy
  intro hn
  have heq : b k = fun _ ↦ 0 := by
    ext y
    have hy : (k, y) ∈ Uᶜ := fun hy ↦ hn ⟨_, hy, rfl⟩
    rw [← he] at hy
    exact abs_eq_zero.mpr hy
  rw [heq, univ_nonempty.image_const, csSup_singleton]

end

end TopologyByExample.StarUltrafilters
