/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRanks

/-!
# A column accumulating only at its limit rank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

namespace Block

/-- A column over a block of ranks. The last field records convergence
of the codes against each coordinate. -/
structure Column (B : Block) (n : ℕ) where
  /-- The labels in increasing order of rank. -/
  row : ℕ → Index
  /-- The point whose code is the limit. -/
  limit : Index
  /-- Rank of each approximant. -/
  ranks : ∀ i, rank (row i).val = B.r i
  /-- Rank of the limiting label. -/
  height : rank limit.val = B.top
  /-- The initial marked children shared by the column. -/
  common : ∀ i, initial n ⊆ supp (row i).val
  /-- The entire column belongs to the ideal. -/
  small : family.Small (range row)
  /-- The codes agree eventually with the limiting code. -/
  converge : ∀ d, ∀ᶠ i in atTop, code (row i).val d = code limit.val d

/-- The row has a small range because for any earlier label
there is one missing child of high enough rank. -/
theorem small_tail {B : Block} {f x : ℕ → Index}
    (hf : ∀ m, rank (f m).val = B.r m) (hx : ∀ m, rank (x m).val = B.r m)
    (ht : ∀ i j, i < j → (f i).val ∈ supp (x j).val) :
    family.Small (range x) := by
  let S := range fun m ↦ (x m).val
  have hd : ∀ d ∈ S, rank d < B.top ∧ RankedIdeal.Valid d := by
    rintro _ ⟨m, rfl⟩
    exact ⟨(hx m).trans_lt (B.below m), (x m).property⟩
  have hs (b : Index) (hb : rank b.val < B.top) : SparseAt S b.val := by
    obtain ⟨i, hi⟩ := B.reach hb
    have hmiss : (f i).val ∉ supp b.val := fun h ↦
      (hi.trans_eq (hf i).symm).not_ge
        (((RankedIdeal.valid_iff _).mp b.property).1 _ h).1.le
    refine sparse_test hmiss (((finite_Iic i).image fun m ↦ (x m).val).subset ?_)
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, mem_Iic.mpr (le_of_not_gt fun hij ↦ hj (ht i j hij)), rfl⟩
  obtain ⟨a, _, ha⟩ := admit_at (countable_range _) hd hs
  refine ⟨a.val, a.property, ?_⟩
  rintro _ ⟨i, rfl⟩
  rw [ha]
  exact mem_range_self _

end Block

end Ranked

end TopologyByExample.IdealPoint
