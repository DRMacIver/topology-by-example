/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRealize

/-!
# Cofinal sequences of admissible children

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- A block of ranks strictly above the first two levels. -/
structure Block where
  /-- The ranks in the block. -/
  r : ℕ → OmegaOne
  /-- Each member is above rank one. -/
  high : ∀ i, succ ⊥ < r i
  /-- The ranks increase. -/
  mono : StrictMono r

namespace Block

/-- The first strict upper bound of the block. -/
def top (B : Block) : OmegaOne := ⨆ n, B.r n

theorem below (B : Block) (i : ℕ) : B.r i < B.top :=
  (B.mono (Nat.lt_succ_self i)).trans_le
    (le_ciSup (OmegaOne.bddAbove_of_countable (countable_range B.r)) _)

theorem reach (B : Block) {a : OmegaOne} (ha : a < B.top) : ∃ i, a < B.r i :=
  exists_lt_of_lt_ciSup ha

theorem above (a : OmegaOne) : ∃ B : Block, a < B.top := by
  let r : ℕ → OmegaOne := Nat.rec (succ (max a (succ ⊥))) (fun _ t ↦ succ t)
  have hm : StrictMono r := strictMono_nat_of_lt_succ fun n ↦ lt_succ (r n)
  let B : Block := ⟨r, fun i ↦
    (lt_of_le_of_lt (le_max_right _ _) (lt_succ _)).trans_le (hm.monotone (Nat.zero_le i)), hm⟩
  exact ⟨B, (lt_of_le_of_lt (le_max_left _ _) (lt_succ _)).trans (B.below 0)⟩

/-- Labels rising to the top rank and eventually containing every mark. -/
theorem helpers (B : Block) :
    ∃ f : ℕ → Index, (∀ m, rank (f m).val = B.r m) ∧
      ∀ b : Index, SparseAt (range (fun m ↦ (f m).val)) b.val := by
  choose f hr he using fun m ↦ finite_admit (B.high m) m (finite_empty (α := Label))
    (by simp)
  refine ⟨f, hr, sparse_marks fun i ↦ ?_⟩
  apply ((finite_Iic i).image (fun m ↦ (f m).val)).subset
  rintro _ ⟨⟨m, rfl⟩, h⟩
  refine ⟨m, mem_Iic.mpr (le_of_not_gt fun hi ↦ h ?_), rfl⟩
  rw [he]
  exact Or.inl (mem_image_of_mem mark (mem_Iio.mpr hi))

end Block

end Ranked

end TopologyByExample.IdealPoint
