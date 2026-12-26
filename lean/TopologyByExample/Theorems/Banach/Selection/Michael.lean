/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Semicontinuity.Michael
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Controlled selections and extension of partial selections

Michael's theorem permits extra local restrictions. Intersect the
field with a convex open graph and close each fiber to keep the
selection inside the prescribed closed neighborhoods. A selection
already given on a closed subspace can be retained throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X]

section

variable [TopologicalSpace E] {φ : X → Set E} {s : Set X}

/-- Fiberwise closure preserves lower hemicontinuity. -/
theorem lowerHemicontinuous_closure (hφ : LowerHemicontinuous φ) :
    LowerHemicontinuous (fun x ↦ closure (φ x)) := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty] at hφ ⊢
  intro U hU
  suffices {x | (closure (φ x) ∩ U).Nonempty} = {x | (φ x ∩ U).Nonempty} by
    rw [this]
    exact hφ U hU
  ext x
  constructor
  · rintro ⟨y, hy, hyU⟩
    obtain ⟨z, hzU, hz⟩ := mem_closure_iff.mp hy U hU hyU
    exact ⟨z, hz, hzU⟩
  · exact fun h ↦ h.mono (Set.inter_subset_inter_left _ subset_closure)

/-- Prescribing an existing partial selection on a closed set preserves
lower hemicontinuity. -/
theorem lowerHemicontinuous_prescribe [DecidablePred (· ∈ s)]
    (hφ : LowerHemicontinuous φ) (hs : IsClosed s)
    {f : s → E} (hf : Continuous f) (hmem : ∀ x, f x ∈ φ x.val) :
    LowerHemicontinuous (fun x ↦ if h : x ∈ s then {f ⟨x, h⟩} else φ x) := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty] at hφ ⊢
  intro U hU
  have hclosed : IsClosed (Subtype.val '' (f ⁻¹' Uᶜ)) :=
    hs.isClosedEmbedding_subtypeVal.isClosedMap _ (hU.isClosed_compl.preimage hf)
  convert (hφ U hU).sdiff hclosed using 1
  ext x
  by_cases hx : x ∈ s
  · have hiff : x ∈ Subtype.val '' (f ⁻¹' Uᶜ) ↔ f ⟨x, hx⟩ ∉ U :=
      ⟨by rintro ⟨y, hy, rfl⟩; exact hy, fun hy ↦ ⟨⟨x, hx⟩, hy, rfl⟩⟩
    simp only [mem_ofPred_eq, dite_eq_left hx, singleton_inter_nonempty, mem_sdiff, hiff, not_not]
    exact ⟨fun h ↦ ⟨⟨_, hmem ⟨x, hx⟩, h⟩, h⟩, And.right⟩
  · have hnot : x ∉ Subtype.val '' (f ⁻¹' Uᶜ) := by
      rintro ⟨y, _, rfl⟩
      exact hx y.property
    simp only [mem_ofPred_eq, dite_eq_right hx, mem_sdiff, hnot, not_false_eq_true, and_true]

end

variable [ParacompactSpace X] [T2Space X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [CompleteSpace E] {φ : X → Set E} {s : Set X}

/-- Extend a continuous partial selection of a nonempty closed convex
field from a closed subset to the whole domain. -/
theorem exists_selection_extension (hφ : LowerHemicontinuous φ)
    (hne : ∀ x, (φ x).Nonempty) (hcv : ∀ x, Convex ℝ (φ x))
    (hcl : ∀ x, IsClosed (φ x)) (hs : IsClosed s)
    {f : s → E} (hf : Continuous f) (hmem : ∀ x, f x ∈ φ x.val) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ φ x) ∧ ∀ x : s, g x.val = f x := by
  classical
  have h := lowerHemicontinuous_prescribe hφ hs hf hmem
  obtain ⟨g, hg, hgφ⟩ := h.exists_continuous_selection
    (fun x ↦ by split <;> [exact singleton_nonempty _; exact hne x])
    (fun x ↦ by split <;> [exact convex_singleton _; exact hcv x])
    (fun x ↦ by split <;> [exact isClosed_singleton; exact hcl x])
  refine ⟨g, hg, fun x ↦ ?_, fun x ↦ ?_⟩
  · specialize hgφ x
    split at hgφ
    · rename_i hx
      rw [mem_singleton_iff.mp hgφ]
      exact hmem ⟨x, hx⟩
    · exact hgφ
  · specialize hgφ x.val
    rw [dite_eq_left x.property] at hgφ
    exact hgφ

/-- A convex open graph constraint may be imposed on the selection up
to fiberwise closure while retaining the original closed field. -/
theorem exists_selection_in_closure (hφ : LowerHemicontinuous φ)
    (hcv : ∀ x, Convex ℝ (φ x)) (hcl : ∀ x, IsClosed (φ x))
    {U : X → Set E} (hu : HasOpenCGraph U) (hucv : ∀ x, Convex ℝ (U x))
    (hne : ∀ x, (φ x ∩ U x).Nonempty) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ φ x ∧ g x ∈ closure (U x) := by
  have h := lowerHemicontinuous_closure (hφ.inter_hasOpenCGraph hu)
  obtain ⟨g, hg, hmem⟩ := h.exists_continuous_selection
    (fun x ↦ (hne x).mono subset_closure)
    (fun x ↦ ((hcv x).inter (hucv x)).closure) (fun _ ↦ isClosed_closure)
  exact ⟨g, hg, fun x ↦ ⟨closure_minimal inter_subset_left (hcl x) (hmem x),
    closure_mono inter_subset_right (hmem x)⟩⟩

/-- Refine an approximate continuous selection with a continuous
pointwise error tolerance. -/
theorem exists_selection_near (hφ : LowerHemicontinuous φ)
    (hcv : ∀ x, Convex ℝ (φ x)) (hcl : ∀ x, IsClosed (φ x))
    {f : X → E} {r : X → ℝ} (hf : Continuous f) (hr : Continuous r)
    (hnear : ∀ x, ∃ y ∈ φ x, dist y (f x) < r x) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ φ x ∧ dist (g x) (f x) ≤ r x := by
  have hu : HasOpenCGraph (fun x ↦ ball (f x) (r x)) :=
    isOpen_lt (continuous_snd.dist (hf.comp continuous_fst)) (hr.comp continuous_fst)
  obtain ⟨g, hg, hmem⟩ := exists_selection_in_closure hφ hcv hcl hu
    (fun _ ↦ convex_ball _ _) hnear
  exact ⟨g, hg, fun x ↦ ⟨(hmem x).1, closure_ball_subset_closedBall (hmem x).2⟩⟩

/-- A strict relative-error estimate suffices for a selection avoiding zero. -/
theorem exists_nonzero_selection_of_near (hφ : LowerHemicontinuous φ)
    (hcv : ∀ x, Convex ℝ (φ x)) (hcl : ∀ x, IsClosed (φ x))
    {f : X → E} {r : X → ℝ} (hf : Continuous f) (hr : Continuous r)
    (hlt : ∀ x, r x < ‖f x‖) (hnear : ∀ x, ∃ y ∈ φ x, dist y (f x) < r x) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ φ x ∧ g x ≠ 0 := by
  obtain ⟨g, hg, hmem⟩ := exists_selection_near hφ hcv hcl hf hr hnear
  refine ⟨g, hg, fun x ↦ ⟨(hmem x).1, fun he ↦ ?_⟩⟩
  have h := (hmem x).2.trans_lt (hlt x)
  rw [he, dist_zero_left] at h
  exact h.false

/-- Extend a small section of a closed convex field containing zero
with a prescribed uniform bound on the extension. -/
theorem exists_bounded_selection_extension (hφ : LowerHemicontinuous φ)
    (hcv : ∀ x, Convex ℝ (φ x)) (hcl : ∀ x, IsClosed (φ x)) (hzero : ∀ x, 0 ∈ φ x)
    (hs : IsClosed s) {f : s → E} (hf : Continuous f) (hmem : ∀ x, f x ∈ φ x.val)
    {r : ℝ} (hr : 0 < r) (hlt : ∀ x, ‖f x‖ < r) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ φ x) ∧ (∀ x, ‖g x‖ ≤ r) ∧
      ∀ x : s, g x.val = f x := by
  classical
  have h := lowerHemicontinuous_prescribe hφ hs hf hmem
  obtain ⟨g, hg, hgφ⟩ := exists_selection_near h
    (fun x ↦ by split <;> [exact convex_singleton _; exact hcv x])
    (fun x ↦ by split <;> [exact isClosed_singleton; exact hcl x])
    (continuous_const (y := 0)) (continuous_const (y := r)) (fun x ↦ by
      split
      · exact ⟨_, mem_singleton _, by rw [dist_zero_right]; exact hlt _⟩
      · exact ⟨_, hzero x, by rwa [dist_self]⟩)
  refine ⟨g, hg, fun x ↦ ?_, fun x ↦ by simpa only [dist_zero_right] using (hgφ x).2,
    fun x ↦ ?_⟩
  · have hmem' := (hgφ x).1
    split at hmem'
    · rename_i hx
      rw [mem_singleton_iff.mp hmem']
      exact hmem ⟨x, hx⟩
    · exact hmem'
  · have hmem' := (hgφ x.val).1
    rw [dite_eq_left x.property] at hmem'
    exact hmem'

end TopologyByExample.Banach
