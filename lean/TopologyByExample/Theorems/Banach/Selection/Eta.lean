/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Radius
public import Mathlib.Topology.Semicontinuity.Basic

/-!
# Selection with lower semicontinuous error bounds

Translate the approximate selection to zero and intersect with the
open ball of prescribed radius. This preserves lower hemicontinuity.
When the original values are compact or the whole space, the restricted
values have compact closure or fill the whole ball. Refinements can
then stay inside the open balls at every step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]
  {F : X → Set E} {η : X → ℝ} {g : X → E}

/-- An open ball of lower semicontinuous radius has open graph. -/
theorem hasOpenCGraph_ball_of_lowerSemicontinuous (hη : LowerSemicontinuous η) (a : E) :
    HasOpenCGraph (fun x ↦ ball a (η x)) := by
  rw [HasOpenCGraph, isOpen_iff_forall_mem_open]
  rintro ⟨x, y⟩ hy
  obtain ⟨r, h₁, h₂⟩ := exists_between (mem_ball.mp hy)
  exact ⟨(η ⁻¹' Ioi r) ×ˢ ball a r, fun z hz ↦
    mem_ball.mpr ((mem_ball.mp hz.2).trans hz.1), (hη.isOpen_preimage r).prod isOpen_ball,
    h₂, h₁⟩

/-- Translation by a continuous map preserves lower hemicontinuity. -/
theorem lowerHemicontinuous_translate (hF : LowerHemicontinuous F) (hg : Continuous g) :
    LowerHemicontinuous (fun x ↦ (fun y ↦ g x + y) '' F x) := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro U hU
  have ho : HasOpenCGraph (fun x ↦ (fun y ↦ g x + y) ⁻¹' U) :=
    hU.preimage ((hg.comp continuous_fst).add continuous_snd)
  convert isOpen_hit_graph hF ho using 1
  ext x
  constructor
  · rintro ⟨_, ⟨y, hy, rfl⟩, hu⟩
    exact ⟨y, hy, hu⟩
  · rintro ⟨y, hy, hu⟩
    exact ⟨_, mem_image_of_mem _ hy, hu⟩

variable [CollectionwiseNormalSpace X] [NormedSpace ℝ E] [CompleteSpace E]

/-- Compact or full closed convex fields on collectionwise normal
spaces have selections respecting a lower semicontinuous radius about
a continuous approximate selection. -/
theorem exists_selection_lsc_radius (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hk : ∀ x, IsCompact (F x) ∨ F x = univ)
    (hη : LowerSemicontinuous η) (hg : Continuous g)
    (hnear : ∀ x, ∃ y ∈ F x, dist (g x) y < η x) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ F x ∧ dist (f x) (g x) ≤ η x := by
  let G (x : X) := (fun y ↦ -g x + y) '' F x ∩ ball (0 : E) (η x)
  have hl : LowerHemicontinuous G :=
    (lowerHemicontinuous_translate hF hg.neg).inter_hasOpenCGraph
      (hasOpenCGraph_ball_of_lowerSemicontinuous hη 0)
  have hc (x : X) : Convex ℝ (G x) :=
    ((hcv x).translate _).inter (convex_ball _ _)
  have hne (x : X) : (G x).Nonempty := by
    obtain ⟨y, hy, hd⟩ := hnear x
    refine ⟨_, mem_image_of_mem _ hy, mem_ball_zero_iff.mpr ?_⟩
    rwa [dist_comm, dist_eq_norm, sub_eq_neg_add] at hd
  have hk' (x : X) : IsCompact (closure (G x)) ∨ G x = ball 0 (η x) := by
    rcases hk x with h | h
    · have h' := h.image (continuous_const.add continuous_id : Continuous fun y ↦ -g x + y)
      exact Or.inl (h'.of_isClosed_subset isClosed_closure
        (closure_minimal inter_subset_left h'.isClosed))
    · refine Or.inr (inter_eq_right.mpr ?_)
      intro y _
      exact ⟨g x + y, h.symm ▸ mem_univ _, neg_add_cancel_left _ _⟩
  obtain ⟨f, hf, hm⟩ := (hasSelectionRefinement_in_ball hl hc hne
    (η := η) (fun _ ↦ inter_subset_right) hk').exists_selection_closure
  refine ⟨fun x ↦ g x + f x, hg.add hf, fun x ↦ ⟨?_, ?_⟩⟩
  · have hclosed : IsClosed (F x) := (hk x).elim IsCompact.isClosed
      (fun h ↦ h.symm ▸ isClosed_univ)
    have hsub : G x ⊆ (fun y ↦ g x + y) ⁻¹' F x := by
      rintro _ ⟨⟨y, hy, rfl⟩, _⟩
      simpa only [mem_preimage, add_neg_cancel_left] using hy
    exact closure_minimal hsub (hclosed.preimage (continuous_const.add continuous_id)) (hm x)
  · have hsub : G x ⊆ ball 0 (η x) := inter_subset_right
    rw [dist_eq_norm, add_sub_cancel_left]
    exact mem_closedBall_zero_iff.mp (closure_ball_subset_closedBall (closure_mono hsub (hm x)))

end TopologyByExample.Banach
