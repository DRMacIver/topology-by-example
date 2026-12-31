/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HighRank.Filters
public import TopologyByExample.Spaces.Wallace.FullTopologyMain

/-!
# Solving the local character equations

Apply the Fraga–Rodrigues fusion theorem to a countable torsion-free group.
At each block there is at most one active code. The number of missed positions
is bounded by the number of elements protected at that block, so the fixed
density ultrafilters see the required limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.HighRank

open Wallace Wallace.FiniteCombinatorics Wallace.FusionSchedule
open Wallace.LocalFusion Wallace.TriangularPreprocess

/-- The block partition for the fusion theorem. -/
abbrev blocks := BlockSystem.ofBlockPositions blockSize blockSize_pos

variable {G : Type} [AddCommGroup G] [DecidableEq G]

/-- The independence needed for each block of differences. -/
def Prepared (s : ℕ → G) : Prop :=
  Injective s ∧ ∀ l, BoundedIndependent (stageIndependenceBound l) ((blocks.block l).image s)

/-- At a labelled block use exactly its prescribed differences. -/
theorem active_blocks {I : Type} (s : I → ℕ → G) (hs : ∀ i, Prepared (s i))
    (W : I → Set ℕ) (hW : Pairwise fun i j ↦ Disjoint (W i) (W j)) :
    ∃ X : ℕ → Finset G, (∀ l, (X l).card ≤ blockSize l) ∧
      (∀ l, BoundedIndependent (stageIndependenceBound l) (X l)) ∧
      ∀ i l, l ∈ W i → X l = (blocks.block l).image (s i) := by
  classical
  have hex (l : ℕ) : ∃ S : Finset G, S.card ≤ blockSize l ∧
      BoundedIndependent (stageIndependenceBound l) S ∧
      ∀ i, l ∈ W i → S = (blocks.block l).image (s i) := by
    by_cases h : ∃ i, l ∈ W i
    · obtain ⟨i, hi⟩ := h
      refine ⟨_, Finset.card_image_le.trans_eq (BlockSystem.ofBlockPositions_card _ _ _),
        (hs i).2 l, fun j hj ↦ ?_⟩
      have : i = j := by_contra fun h ↦ disjoint_left.mp (hW h) hi hj
      rw [this]
    · exact ⟨∅, by simp, fun _ _ _ _ hx ↦ (Finset.notMem_empty _ hx).elim,
        fun i hi ↦ (h ⟨i, hi⟩).elim⟩
  choose X hc hi he using hex
  exact ⟨X, hc, hi, fun i l ↦ he l i⟩

/-- Find one separating character satisfying all the local equations. -/
theorem local_character [IsAddTorsionFree G] [Countable G] {x : G} (hx : x ≠ 0)
    {I : Type} (s : I → ℕ → G) (hs : ∀ i, Prepared (s i))
    (W : I → Set ℕ) (hW : Pairwise fun i j ↦ Disjoint (W i) (W j))
    (p : I → Ultrafilter ℕ) (hp : ∀ i, (p i : Filter ℕ) ≤ cofinite)
    (hd : ∀ i, (p i : Filter ℕ) ≤ blocks.densityFilter (W i)) :
    ∃ χ : G →+ UnitAddCircle, χ x ≠ 0 ∧ ∀ i, Tendsto (χ ∘ s i) (p i) (𝓝 0) := by
  obtain ⟨X, hc, hi, he⟩ := active_blocks s hs W hW
  obtain ⟨e, h⟩ := exists_surjective_nat G
  obtain ⟨C⟩ := exists_scheduledRunCertificate X e x hx hc hi h
  refine ⟨C.run.limitCharacter, C.run.limitCharacter_ne_zero_of_initial_half
    C.initial_half C.distinguished_protected, fun i ↦ ?_⟩
  let E (l : ℕ) := (blocks.block l).filter fun n ↦ s i n ∉ C.run.retained l
  have hsize (l) (hl : l ∈ W i) : (E l).card ≤ protectedBound l := by
    refine le_trans ?_ ((C.deleted_card_le l).trans (C.guard_card_le l))
    rw [he i l hl]
    refine Finset.card_le_card_of_injOn (s i) ?_ (hs i).1.injOn
    intro n hn
    obtain ⟨hn, hn'⟩ := Finset.mem_filter.mp hn
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_image_of_mem _ hn, hn'⟩
  have hm : blocks.retainedBlocks (W i) E ∈ p i := by
    apply hd i
    exact BlockSystem.retainedBlocks_mem_densityFilter_ofBlockPositions
      blockSize blockSize_pos E protectedBound (by simp)
      (fun _ ↦ Finset.filter_subset _ _) hsize tendsto_protectedBound_div_blockSize
  let b : FusionRun.CodeBlocks C.run := {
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
  exact C.run.tendsto_limit_difference_zero_of_blockPositions b
    blockSize blockSize_pos (hp i) (fun _ ↦ rfl)

end TopologyByExample.OpenProblems.Resolved.HighRank
