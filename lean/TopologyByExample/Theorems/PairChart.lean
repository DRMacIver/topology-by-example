/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCover
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Sorting Hilbert cube pairs by an affine function

Where a continuous real-valued function separates the two entries of an
unordered pair, there is a unique representative in increasing order.
These representatives form an open set homeomorphic to its image. For an
affine function the strict inequality persists under straight-line
interpolation, giving a contraction whenever the set is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.HilbertPairs

private def increasing (f : C(Cube, ℝ)) : Set Total :=
  {p | f p.val.1 < f p.val.2}

private theorem sorted_embedding (f : C(Cube, ℝ)) :
    IsOpenEmbedding (fun p : increasing f ↦ project p.val) := by
  have ho : IsOpen (increasing f) :=
    isOpen_lt (f.continuous.comp continuous_subtypeVal.fst)
      (f.continuous.comp continuous_subtypeVal.snd)
  refine .of_continuous_injective_isOpenMap
    (quotient_covering.continuous.comp continuous_subtypeVal) ?_
    (quotient_covering.isOpenQuotientMap.isOpenMap.comp ho.isOpenEmbedding_subtypeVal.isOpenMap)
  intro p q he
  rcases project_eq_iff.mp he with h | h
  · exact Subtype.ext h
  · have hp := p.property
    rw [h] at hp
    exact (lt_asymm (show f q.val.val.1 < f q.val.val.2 from q.property) hp).elim

private theorem sorted_contractible (f : C(Cube, ℝ))
    (ha : ∀ (t : I) (x y : Cube), f (fun n ↦ Icc.convexComb (x n) (y n) t) =
      (1 - (t : ℝ)) * f x + (t : ℝ) * f y) (a : increasing f) :
    ContractibleSpace (increasing f) := by
  let move (t : I) (x y : Cube) : Cube := fun n ↦ Icc.convexComb (x n) (y n) t
  have sep (t : I) (p : increasing f) :
      f (move t p.val.val.1 a.val.val.1) < f (move t p.val.val.2 a.val.val.2) := by
    have hp : f p.val.val.1 < f p.val.val.2 := p.property
    have ha' : f a.val.val.1 < f a.val.val.2 := a.property
    unfold move
    rw [ha, ha]
    rcases t.property.1.eq_or_lt with ht | ht
    · simpa only [← ht, sub_zero, one_mul, zero_mul, add_zero] using hp
    · exact add_lt_add_of_le_of_lt
        (mul_le_mul_of_nonneg_left hp.le (sub_nonneg.mpr t.property.2))
        (mul_lt_mul_of_pos_left ha' ht)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨a, ⟨{
    toFun := fun z ↦ ⟨⟨(_, _), fun he ↦ (sep z.1 z.2).ne (congrArg f he)⟩, sep z.1 z.2⟩
    continuous_toFun := by
      apply Continuous.subtype_mk
      apply Continuous.subtype_mk
      fun_prop
    map_zero_left := fun _ ↦ Subtype.ext (Subtype.ext (Prod.ext
      (funext fun _ ↦ Icc.convexComb_zero _ _) (funext fun _ ↦ Icc.convexComb_zero _ _)))
    map_one_left := fun _ ↦ Subtype.ext (Subtype.ext (Prod.ext
      (funext fun _ ↦ Icc.convexComb_one _ _) (funext fun _ ↦ Icc.convexComb_one _ _)))
  }⟩⟩

/-- Any nonempty family of pairs separated by a single continuous affine function
lies in a contractible open set. -/
theorem chart_of_affine (S : Set Space) (hne : S.Nonempty) (f : C(Cube, ℝ))
    (ha : ∀ (t : I) (x y : Cube), f (fun n ↦ Icc.convexComb (x n) (y n) t) =
      (1 - (t : ℝ)) * f x + (t : ℝ) * f y)
    (hsep : ∀ p : Total, project p ∈ S → f p.val.1 ≠ f p.val.2) :
    ∃ T : Set Space, IsOpen T ∧ S ⊆ T ∧ ContractibleSpace T := by
  have hs : S ⊆ range (fun p : increasing f ↦ project p.val) := by
    intro x hx
    obtain ⟨p, rfl⟩ := quotient_covering.surjective x
    rcases lt_or_gt_of_ne (hsep p hx) with hp | hp
    · exact ⟨⟨p, hp⟩, rfl⟩
    · exact ⟨⟨opposite p, hp⟩, project_eq_iff.mpr (.inr rfl)⟩
  obtain ⟨x, hx⟩ := hne
  obtain ⟨p, _⟩ := hs hx
  have he := sorted_embedding f
  exact ⟨_, he.isOpen_range, hs,
    he.toIsEmbedding.toHomeomorph.contractibleSpace_iff.mp (sorted_contractible f ha p)⟩

end TopologyByExample.HilbertPairs
