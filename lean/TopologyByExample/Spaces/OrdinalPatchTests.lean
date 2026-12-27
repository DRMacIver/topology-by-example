/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchBlocks

/-!
# Open tests on the rows

Use countable bases of the pairs of possible limits. In each coordinate
an additional open test prevents edges back to an earlier late block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

/-- A decreasing countable base of opens at each ordinal. -/
def localBase (a : OmegaOne) : ℕ → Set OmegaOne :=
  (nhds_basis_opens a).exists_antitone_subbasis.choose

theorem localBase_spec (a : OmegaOne) :
    (∀ n, a ∈ localBase a n ∧ IsOpen (localBase a n)) ∧ HasAntitoneBasis (𝓝 a) (localBase a) :=
  (nhds_basis_opens a).exists_antitone_subbasis.choose_spec

/-- The countable neighbourhood tests of a pair of ordinal limits. -/
def test (a b : OmegaOne) (n : ℕ) : Set OmegaOne := localBase a n ∪ localBase b n

theorem test_open (a b n) : IsOpen (test a b n) :=
  ((localBase_spec a).1 n).2.union ((localBase_spec b).1 n).2

theorem test_basis {a b : OmegaOne} {O : Set OmegaOne} (ho : IsOpen O)
    (ha : a ∈ O) (hb : b ∈ O) : ∃ n, test a b n ⊆ O := by
  obtain ⟨j, _, hj⟩ := (localBase_spec a).2.toHasBasis.mem_iff.mp (ho.mem_nhds ha)
  obtain ⟨k, _, hk⟩ := (localBase_spec b).2.toHasBasis.mem_iff.mp (ho.mem_nhds hb)
  exact ⟨max j k, union_subset (((localBase_spec a).2.antitone (le_max_left _ _)).trans hj)
    (((localBase_spec b).2.antitone (le_max_right _ _)).trans hk)⟩

namespace Match

variable {F : Rows} {a : OmegaOne} (M : Match F a (F a))

theorem eventually_test (i n) : ∀ᶠ j in atTop,
    M.ladder.seq j ∈ test a (M.limit i) n ∧
      (F (M.ladder.seq j)).val i ∈ test a (M.limit i) n :=
  (M.ladder.tends.eventually ((test_open _ _ _).mem_nhds (.inl ((localBase_spec a).1 n).1))).and
    ((M.conv i).eventually ((test_open _ _ _).mem_nhds (.inr ((localBase_spec _).1 n).1)))

/-- Target ordinals allowed by the extra test at one block. -/
def fence (i j : ℕ) : Set OmegaOne :=
  {y | y ∈ M.ladder.gap j ∨ (M.limit i ≠ a ∧ y ≤ M.limit i)}

theorem fence_open (i j) : IsOpen (M.fence i j) := by
  by_cases hi : M.limit i = a
  · simpa [fence, hi] using M.ladder.gap_open j
  have he : M.fence i j = M.ladder.gap j ∪ Iic (M.limit i) := by
    ext
    simp [fence, hi]
  rw [he]
  exact (M.ladder.gap_open j).union (OmegaOne.isOpen_Iic _)

theorem eventually_fence (i : ℕ) :
    ∀ᶠ j in atTop, (F (M.ladder.seq j)).val i ∈ M.fence i j := by
  by_cases hi : M.limit i = a
  · filter_upwards [eventually_ge_atTop i] with j hj
    left
    cases j with
    | zero => simp [Ladder.gap]
    | succ j =>
      rw [M.ladder.gap_succ]
      exact M.jump j i hj hi
  have ho := (OmegaOne.isOpen_Iic (M.limit i)).mem_nhds (mem_Iic.mpr le_rfl)
  exact ((M.conv i).eventually ho).mono fun _ h ↦ .inr ⟨hi, h⟩

end Match

end TopologyByExample.OrdinalPatches.Construction
