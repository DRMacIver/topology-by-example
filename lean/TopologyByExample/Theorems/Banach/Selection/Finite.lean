/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Support
public import TopologyByExample.Theorems.Banach.Selection.Hits
public import TopologyByExample.Theorems.Banach.Selection.PointFinite
public import TopologyByExample.Theorems.Banach.Selection.Glue

/-!
# Continuous approximate selections in reflexive spaces

With a fixed norm bound for the approximants, the smallest viable
supports at each point form a finite family. This follows by applying
weak compactness to a closed ball intersected with the closed convex
hull of the admissible approximants. The fibres themselves may be
unbounded. Collectionwise normality deals with each level on the
closed sets left after removing open covers at other levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach.SelectionApproximation

variable {X E ι : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : X → Set E} {v : ι → E} {f : ι → E →L[ℝ] ℝ}
  {ε R : ℝ} {n : ℕ} {s : Set X}

omit [TopologicalSpace X] in
/-- Only finitely many minimal supports can work with a fixed norm bound. -/
theorem finite_minimal_hits (hE : IsReflexive E) (h : TotalBiorthogonal v f)
    {x : X} (hcv : Convex ℝ (F x)) (hε : 0 < ε)
    (hmiss : ∀ t : Finset ι, t.card < n → x ∉ hit F v ε R t) :
    {t : {t : Finset ι // t.card = n} | x ∈ hit F v ε R t.val}.Finite := by
  let K := closure (thickening (tolerance ε n) (F x)) ∩ closedBall (0 : E) R
  have hK : IsCompact (toWeakSpace ℝ E '' K) :=
    hE.isCompact_weak_image (isClosed_closure.inter isClosed_closedBall)
      ((hcv.thickening _).closure.inter (convex_closedBall _ _))
      (isBounded_closedBall.subset inter_subset_right)
  have hsmall (w : E) (hw : w ∈ K) (t : Finset ι) (ht : t.card < n)
      (hwt : w ∈ Submodule.span ℝ (v '' (t : Set ι))) : False := by
    refine hmiss t ht ⟨w, hwt, mem_closedBall_zero_iff.mp hw.2, ?_⟩
    exact cthickening_subset_thickening'
      ((half_pos hε).trans (half_lt_tolerance hε _)) (tolerance_strictAnti hε ht) _
      (closure_thickening_subset_cthickening _ _ hw.1)
  refine (h.finite_supports_of_isCompact hK hsmall).subset ?_
  rintro t ⟨w, hw, hR, hx⟩
  refine ⟨w, ⟨subset_closure ?_, mem_closedBall_zero_iff.mpr hR⟩, hw⟩
  rwa [t.property] at hx

variable [CollectionwiseNormalSpace X]

/-- On closed sets where the minimal support size is constant, the
point-finite cover by successful supports suffices. -/
theorem hasSelectionCover_minimal (hE : IsReflexive E) (h : TotalBiorthogonal v f)
    (hF : LowerHemicontinuous F) (hcv : ∀ x, Convex ℝ (F x)) (hε : 0 < ε)
    (hs : IsClosed s) (hsub : s ⊆ level F v ε R n)
    (hmiss : ∀ x ∈ s, ∀ t : Finset ι, t.card < n → x ∉ hit F v ε R t) :
    HasSelectionCover (fun x ↦ thickening ε (F x)) s := by
  refine HasSelectionCover.of_pointFinite
    (U := fun t : {t : Finset ι // t.card = n} ↦ hit F v ε R t.val)
    hs (fun _ ↦ isOpen_hit hF _ _ _ _) (fun _ ↦ hasSelectionCover_hit hF _ hε _ _)
    ?_ (fun x hx ↦ finite_minimal_hits hE h (hcv x) hε (hmiss x hx))
  intro x hx
  obtain ⟨t, ht⟩ := mem_iUnion.mp (hsub hx)
  have he := t.property.eq_of_not_lt fun hlt ↦ hmiss x hx _ hlt ht
  exact mem_iUnion.mpr ⟨⟨t.val, he⟩, ht⟩

/-- Each closed subset of a fixed level admits a selection cover.
First cover the closed part outside the preceding level. Removing
an open cover of that part leaves a closed subset of the preceding level. -/
theorem hasSelectionCover_level (hE : IsReflexive E) (h : TotalBiorthogonal v f)
    (hF : LowerHemicontinuous F) (hcv : ∀ x, Convex ℝ (F x)) (hε : 0 < ε)
    (hs : IsClosed s) (hsub : s ⊆ level F v ε R n) :
    HasSelectionCover (fun x ↦ thickening ε (F x)) s := by
  induction n generalizing s with
  | zero =>
    exact hasSelectionCover_minimal hE h hF hcv hε hs hsub
      (fun _ _ _ hlt ↦ (Nat.not_lt_zero _ hlt).elim)
  | succ n ih =>
    have htop : HasSelectionCover (fun x ↦ thickening ε (F x))
        (s \ level F v ε R n) := by
      refine hasSelectionCover_minimal hE h hF hcv hε (hs.sdiff (isOpen_level hF _ _ _ _))
        (sdiff_subset.trans hsub) ?_
      intro x hx t ht hxt
      exact hx.2 (mem_iUnion.mpr ⟨⟨t, Nat.le_of_lt_succ ht⟩, hxt⟩)
    obtain ⟨V, ho, hc, hV⟩ := htop.exists_open
    have hrest : s \ V ⊆ level F v ε R n := by
      intro x hx
      by_contra hm
      exact hx.2 (hc ⟨hx.1, hm⟩)
    refine (hV.union (ih (hs.sdiff ho) hrest)).mono ?_
    intro x hx
    by_cases h : x ∈ V
    · exact Or.inl h
    · exact Or.inr ⟨hx, h⟩

variable [CountablyParacompactSpace X]

/-- A continuous selection up to any prescribed positive uniform error.
Neither closedness nor boundedness is required of the convex fibres. -/
theorem exists_approximate_selection (hE : IsReflexive E) (h : TotalBiorthogonal v f)
    (hd : Dense (Submodule.span ℝ (range v) : Set E)) (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty) (hε : 0 < ε) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ thickening ε (F x) := by
  have hc : HasSelectionCover (fun x ↦ thickening ε (F x)) univ := by
    refine HasSelectionCover.of_countable_open_cover
      (U := fun p : ℕ × ℕ ↦ level F v ε p.1 p.2) (fun _ ↦ isOpen_level hF _ _ _ _)
      (fun x _ ↦ mem_iUnion.mpr (exists_level hd hε (hne x))) ?_
    exact fun _ _ hs hsub ↦ hasSelectionCover_level hE h hF hcv hε hs hsub
  exact hc.exists_continuous_selection fun x ↦ (hcv x).thickening _

end TopologyByExample.Banach.SelectionApproximation
