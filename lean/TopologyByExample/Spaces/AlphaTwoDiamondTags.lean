/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondCylinder

/-!
# Row and column tags at countable stages

The initial countably many tags are always active. Each countable
ordinal activates one additional row and countably many more columns.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The coordinates reserved for stage a. -/
def fresh (a : I) (i : ℕ) : J := .inr (a,i)

/-- The covering request made by the newly appended columns. -/
def avoid (a : I) (i : ℕ) : Cyl := vanishing (fresh a i)

/-- Rows present before a stage. -/
def oldR (a : I) : Set R := range Sum.inl ∪ Sum.inr '' Iio a

/-- Columns present before a stage. -/
def oldJ (a : I) : Set J := range Sum.inl ∪ ⋃ b ∈ Iio a, range (fresh b)

/-- Rows present after a stage. -/
def throughR (a : I) := insert (.inr a) (oldR a)

/-- Columns present after a stage. -/
def throughJ (a : I) := oldJ a ∪ range (fresh a)

theorem countable_oldR (a : I) : (oldR a).Countable :=
  (countable_range _).union ((to_countable (Iio a)).image _)

theorem countable_oldJ (a : I) : (oldJ a).Countable :=
  (countable_range _).union ((to_countable (Iio a)).biUnion fun _ _ ↦ countable_range _)

theorem oldR_mono : Monotone oldR :=
  fun _ _ h ↦ union_subset_union_right _ (image_mono (Iio_subset_Iio h))

theorem oldJ_mono : Monotone oldJ :=
  fun _ _ h ↦ union_subset_union_right _ (biUnion_subset_biUnion_left (Iio_subset_Iio h))

theorem row_before {b a : I} (h : b < a) : throughR b ⊆ oldR a :=
  insert_subset (.inr ⟨b,h,rfl⟩) (oldR_mono h.le)

theorem col_before {b a : I} (h : b < a) : throughJ b ⊆ oldJ a :=
  union_subset (oldJ_mono h.le) (fun _ hj ↦ .inr (mem_iUnion₂.mpr ⟨b,h,hj⟩))

theorem newR (a : I) : .inr a ∉ oldR a := by
  simp [oldR]

theorem newJ (a : I) (i : ℕ) : fresh a i ∉ oldJ a := by
  simp [oldJ, fresh]

theorem beforeR_limit (a : I) (b : I) (h : b < a) (hl : Order.IsSuccLimit a) :
    ∀ r ∈ oldR a, ∃ c < a, r ∈ oldR c := by
  let := SuccOrder.ofLinearWellFoundedLT I
  rintro r (hr | ⟨t,ht,rfl⟩)
  · exact ⟨b,h,.inl hr⟩
  · exact ⟨_,hl.succ_lt ht,.inr ⟨t,Order.lt_succ t,rfl⟩⟩

theorem beforeJ_limit (a : I) (b : I) (h : b < a) (hl : Order.IsSuccLimit a) :
    ∀ j ∈ oldJ a, ∃ c < a, j ∈ oldJ c := by
  let := SuccOrder.ofLinearWellFoundedLT I
  rintro j (hj | hj)
  · exact ⟨b,h,.inl hj⟩
  · obtain ⟨t,ht,hj⟩ := mem_iUnion₂.mp hj
    exact ⟨_,hl.succ_lt ht,.inr (mem_iUnion₂.mpr ⟨t,Order.lt_succ t,hj⟩)⟩

end TopologyByExample.Alpha.DiamondGroup
