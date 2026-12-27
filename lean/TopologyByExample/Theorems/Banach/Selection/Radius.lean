/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.CompactApprox
public import TopologyByExample.Theorems.Banach.Selection.Limit

/-!
# Approximation within pointwise open balls

Suppose a field stays in open balls of arbitrary radii. An approximate
selection can be kept in those same balls if a continuous candidate
works at every fibre with noncompact closure. For fields with relatively
compact values or full balls, take zero initially and the preceding
approximation at each refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : X → Set E} {η : X → ℝ}

omit [NormedSpace ℝ E] in
/-- Points where a lower hemicontinuous field meets an open graph form
an open set. -/
theorem isOpen_hit_graph (hF : LowerHemicontinuous F) {G : X → Set E} (hG : HasOpenCGraph G) :
    IsOpen {x | (F x ∩ G x).Nonempty} := by
  simpa only [inter_univ] using lowerHemicontinuous_iff_isOpen_inter_nonempty.mp
    (hF.inter_hasOpenCGraph hG) univ isOpen_univ

omit [NormedSpace ℝ E] in
/-- The field is nonempty inside every prescribed error ball about
an approximate selection. -/
theorem nonempty_inter_ball_of_mem_thickening {A : Set E} {u : E} {r : ℝ}
    (h : u ∈ thickening r A) : (A ∩ ball u r).Nonempty := by
  obtain ⟨y, hy, hd⟩ := mem_thickening_iff.mp h
  exact ⟨y, hy, (dist_comm _ _).trans_lt hd⟩

variable [CollectionwiseNormalSpace X]

/-- Approximate a field by a map satisfying the same open norm
constraints. The given candidate need only select at the fibres
with noncompact closure. -/
theorem exists_approximate_selection_in_ball (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty)
    (hbound : ∀ x, F x ⊆ ball 0 (η x)) {g : X → E} (hg : Continuous g)
    (hgb : ∀ x, g x ∈ ball 0 (η x)) (hk : ∀ x, IsCompact (closure (F x)) ∨ g x ∈ F x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ u : X → E, Continuous u ∧ (∀ x, u x ∈ thickening ε (F x)) ∧
      ∀ x, u x ∈ ball 0 (η x) := by
  let H (x : X) := thickening ε (F x) ∩ ball (0 : E) (η x)
  let U := {x | (F x ∩ ball (g x) ε).Nonempty}
  have ho : IsOpen U := isOpen_hit_graph hF
    (G := fun x ↦ ball (g x) ε)
    (isOpen_lt (continuous_snd.dist (hg.comp continuous_fst)) continuous_const)
  have hd : SelectionDomain H U := by
    refine ⟨ho, g, hg.continuousOn, ?_⟩
    rintro x ⟨y, hy, hd⟩
    exact ⟨mem_thickening_iff.mpr ⟨y, hy, (dist_comm _ _).trans_lt hd⟩, hgb x⟩
  have hcomp (x : X) (hx : x ∈ Uᶜ) : IsCompact (closure (F x)) :=
    (hk x).resolve_right fun hm ↦ hx ⟨g x, hm, mem_ball_self hε⟩
  obtain ⟨V, hv, hd'⟩ := hasLocalSelection_thickening_inter_ball ho.isClosed_compl hε
    hF hcv (fun x _ ↦ hne x) hcomp hbound
  have hh : HasLocalSelection H univ := by
    refine HasLocalSelection.of_union isClosed_univ
      (fun x ↦ ((hcv x).thickening _).inter (convex_ball _ _)) hd hd' ?_
    exact fun _ _ ↦ or_iff_not_imp_left.mpr fun hn ↦ hv hn
  obtain ⟨u, hu, hm⟩ := hh.exists_continuous_selection
  exact ⟨u, hu, fun x ↦ (hm x).1, fun x ↦ (hm x).2⟩

/-- Relatively compact or full values in a field of open balls admit
refinements which always stay inside those balls. -/
theorem hasSelectionRefinement_in_ball (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty)
    (hbound : ∀ x, F x ⊆ ball 0 (η x))
    (hk : ∀ x, IsCompact (closure (F x)) ∨ F x = ball 0 (η x)) :
    HasSelectionRefinement F (fun g ↦ ∀ x, g x ∈ ball 0 (η x)) := by
  have hpos (x : X) : 0 < η x := by
    obtain ⟨y, hy⟩ := hne x
    exact dist_nonneg.trans_lt (mem_ball.mp (hbound x hy))
  apply HasSelectionRefinement.of_inter_ball
  · intro ε hε
    refine exists_approximate_selection_in_ball hF hcv hne hbound (g := fun _ ↦ 0)
      continuous_const (fun x ↦ mem_ball_self (hpos x)) ?_ hε
    intro x
    rcases hk x with hc | he
    · exact Or.inl hc
    · exact Or.inr (he.symm ▸ mem_ball_self (hpos x))
  intro g hg r ε hr hgb hε
  have ho : HasOpenCGraph (fun x ↦ ball (g x) r) :=
    isOpen_lt (continuous_snd.dist (hg.comp continuous_fst)) continuous_const
  refine exists_approximate_selection_in_ball (hF.inter_hasOpenCGraph ho)
    (fun x ↦ (hcv x).inter (convex_ball _ _))
    (fun x ↦ nonempty_inter_ball_of_mem_thickening (hr x))
    (fun x ↦ inter_subset_left.trans (hbound x)) hg hgb ?_ hε
  intro x
  rcases hk x with hc | he
  · exact Or.inl (hc.of_isClosed_subset isClosed_closure (closure_mono inter_subset_left))
  · obtain ⟨y, _, hy⟩ := nonempty_inter_ball_of_mem_thickening (hr x)
    exact Or.inr ⟨he.symm ▸ hgb x, mem_ball_self (dist_nonneg.trans_lt (mem_ball.mp hy))⟩

end TopologyByExample.Banach
