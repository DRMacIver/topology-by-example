/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Bases

/-!
# Open projections of closed sets in normal products

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Set TopologicalSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A closed set in a normal product with a separable first factor has
Fσ projection on the second factor whenever this projection is open. -/
theorem projection [Nonempty Y] [SeparableSpace Y] [NormalSpace (Y × X)]
    {C : Set (Y × X)} (hc : IsClosed C) (ho : IsOpen (Prod.snd '' C)) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ Prod.snd '' C = ⋃ n, F n := by
  obtain ⟨U, hu, hcU, hcl⟩ := normal_exists_closure_subset hc (ho.preimage continuous_snd)
    (subset_preimage_image _ _)
  obtain ⟨d, hd⟩ := exists_dense_seq Y
  refine ⟨fun n ↦ (Prod.mk (d n)) ⁻¹' closure U,
    fun n ↦ isClosed_closure.preimage (continuous_const.prodMk continuous_id), ?_⟩
  ext x
  simp only [mem_iUnion, mem_preimage]
  constructor
  · rintro ⟨⟨y, x⟩, hy, rfl⟩
    obtain ⟨n, hn⟩ := hd.exists_mem_open (hu.preimage
      (show Continuous (fun z : Y ↦ (z, x)) from continuous_id.prodMk continuous_const))
      ⟨y, hcU hy⟩
    exact ⟨n, subset_closure hn⟩
  · rintro ⟨n, hn⟩
    exact hcl hn

/-- Pulling the range of a separable space back along a continuous map
gives an obstruction to normality of a product. -/
theorem range_test [Nonempty Y] [SeparableSpace Y] [T2Space Z]
    {f : Y → Z} {g : X → Z} (hf : Continuous f) (hg : Continuous g)
    (ho : IsOpen (g ⁻¹' range f))
    (h : ¬∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ g ⁻¹' range f = ⋃ n, F n) :
    ¬ NormalSpace (Y × X) := by
  intro hn
  let C := {p : Y × X | f p.1 = g p.2}
  have hc : IsClosed C := isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd)
  have he : Prod.snd '' C = g ⁻¹' range f := by
    ext x
    constructor
    · rintro ⟨⟨y, x⟩, hy, rfl⟩
      exact ⟨y, hy⟩
    · rintro ⟨y, hy⟩
      exact ⟨(y, x), hy, rfl⟩
  rw [← he] at ho h
  exact h (projection hc ho)

end TopologyByExample.BoxNormality
