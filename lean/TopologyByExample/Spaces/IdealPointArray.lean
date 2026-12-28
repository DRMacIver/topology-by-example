/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointAvoid

/-!
# The two-dimensional finite ideal inside the ranked ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- A countable array of small rows. The entire array is positive,
while every set meeting each row in a finite subset is small. -/
structure ThinRows where
  /-- The rows, viewed as sets of labels. -/
  rows : ℕ → Set Index
  /-- Each whole row is small. -/
  small : ∀ n, family.Small (rows n)
  /-- The union is positive. -/
  positive : ¬family.Small (⋃ n, rows n)
  /-- Sets meeting each row only finitely often are small. -/
  thin : ∀ A, A ⊆ ⋃ n, rows n → (∀ n, (A ∩ rows n).Finite) → family.Small A

/-- The trace on the columns witnesses the failure of sequentiality
of the corresponding one-point space. -/
theorem thin_rows : Nonempty ThinRows := by
  choose next hn using Block.above
  let B : ℕ → Block := Nat.rec (next ⊥) (fun _ b ↦ next b.top)
  have hi : StrictMono (fun i ↦ (B i).top) :=
    strictMono_nat_of_lt_succ fun i ↦ hn (B i).top
  let C (i : ℕ) := ((B i).column i).some
  let S (i : ℕ) := range (C i).row
  refine ⟨S, fun i ↦ (C i).small, ?_, ?_⟩
  · rintro ⟨a, ha, he⟩
    obtain ⟨H, hf, hg, hc⟩ := RankedIdeal.rules.pieces ha
    have hu := (hf.image Piece.bound).preimage hi.injective.injOn
    obtain ⟨i, h⟩ := hu.exists_notMem
    obtain ⟨m, hm⟩ := (C i).escapes_finite hf hg fun p hp h' ↦
      h ⟨p, hp, h'.symm⟩
    obtain ⟨p, hp, h'⟩ := hc _ (he _ (mem_iUnion.mpr ⟨i, mem_range_self m⟩))
    exact hm p hp h'
  intro A ha hA
  refine small_of_sparse ((countable_iUnion (fun i ↦ countable_range (C i).row)).mono ha)
    (sparse_marks fun j ↦ ?_)
  have hf := (finite_Iic j).biUnion fun i _ ↦ hA i
  apply (hf.image Subtype.val).subset
  rintro _ ⟨⟨d, hd, rfl⟩, h⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ha hd)
  refine ⟨d, mem_iUnion₂.mpr ⟨i, ?_, hd, hi⟩, rfl⟩
  obtain ⟨m, rfl⟩ := hi
  exact mem_Iic.mpr (le_of_not_gt fun hj ↦
    h ((C i).common m (mem_image_of_mem mark (mem_Iio.mpr hj))))

end Ranked

end TopologyByExample.IdealPoint
