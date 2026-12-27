/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Radius
public import TopologyByExample.Theorems.Banach.Selection.Upper
import TopologyByExample.Theorems.Banach.Selection.Levels

/-!
# Selections for fields continuous at noncompact values

At each point of upper semicontinuity in the Hausdorff sense, open
lower inverses of balls capture closures of arbitrary subunions on
passing to a slightly larger radius. A well ordering of the centers
then yields a countable point-finite collection of approximate
selection domains covering these points. The remaining closed set
has relatively compact values, where a locally finite cover of the
range suffices. The same construction works for refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : X → Set E}

omit [NormedSpace ℝ E] in
/-- A countable point-finite open family with continuous approximate
selections covering all points of metric upper semicontinuity. -/
theorem exists_pointFinite_approximation (hF : LowerHemicontinuous F)
    (hne : ∀ x, (F x).Nonempty) {ε : ℝ} (hε : 0 < ε) :
    ∃ W : ℕ → Set X, (∀ n, SelectionDomain (fun x ↦ thickening ε (F x)) (W n)) ∧
      (∀ x, {n | x ∈ W n}.Finite) ∧ {x | HausdorffUpperAt F x} ⊆ ⋃ n, W n := by
  let r (n : ℕ) := ε - ε / ((n : ℝ) + 2)
  have hr : StrictMono r := by
    intro n m h
    exact sub_lt_sub_left (div_lt_div_of_pos_left hε (by positivity)
      (add_lt_add_left (Nat.cast_lt.mpr h) _)) _
  have hr₀ : 0 < r 0 := by unfold r; push_cast; linarith
  have hre (n : ℕ) : r n < ε := sub_lt_self _ (by positivity)
  let U (n : ℕ) (i : E) := {z | (F z ∩ ball i (r n)).Nonempty}
  have ho (n : ℕ) (i : E) : IsOpen (U n i) :=
    lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hF _ isOpen_ball
  have hm (i : E) : Monotone fun n ↦ U n i := by
    intro n m h x hx
    obtain ⟨y, hy, hd⟩ := hx
    exact ⟨y, hy, ball_subset_ball (hr.monotone h) hd⟩
  have hc (x : X) : ∃ i n, x ∈ U n i := by
    obtain ⟨y, hy⟩ := hne x
    exact ⟨y, 0, y, hy, mem_ball_self hr₀⟩
  obtain ⟨V, hv, hsub, hpair, hfin, hcov⟩ := exists_pointFinite_levels
    (s := {x | HausdorffUpperAt F x}) ho hm hc fun x hx n J ↦
      HausdorffUpperAt.mem_larger_hits hx (hr (Nat.lt_succ_self n)) J
  refine ⟨fun n ↦ ⋃ i, V n i, fun n ↦ SelectionDomain.iUnion
    (fun i ↦ ⟨hv n i, fun _ ↦ i, continuousOn_const, ?_⟩) (hpair n), hfin, hcov⟩
  intro x hx
  obtain ⟨y, hy, hd⟩ := hsub n i hx
  exact mem_thickening_iff.mpr ⟨y, hy,
    (dist_comm i y).trans_lt ((mem_ball.mp hd).trans (hre _))⟩

variable [CollectionwiseNormalSpace X]

/-- Continuous approximation for fields with relatively compact values
or metric upper semicontinuity at each point. -/
theorem exists_approximation_of_compact_or_upper (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty)
    (hk : ∀ x, IsCompact (closure (F x)) ∨ HausdorffUpperAt F x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ thickening ε (F x) := by
  obtain ⟨W, hd, hf, hc⟩ := exists_pointFinite_approximation hF hne hε
  have hs : IsClosed (⋃ n, W n)ᶜ := (isOpen_iUnion fun n ↦ (hd n).1).isClosed_compl
  obtain ⟨V, hV, hdV⟩ := hasLocalSelection_thickening hs hε hF hcv (fun x _ ↦ hne x)
    (fun x hx ↦ (hk x).resolve_right (fun hu ↦ hx (hc hu)))
  let U : Option ℕ → Set X := fun i ↦ i.elim V W
  apply HasLocalSelection.exists_continuous_selection
  refine HasLocalSelection.of_countable_pointFinite (U := U) isClosed_univ
    (fun x ↦ (hcv x).thickening _) ?_ ?_ ?_
  · rintro (_ | n)
    · exact hdV
    · exact hd n
  · intro x _
    refine (((hf x).image some).insert none).subset ?_
    rintro (_ | n) hn
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ (mem_image_of_mem _ hn)
  · intro x _
    by_cases h : x ∈ ⋃ n, W n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨some n, hn⟩
    · exact mem_iUnion.mpr ⟨none, hV h⟩

/-- Restriction to balls about an approximate selection stays within
the class of fields admitting continuous approximations. -/
theorem hasSelectionRefinement_of_compact_or_upper (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty)
    (hk : ∀ x, IsCompact (closure (F x)) ∨ HausdorffUpperAt F x) :
    HasSelectionRefinement F (fun _ ↦ True) := by
  apply HasSelectionRefinement.of_inter_ball
  · intro ε hε
    obtain ⟨g, hg, hm⟩ := exists_approximation_of_compact_or_upper hF hcv hne hk hε
    exact ⟨g, hg, hm, trivial⟩
  intro g hg r ε hr _ hε
  have ho : HasOpenCGraph (fun x ↦ ball (g x) r) :=
    isOpen_lt (continuous_snd.dist (hg.comp continuous_fst)) continuous_const
  have hh := fun x ↦ nonempty_inter_ball_of_mem_thickening (hr x)
  have h' (x : X) : IsCompact (closure (F x ∩ ball (g x) r)) ∨
      HausdorffUpperAt (fun z ↦ F z ∩ ball (g z) r) x := by
    rcases hk x with hc | hu
    · exact Or.inl (hc.of_isClosed_subset isClosed_closure (closure_mono inter_subset_left))
    · exact Or.inr (hu.inter_ball (hcv x) hg.continuousAt (hh x))
  obtain ⟨u, hu, hm⟩ := exists_approximation_of_compact_or_upper
    (hF.inter_hasOpenCGraph ho) (fun x ↦ (hcv x).inter (convex_ball _ _)) hh h' hε
  exact ⟨u, hu, hm, trivial⟩

/-- Selection theorem for lower hemicontinuous fields of nonempty closed
convex sets which are upper hemicontinuous at every noncompact value. -/
theorem exists_selection_of_upper_at_noncompact [CompleteSpace E]
    (hF : LowerHemicontinuous F) (hcv : ∀ x, Convex ℝ (F x))
    (hne : ∀ x, (F x).Nonempty) (hcl : ∀ x, IsClosed (F x))
    (hu : ∀ x, ¬ IsCompact (F x) → UpperHemicontinuousAt F x) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ F x := by
  refine (hasSelectionRefinement_of_compact_or_upper hF hcv hne ?_).exists_continuous_selection hcl
  intro x
  rw [(hcl x).closure_eq]
  exact or_iff_not_imp_left.mpr fun hn ↦ hausdorffUpperAt_of_upperHemicontinuousAt (hu x hn)

end TopologyByExample.Banach
