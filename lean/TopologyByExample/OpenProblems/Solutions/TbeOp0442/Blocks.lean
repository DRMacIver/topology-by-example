/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Walks
import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Finite

/-!
# Constant colors on pairs of finite blocks

Following the walk argument of §1 of Shelah's *Colouring and non-productivity
of ℵ₂-c.c.*, split walks at a common point δ of cofinality ℵ₁. Each label i
occurs on all upper walks for one block above δ and all lower walks for one
block below δ. Lower blocks are chosen sufficiently close to δ to allow
factoring from every earlier upper block. The finite-set coloring then applies
to all pairs of endpoints between two selected blocks simultaneously.

## Reference

Saharon Shelah, *Colouring and non-productivity of ℵ₂-c.c.*, Ann. Pure Appl. Logic
84 (1997), 153–174. Section numbers refer to the author's preprint Sh:572
(https://shelah.logic.at/files/198837/572.pdf).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

variable {R : Finset Omega2 → Prop} {h : Omega2 → Ω}

private def Rich (R : Finset Omega2 → Prop) (δ : Omega2) : Prop :=
  ∀ ξ < δ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y ∧ y < δ

private theorem club_rich (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) :
    ∃ C, IsClub C ∧ ∀ δ ∈ C, Rich R δ := by
  choose B hb hlt using high
  choose f hf using fun ξ ↦ exists_gt_of_countable (B ξ).finite_toSet.countable
  refine ⟨_, isClub_closed_under f, ?_⟩
  intro δ hδ ξ hξ
  exact ⟨B ξ, hb ξ, fun y hy ↦ ⟨hlt ξ y hy, (hf ξ y hy).trans (hδ ξ hξ)⟩⟩

/-- At the points of a stationary set one can choose blocks that have a
common lower cutoff for seeing the distinguished label. -/
private theorem good_points (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (i : Ω) (hs : IsStationary (E ∩ h ⁻¹' {i})) :
    ∃ θ, ∀ ξ, ∃ η, ξ < η ∧ η ∈ E ∧ h η = i ∧ Rich R η ∧
      ∃ B, R B ∧ ∀ y ∈ B, η < y ∧ ∀ x, θ < x → x < η → i ∈ labels h x y := by
  classical
  obtain ⟨C, hc, hr⟩ := club_rich high
  let S := (E ∩ h ⁻¹' {i}) ∩ C
  have hs' : IsStationary S := restrict_club hs hc
  choose B hb hlt using high
  choose! f hf hf' using fun η (hη : η ∈ S) ↦ labels_cutoff h hη.1.1 (B η) (hlt η)
  obtain ⟨θ, ht⟩ := exists_isStationary_preimage_singleton aleph0_lt_cof_omega2.ne' hs' hf
  refine ⟨θ, fun ξ ↦ ?_⟩
  obtain ⟨ξ', hξ'⟩ := exists_gt ξ
  obtain ⟨η, ⟨hη, he⟩, hle⟩ := ht.isCofinal ξ'
  have hi : h η = i := hη.1.2
  refine ⟨η, hξ'.trans_le hle, hη.1.1, hi, hr η hη.2, B η, hb η,
    fun y hy ↦ ⟨hlt η y hy, fun x hx hx' ↦ ?_⟩⟩
  rw [hf' η hη x ((show f η = θ from he).trans_lt hx) hx' y hy]
  exact Finset.mem_union_left _ (hi ▸ label_start h hx')

/-- Directions for the walks on either side of a fixed splitting point. -/
private theorem split_point (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (hs : ∀ i, IsStationary (E ∩ h ⁻¹' {i})) :
    ∃ δ ∈ E, (∀ i : Ω, ∃ B, R B ∧ ∀ y ∈ B, δ < y ∧ i ∈ labels h δ y) ∧
      ∀ (j : Ω) ξ, ξ < δ → ∃ A, R A ∧ ∀ x ∈ A, ξ < x ∧ x < δ ∧ j ∈ labels h x δ := by
  choose θ g hg he hi hr hh using fun i ↦ good_points high i (hs i)
  obtain ⟨b, hb⟩ := exists_omega2_bound θ
  have hc : IsClub (⋂ i, {δ | ∀ ξ < δ, g i ξ < δ}) := by
    refine IsClub.iInter aleph0_lt_cof_omega2.ne' ?_ (fun _ ↦ isClub_closed_under _)
    rw [lift_id, lift_id, mk_countable_ordinals, cof_omega2]
    exact lt_succ _
  obtain ⟨δ, hδ, hcl, hδb⟩ := isStationary_E (hc.inter_Ioi b)
  refine ⟨δ, hδ, fun i ↦ ?_, fun j ξ hξ ↦ ?_⟩
  · obtain ⟨B, hB, hB'⟩ := hh i δ
    exact ⟨B, hB, fun y hy ↦ ⟨(hg i δ).trans (hB' y hy).1,
      (hB' y hy).2 δ ((hb i).trans hδb) (hg i δ)⟩⟩
  · have hζ : g j ξ < δ := mem_iInter.mp hcl j ξ hξ
    obtain ⟨s, hs', hcut⟩ := labels_cutoff h (he j ξ) {δ} (by simpa)
    obtain ⟨A, hA, ha⟩ := hr j ξ (max ξ s) (max_lt (hg j ξ) hs')
    refine ⟨A, hA, fun x hx ↦ ?_⟩
    obtain ⟨hl, hu⟩ := ha x hx
    refine ⟨(le_max_left _ _).trans_lt hl, hu.trans hζ, ?_⟩
    rw [hcut x ((le_max_right _ _).trans_lt hl) hu δ (Finset.mem_singleton_self _)]
    have hz := label_start h hu
    rw [hi j ξ] at hz
    exact Finset.mem_union_left _ hz

/-- A coloring with ℵ₁ colors realizing any requested constant between two
ordered blocks. The family of blocks need only be arbitrarily high. -/
public theorem exists_block_color :
    ∃ c : Omega2 → Omega2 → Ω, ∀ R : Finset Omega2 → Prop,
      (∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) → ∀ γ, ∃ A B, R A ∧ R B ∧
        ∀ x ∈ A, ∀ y ∈ B, x < y ∧ c x y = γ := by
  classical
  obtain ⟨h, hs⟩ := exists_stationary_labels
  obtain ⟨c, hc⟩ := exists_finite_color
  refine ⟨fun x y ↦ c (labels h x y), ?_⟩
  intro R high γ
  obtain ⟨δ, hδ, up, down⟩ := split_point high hs
  choose B hb hy using up
  choose μ hμ hcut using fun i ↦ labels_cutoff h hδ (B i) (fun y h ↦ (hy i y h).1)
  have low (j : Ω) : ∃ A, R A ∧ ∀ x ∈ A, x < δ ∧ j ∈ labels h x δ ∧
      ∀ i < j, μ i < x := by
    obtain ⟨ξ, hξ, he⟩ := exists_bound_of_mem_E hδ ((OmegaOne.countable_Iio j).image μ)
      (by rintro _ ⟨i, -, rfl⟩; exact hμ i)
    obtain ⟨A, ha, hx⟩ := down j ξ hξ
    exact ⟨A, ha, fun x h ↦ ⟨(hx x h).2.1, (hx x h).2.2,
      fun i hi ↦ (he _ ⟨i, hi, rfl⟩).trans (hx x h).1⟩⟩
  choose A ha hx using low
  let F (i : Ω) := insert i (blockLabels h (A i) {δ} ∪ blockLabels h {δ} (B i))
  obtain ⟨i, j, hij, hp⟩ := hc F (fun _ ↦ Finset.mem_insert_self _ _) γ
  refine ⟨A j, B i, ha j, hb i, ?_⟩
  intro x hax y hby
  obtain ⟨hl, hj, hμx⟩ := hx j x hax
  obtain ⟨hu, hi⟩ := hy i y hby
  refine ⟨hl.trans hu, hp _ ?_ ?_ ?_⟩ <;> rw [hcut i x (hμx i hij) hl y hby]
  · intro a hm
    rcases Finset.mem_union.mp hm with hz | hz
    · exact Finset.mem_union_right _ (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (labels_sub h hax (Finset.mem_singleton_self δ) hz)))
    · exact Finset.mem_union_left _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
        (labels_sub h (Finset.mem_singleton_self δ) hby hz)))
  · exact Finset.mem_union_right _ hi
  · exact Finset.mem_union_left _ hj

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
