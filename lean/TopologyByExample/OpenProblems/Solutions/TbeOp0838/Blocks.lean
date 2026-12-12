/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Walks
import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Rank

/-!
# Constant colors on pairs of countable blocks

Following the walk argument of §1 of Shelah's *Colouring and non-productivity
of ℵ₂-c.c.*, split walks at a common point δ of cofinality M. Each label i
occurs on all upper walks for one block above δ and all lower walks for one
block below δ. Lower blocks are chosen sufficiently close to δ to allow
factoring from every earlier upper block. The finite-set coloring on countable supports then applies
to all pairs of endpoints between two selected blocks simultaneously.

## Reference

Saharon Shelah, *Colouring and non-productivity of ℵ₂-c.c.*, Ann. Pure Appl. Logic
84 (1997), 153–174. Section numbers refer to the author's preprint Sh:572
(https://shelah.logic.at/files/198837/572.pdf).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {R : Set Index → Prop} {h : Index → Ix M}

private def Rich (R : Set Index → Prop) (δ : Index) : Prop :=
  ∀ ξ < δ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y ∧ y < δ

private theorem club_rich (small : ∀ B, R B → B.Countable)
    (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) :
    ∃ C, IsClub C ∧ ∀ δ ∈ C, Rich R δ := by
  choose B hb hlt using high
  choose f hf using fun ξ ↦ gt_countable (small _ (hb ξ))
  refine ⟨_, closed_under f, ?_⟩
  intro δ hδ ξ hξ
  exact ⟨B ξ, hb ξ, fun y hy ↦ ⟨hlt ξ y hy, (hf ξ y hy).trans (hδ ξ hξ)⟩⟩

/-- At the points of a stationary set one can choose blocks that have a
common lower cutoff for seeing the distinguished label. -/
private theorem good_points (small : ∀ B, R B → B.Countable)
    (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (i : Ix M) (hs : IsStationary (E M ∩ h ⁻¹' {i})) :
    ∃ θ, ∀ ξ, ∃ η, ξ < η ∧ η ∈ E M ∧ h η = i ∧ Rich R η ∧
      ∃ B, R B ∧ ∀ y ∈ B, η < y ∧ ∀ x, θ < x → x < η → i ∈ labels h x y := by
  classical
  obtain ⟨C, hc, hr⟩ := club_rich small high
  let S := (E M ∩ h ⁻¹' {i}) ∩ C
  have hs' : IsStationary S := restrict_club hs hc
  choose B hb hlt using high
  choose! f hf hf' using fun η (hη : η ∈ S) ↦ labels_cutoff h hη.1.1 (B η) (small _ (hb η)) (hlt η)
  obtain ⟨θ, ht⟩ := exists_isStationary_preimage_singleton high_cof.ne' hs' hf
  refine ⟨θ, fun ξ ↦ ?_⟩
  obtain ⟨ξ', hξ'⟩ := exists_gt ξ
  obtain ⟨η, ⟨hη, he⟩, hle⟩ := ht.isCofinal ξ'
  have hi : h η = i := hη.1.2
  refine ⟨η, hξ'.trans_le hle, hη.1.1, hi, hr η hη.2, B η, hb η,
    fun y hy ↦ ⟨hlt η y hy, fun x hx hx' ↦ ?_⟩⟩
  rw [hf' η hη x ((show f η = θ from he).trans_lt hx) hx' y hy]
  exact Finset.mem_union_left _ (hi ▸ label_start h hx')

/-- Directions for the walks on either side of a fixed splitting point. -/
private theorem split_point (small : ∀ B, R B → B.Countable)
    (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (hs : ∀ i, IsStationary (E M ∩ h ⁻¹' {i})) :
    ∃ δ ∈ E M, (∀ i : Ix M, ∃ B, R B ∧ ∀ y ∈ B, δ < y ∧ i ∈ labels h δ y) ∧
      ∀ (j : Ix M) ξ, ξ < δ → ∃ A, R A ∧ ∀ x ∈ A, ξ < x ∧ x < δ ∧ j ∈ labels h x δ := by
  choose θ g hg he hi hr hh using fun i ↦ good_points small high i (hs i)
  obtain ⟨b, hb⟩ := gt_small (S := range θ)
    (mk_range_le.trans_lt ((mk_ix M).trans_lt (lt_succ _)))
  have hc : IsClub (⋂ i, {δ | ∀ ξ < δ, g i ξ < δ}) := by
    refine IsClub.iInter high_cof.ne' ?_ (fun _ ↦ closed_under _)
    rw [lift_id, lift_id, mk_ix, cof_ix Large.regular]
    exact lt_succ _
  obtain ⟨δ, hδ, hcl, hδb⟩ := stationary_E (hc.inter_Ioi b)
  refine ⟨δ, hδ, fun i ↦ ?_, fun j ξ hξ ↦ ?_⟩
  · obtain ⟨B, hB, hB'⟩ := hh i δ
    exact ⟨B, hB, fun y hy ↦ ⟨(hg i δ).trans (hB' y hy).1,
      (hB' y hy).2 δ ((hb _ (mem_range_self i)).trans hδb) (hg i δ)⟩⟩
  · have hζ : g j ξ < δ := mem_iInter.mp hcl j ξ hξ
    obtain ⟨s, hs', hcut⟩ := labels_cutoff h (he j ξ) {δ} (countable_singleton _) (by simpa)
    obtain ⟨A, hA, ha⟩ := hr j ξ (max ξ s) (max_lt (hg j ξ) hs')
    refine ⟨A, hA, fun x hx ↦ ?_⟩
    obtain ⟨hl, hu⟩ := ha x hx
    refine ⟨(le_max_left _ _).trans_lt hl, hu.trans hζ, ?_⟩
    rw [hcut x ((le_max_right _ _).trans_lt hl) hu δ (mem_singleton _)]
    have hz := label_start h hu
    rw [hi j ξ] at hz
    exact Finset.mem_union_left _ hz

/-- A coloring with M colors realizing any requested constant between two
ordered blocks. The family of blocks need only be arbitrarily high. -/
public theorem exists_block_color :
    ∃ c : Index → Index → Ix M, ∀ R : Set Index → Prop,
      (∀ B, R B → B.Countable) →
      (∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) → ∀ γ, ∃ A B, R A ∧ R B ∧
        ∀ x ∈ A, ∀ y ∈ B, x < y ∧ c x y = γ := by
  classical
  obtain ⟨h, hs⟩ := stationary_labels (κ := M) ((mk_ix M).trans_le (le_succ _))
  obtain ⟨c, hc⟩ := exists_finite_color
  refine ⟨fun x y ↦ c (labels h x y), ?_⟩
  intro R small high γ
  obtain ⟨δ, hδ, up, down⟩ := split_point small high hs
  choose B hb hy using up
  choose μ hμ hcut using fun i ↦ labels_cutoff h hδ (B i) (small _ (hb i)) (fun y h ↦ (hy i y h).1)
  have low (j : Ix M) : ∃ A, R A ∧ ∀ x ∈ A, x < δ ∧ j ∈ labels h x δ ∧
      ∀ i < j, μ i < x := by
    obtain ⟨ξ, hξ, he⟩ := bound_E hδ
      (mk_image_le.trans_lt (mk_Iio_ix_lt j) : #↥(μ '' Iio j) < M)
      (by rintro _ ⟨i, -, rfl⟩; exact hμ i)
    obtain ⟨A, ha, hx⟩ := down j ξ hξ
    exact ⟨A, ha, fun x h ↦ ⟨(hx x h).2.1, (hx x h).2.2,
      fun i hi ↦ (he _ ⟨i, hi, rfl⟩).trans (hx x h).1⟩⟩
  choose A ha hx using low
  let F (i : Ix M) := insert i (blockLabels h (A i) {δ} ∪ blockLabels h {δ} (B i))
  have hf (i) : (F i).Countable :=
    ((countable_labels h (small _ (ha i)) (countable_singleton δ)).union
      (countable_labels h (countable_singleton δ) (small _ (hb i)))).insert _
  obtain ⟨i, j, hij, hp⟩ := hc F hf (fun _ ↦ mem_insert _ _) γ
  refine ⟨A j, B i, ha j, hb i, ?_⟩
  intro x hax y hby
  obtain ⟨hl, hj, hμx⟩ := hx j x hax
  obtain ⟨hu, hi⟩ := hy i y hby
  refine ⟨hl.trans hu, hp _ ?_ ?_ ?_⟩ <;> rw [hcut i x (hμx i hij) hl y hby]
  · intro a hm
    rcases Finset.mem_union.mp (show a ∈ labels h x δ ∪ labels h δ y from hm) with hz | hz
    · exact Or.inr (mem_insert_of_mem _ (Or.inl (labels_sub h hax (mem_singleton δ) hz)))
    · exact Or.inl (mem_insert_of_mem _ (Or.inr (labels_sub h (mem_singleton δ) hby hz)))
  · exact Finset.mem_union_right _ hi
  · exact Finset.mem_union_left _ hj

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
