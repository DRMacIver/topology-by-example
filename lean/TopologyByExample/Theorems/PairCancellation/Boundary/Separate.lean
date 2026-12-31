/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
import TopologyByExample.Theorems.FixedPointAvoidance

/-!
# A relative separation preserving the fixed points

When disjoining the image of one compact set from another,
the existing values on a protected compactum impose just a
necessary compatibility condition at the original contacts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Boundary

open Crossing ArcAvoidance

variable {X : Type} [MetricSpace X] [LocallyCompactSpace X] {f : X ≃ₜ X}
  {A B C O : Set X}

/-- Relative separation by postcomposition in a fixed-point-free patch. -/
theorem separate (ho : IsOpen O) (hf : ∀ x ∈ O, f x ≠ x)
    (hc : IsCompact C) (ha : IsCompact A) (hb : IsCompact B)
    (hs : B ⊆ O) (hp : SeparablePair A B) (hn : ∀ x ∈ C ∩ A, f x ∉ B) :
    ∃ J : Isotopy X, Supported J O ∧ (∀ x ∈ C, J.map 1 (f x) = f x) ∧
      (∀ x, J.map 1 (f x) = x ↔ f x = x) ∧ Disjoint ((f.trans (J.map 1)) '' A) B := by
  have hsub : f '' A ∩ B ⊆ O \ (f '' C) := by
    rintro _ ⟨⟨x, hx, rfl⟩, hy⟩
    exact ⟨hs hy, fun ⟨_, hz, he⟩ ↦ hn _ ⟨f.injective he ▸ hz, hx⟩ hy⟩
  obtain ⟨V, hv, hV, hcl, hk⟩ := exists_open_between_and_isCompact_closure
    ((ha.image f.continuous).inter hb)
    (ho.sdiff (hc.image f.continuous).isClosed) hsub
  obtain ⟨δ, hδ, hgap⟩ := displacement_gap hk f.symm.continuous
    (fun x hx he ↦ hf x (hcl hx).1 (f.symm_apply_eq.mp he).symm)
  obtain ⟨J, hJ, hsmall, hdis⟩ := hp f (.refl X) hv (by simpa using hV) hδ
  have hsup : Supported J (O \ f '' C) :=
    ⟨closure V, hk, hcl, fun t x hx ↦ hJ t x fun h ↦ hx (subset_closure h)⟩
  refine ⟨J, hsup.mono sdiff_subset,
    fun x hx ↦ hsup.fixed fun h ↦ h.2 (mem_image_of_mem _ hx), fun x ↦ ?_, ?_⟩
  · by_cases hx : f x ∈ V
    · have hn : J.map 1 (f x) ≠ x := by
        intro he
        have ht := hsmall 1 (f x)
        rw [he] at ht
        exact ht.not_ge (by simpa using hgap _ (subset_closure hx))
      exact iff_of_false hn fun he ↦ hf _ (hcl (subset_closure hx)).1 (congrArg f he)
    rw [hJ 1 _ hx]
  change Disjoint ((J.map 1 ∘ f) '' A) B
  rw [Set.image_comp]
  simpa using hdis

end Boundary

end TopologyByExample.FixedPointIndex.Cancellation.Three
