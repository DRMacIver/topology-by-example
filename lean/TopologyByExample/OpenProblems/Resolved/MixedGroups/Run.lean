/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Orders
public import TopologyByExample.OpenProblems.Resolved.HighRank.Run

/-!
# Local fusion on an arbitrary countable abelian group

For each equation the loss bound is a fixed multiple of the number of
guards. It is thus asymptotically negligible in that equation’s blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

open Wallace Wallace.FiniteCombinatorics Wallace.FusionSchedule Wallace.LocalFusion
open HighRank (blocks)

variable {G : Type} [AddCommGroup G] [DecidableEq G]

/-- Labelled blocks carry the prescribed differences and their exponents. -/
theorem active_blocks {I : Type} (m : I → ℕ) (s : I → ℕ → G)
    (hs : ∀ i, Prepared (m i) (s i))
    (W : I → Set ℕ) (hW : Pairwise fun i j ↦ Disjoint (W i) (W j)) :
    ∃ (M : ℕ → ℕ) (X : ℕ → Finset G), (∀ l, (X l).card ≤ blockSize l) ∧
      (∀ l, Good (M l) l (X l)) ∧
      ∀ i l, l ∈ W i → M l = m i ∧ X l = (blocks.block l).image (s i) := by
  classical
  have hex (l : ℕ) : ∃ (k : ℕ) (S : Finset G), S.card ≤ blockSize l ∧
      Good k l S ∧ ∀ i, l ∈ W i → k = m i ∧ S = (blocks.block l).image (s i) := by
    by_cases h : ∃ i, l ∈ W i
    · obtain ⟨i, hi⟩ := h
      refine ⟨m i, _, Finset.card_image_le.trans_eq
        (BlockSystem.ofBlockPositions_card _ blockSize_pos _),
        (hs i).2 l, fun j hj ↦ ?_⟩
      have : i = j := by_contra fun h ↦ disjoint_left.mp (hW h) hi hj
      subst j
      exact ⟨rfl, rfl⟩
    · exact ⟨0, ∅, by simp,
        by simp [Good, BoundedIndependent], fun i hi ↦ (h ⟨i, hi⟩).elim⟩
  choose M X hc hi he using hex
  exact ⟨M, X, hc, hi, fun i l ↦ he l i⟩

/-- Find one detecting character satisfying all the local equations. -/
theorem local_character [Countable G] {x : G} (hx : x ≠ 0)
    {I : Type} (m : I → ℕ) (s : I → ℕ → G) (hs : ∀ i, Prepared (m i) (s i))
    (W : I → Set ℕ) (hW : Pairwise fun i j ↦ Disjoint (W i) (W j))
    (p : I → Ultrafilter ℕ) (hp : ∀ i, (p i : Filter ℕ) ≤ cofinite)
    (hd : ∀ i, (p i : Filter ℕ) ≤ blocks.densityFilter (W i)) :
    ∃ χ : G →+ UnitAddCircle, χ x ≠ 0 ∧ ∀ i, Tendsto (χ ∘ s i) (p i) (𝓝 0) := by
  obtain ⟨M, X, hc, hi, he⟩ := active_blocks m s hs W hW
  obtain ⟨R, hR, hdels⟩ := run hx M X hc hi
  refine ⟨R.limitCharacter, hR, fun i ↦ ?_⟩
  let E (l : ℕ) := (blocks.block l).filter fun n ↦ s i n ∉ R.retained l
  let B (l : ℕ) := protectedBound l * max 1 (m i)
  have hsize (l) (hl : l ∈ W i) : (E l).card ≤ B l := by
    have h := hdels l
    rw [(he i l hl).1, (he i l hl).2] at h
    refine le_trans ?_ h
    refine Finset.card_le_card_of_injOn (s i) ?_ (hs i).1.injOn
    intro n hn
    obtain ⟨hn, hn'⟩ := Finset.mem_filter.mp hn
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_image_of_mem _ hn, hn'⟩
  have hm : blocks.retainedBlocks (W i) E ∈ p i := by
    apply hd i
    apply BlockSystem.retainedBlocks_mem_densityFilter_ofBlockPositions
      blockSize blockSize_pos E B (by simp)
      (fun _ ↦ Finset.filter_subset _ _) hsize
    simpa [B, div_mul_eq_mul_div] using
      tendsto_protectedBound_div_blockSize.mul_const ((max 1 (m i) : ℕ) : ℝ)
  let b : FusionRun.CodeBlocks R := {
    p := p i
    block := blocks.block
    labels := W i
    deletions := E
    difference := s i
    retained_mem := hm
    retained_in_stage := by
      intro l n _ hn
      obtain ⟨hn, hn'⟩ := Finset.mem_sdiff.mp hn
      exact by_contra fun h ↦ hn' (Finset.mem_filter.mpr ⟨hn, h⟩) }
  exact R.tendsto_limit_difference_zero_of_blockPositions b
    blockSize blockSize_pos (hp i) (fun _ ↦ rfl)

/-- Subgroups inherit the block condition. -/
theorem prepared_of_subgroup {m : ℕ} (H : AddSubgroup G) (s : ℕ → H)
    (hs : Prepared m (H.subtype ∘ s)) : Prepared m s := by
  refine ⟨Injective.of_comp hs.1, fun l ↦ ?_⟩
  let X := (blocks.block l).image s
  have hh : Good m l (X.image H.subtype) := by
    unfold X
    rw [Finset.image_image]
    exact hs.2 l
  unfold Good at hh ⊢
  split at hh
  · rename_i h
    rw [ite_eq_left h]
    exact boundedIndependent_of_image H.subtype H.subtype_injective hh
  · rename_i h
    rw [ite_eq_right h]
    constructor
    · intro c he x hx
      let d (y : G) := c (invFun H.subtype y)
      have hi (y : H) : d (H.subtype y) = c y :=
        congrArg c (leftInverse_invFun H.subtype_injective y)
      have hsum : ∑ y ∈ X.image H.subtype, d y • y = 0 := by
        rw [Finset.sum_image H.subtype_injective.injOn]
        have he' : H.subtype (∑ y ∈ X, c y • y) = 0 := by rw [show ∑ y ∈ X, c y • y = 0
          from he, map_zero]
        simpa only [map_sum, map_zsmul, hi] using he'
      apply H.subtype_injective
      rw [map_zsmul, map_zero, ← hi]
      exact hh.1 d hsum _ (Finset.mem_image_of_mem _ hx)
    · intro y hy
      apply H.subtype_injective
      rw [map_nsmul, map_zero]
      exact hh.2 _ (Finset.mem_image_of_mem _ hy)

end TopologyByExample.OpenProblems.Resolved.MixedGroups
