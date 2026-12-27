/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleFamilies

/-!
# Uniform rectangles about the finite supports of bounded size

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open ScaleSets MichaelModification

namespace Family

variable {A : Family} {Y ι : Type*} [TopologicalSpace Y]

/-- To cover a finite-support slice, an ordinary rectangle suffices near each
point. The first factors are ordinary opens in Cantor space. -/
theorem rectangle {U : ι → Set (A.space × Y)} (ho : ∀ i, IsOpen (U i))
    (hc : ∀ p : A.space, out p ∈ finiteSupport → ∀ y, ∃ i, (p, y) ∈ U i)
    (x : ℕ → Bool) (hx : x ∈ finiteSupport) (y : Y) :
    ∃ (i : ι) (V : Set (ℕ → Bool)) (W : Set Y), IsOpen V ∧ IsOpen W ∧
      x ∈ V ∧ y ∈ W ∧ (out ⁻¹' V) ×ˢ W ⊆ U i := by
  obtain ⟨i, hi⟩ := hc (point x (.inl hx)) hx y
  obtain ⟨B, W, hb, hw, hxb, hyw, hs⟩ := isOpen_prod_iff.mp (ho i) _ _ hi
  obtain ⟨V, hv, hxv, hh⟩ := isOpen_iff.mp hb _ hxb hx
  exact ⟨i, V, W, hv, hw, hxv, hyw, (prod_mono hh Subset.rfl).trans hs⟩

/-- If the first projection has at most j hits before a sufficiently long cutoff,
one finite choice works throughout an open neighbourhood of y. -/
theorem patch {U : ι → Set (A.space × Y)} (ho : ∀ i, IsOpen (U i))
    (hc : ∀ p : A.space, out p ∈ finiteSupport → ∀ y, ∃ i, (p, y) ∈ U i)
    (j : ℕ) (y : Y) :
    ∃ (F : Finset ι) (k : ℕ) (W : Set Y), IsOpen W ∧ y ∈ W ∧
      ∀ z ∈ W, ∀ p : A.space, truncate (out p) k ∈ supportBound j →
        ∃ i ∈ F, (p, z) ∈ U i := by
  classical
  choose i V W hv hw hx hy hs using fun x : supportBound j ↦
    rectangle ho hc x (supportBound_subset_finiteSupport j x.property) y
  obtain ⟨T, ht⟩ := (isCompact_supportBound j).elim_finite_subcover V hv
    (fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩)
  obtain ⟨k, hk⟩ := exists_uniform_cylinder (isCompact_supportBound j)
    (isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ hv a) ht
  refine ⟨T.image i, k, ⋂ a ∈ T, W a, isOpen_biInter_finset (fun a _ ↦ hw a),
    mem_iInter₂.mpr (fun a _ ↦ hy a), fun z hz p hp ↦ ?_⟩
  have hu := hk _ hp (show out p ∈ PiNat.cylinder (truncate (out p) k) k from
    fun m hm ↦ (truncate_apply_of_lt _ hm).symm)
  obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.mp hu
  exact ⟨_, Finset.mem_image_of_mem _ ha, hs a ⟨hpa, mem_iInter₂.mp hz a ha⟩⟩

end Family

end TopologyByExample.MichaelScale
