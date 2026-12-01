/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinOpenPartitions

/-!
# Refinement through the countable ordinals

Intersect all earlier cells and then apply the local disjoint refinement. The
intersection is open because every proper initial segment of `ω₁` is countable.
At each point, the coordinate suprema eventually attain all their minima; a
subsequent cell cannot still meet two family members, since that would force a
strict decrease in an already-minimal ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

instance (a : Index 0) : Countable (Iio a) := by
  apply Cardinal.mk_le_aleph0_iff.1
  apply Cardinal.lt_aleph_one_iff.1
  simpa using cardinal_initial_lt a

variable {ι : Type*} (H : ι → Set Space) (hH : IsDiscreteFamily H)

/-- Disjoint open refinements indexed by the countable ordinals. -/
def partitionSequence : Index 0 → OpenPartition (⋃ i, H i) :=
  wellFounded_lt.fix fun a prev ↦ refinePartition H hH
    (commonPartition (fun b : Iio a ↦ prev b.val b.property))

/-- The defining recursion equation for the partitions. -/
theorem partitionSequence_eq (a : Index 0) :
    partitionSequence H hH a = refinePartition H hH
      (commonPartition (fun b : Iio a ↦ partitionSequence H hH b.val)) := by
  rw [partitionSequence, WellFounded.fix_eq]

/-- A later cell lies inside every earlier cell selected by the same point. -/
theorem partitionSequence_subset {a b : Index 0} (hba : b < a) (x : ↥(⋃ i, H i)) :
    (partitionSequence H hH a).cell x ⊆ (partitionSequence H hH b).cell x := by
  rw [partitionSequence_eq H hH a]
  exact (refinePartition_subset H hH
    (commonPartition (fun c : Iio a ↦ partitionSequence H hH c.val)) x).trans
    (commonPartition_subset (fun c : Iio a ↦ partitionSequence H hH c.val) x ⟨b, hba⟩)

/-- If a later cell is bad, some coordinate supremum has strictly decreased
relative to every earlier cell selected by the same point. -/
theorem partitionSequence_progress {a b : Index 0} (hba : b < a) (x : ↥(⋃ i, H i))
    (hbad : ¬GoodCell H ((partitionSequence H hH a).cell x)) :
    ∃ k, upper ((partitionSequence H hH a).cell x) k <
      upper ((partitionSequence H hH b).cell x) k := by
  rw [partitionSequence_eq H hH a] at hbad ⊢
  obtain ⟨k, hk⟩ := refinePartition_progress H hH
    (commonPartition (fun c : Iio a ↦ partitionSequence H hH c.val)) x hbad
  exact ⟨k, hk.trans_le (upper_mono
    (commonPartition_subset (fun c : Iio a ↦ partitionSequence H hH c.val) x ⟨b, hba⟩) k)⟩

/-- Every point eventually belongs to a cell meeting at most one family member. -/
theorem exists_good_partition_cell (x : ↥(⋃ i, H i)) :
    ∃ a : Index 0, GoodCell H ((partitionSequence H hH a).cell x) := by
  classical
  let rank : Index 0 → ℕ → Ordinal.{0} := fun a k ↦
    ordinal (upper ((partitionSequence H hH a).cell x) k)
  have minima (k : ℕ) : ∃ a : Index 0, ∀ b, rank a k ≤ rank b k := by
    obtain ⟨v, ⟨a, rfl⟩, hmin⟩ := wellFounded_lt.has_min
      (range (fun a ↦ rank a k)) (range_nonempty _)
    exact ⟨a, fun b ↦ le_of_not_gt (hmin _ (mem_range_self b))⟩
  choose a ha using minima
  obtain ⟨b, hb⟩ := exists_index_above (n := 0) (by simp) a
  obtain ⟨c, hbc⟩ := exists_gt b
  refine ⟨c, ?_⟩
  by_contra hbad
  obtain ⟨k, hk⟩ := partitionSequence_progress H hH hbc x hbad
  have hba : rank b k ≤ rank (a k) k := ordinal_le_ordinal.2
    (upper_mono (partitionSequence_subset H hH (hb k) x) k)
  have hmin : rank b k ≤ rank c k := hba.trans (ha k c)
  exact (ordinal_lt_ordinal.2 hk).not_ge hmin

/-- A cell at a later stage either lies inside an earlier selected cell or is
disjoint from it, even when selected by different points. -/
theorem partitionSequence_subset_or_disjoint {a b : Index 0} (hab : a ≤ b)
    (x y : ↥(⋃ i, H i)) :
    (partitionSequence H hH b).cell y ⊆ (partitionSequence H hH a).cell x ∨
      Disjoint ((partitionSequence H hH a).cell x) ((partitionSequence H hH b).cell y) := by
  have hsub : (partitionSequence H hH b).cell y ⊆ (partitionSequence H hH a).cell y := by
    rcases lt_or_eq_of_le hab with hlt | rfl
    · exact partitionSequence_subset H hH hlt y
    · exact subset_rfl
  rcases (partitionSequence H hH a).eq_or_disjoint x y with he | hd
  · exact Or.inl (he.symm ▸ hsub)
  · exact Or.inr (hd.mono_right hsub)

end TopologyByExample.RudinDowker
