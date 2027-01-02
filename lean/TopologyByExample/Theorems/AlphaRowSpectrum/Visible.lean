/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Intersections
public import TopologyByExample.Theorems.AlphaTriple.Raw
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The visible rows and their simultaneous profile

Group the standard rows using the maximum of a coded pair.
Bound the large sections by the expansion of the first two
ideals. Bound the infinite sections by the expansion of the
third and second properties, in that order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix Triple Timing

/-- The visible rows use all labels from their respective finite groups. -/
def visible (i : ℕ) : Set D := block row (part i)

theorem mem_visible {a : D} {i : ℕ} : a ∈ visible i ↔ group a.1 = i := by
  constructor
  · intro h
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp h
    rw [show a.1 = j from hm]
    exact hj
  exact fun h ↦ mem_iUnion₂.mpr ⟨a.1, h, rfl⟩

theorem visible_block (L : Set ℕ) : block visible L = block row (group ⁻¹' L) := by
  ext a
  constructor
  · intro h
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨a.1, show group a.1 ∈ L by rwa [mem_visible.mp hm], rfl⟩
  intro h
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨group i, hi, mem_visible.mpr (congrArg group hm)⟩

theorem visible_disjoint : Pairwise (Disjoint on visible) := fun _ _ h ↦
  disjoint_left.mpr fun _ ha hb ↦ h ((mem_visible.mp ha).symm.trans (mem_visible.mp hb))

theorem visible_rows (tests : Set (Set D)) (ht : ∀ i, Avoids tests (row i)) :
    Rows (Raw.origin tests) visible := by
  refine fun i ↦ ⟨to_countable _, (Raw.rows tests ht (primary i)).2.1.mono (row_subset ?_),
    (Raw.rows tests ht).finite_union (finite_part i)⟩
  exact group_primary i

theorem visible_base {tests : Set (Set D)} (h : BaseOne (Raw.origin tests) row) :
    BaseOne (Raw.origin tests) visible := by
  intro t ht hf
  exact h t ht fun n i ↦ (hf n (group i)).subset
    (inter_subset_inter (row_subset (show i ∈ part (group i) from rfl)) Subset.rfl)

variable {W : Kind → Set (Set ℕ)}

/-- The expanded bound on large sections. -/
def firstBound (W : Kind → Set (Set ℕ)) := expand (W .one) (W .half)

/-- The expanded bound on infinite sections. -/
def secondBound (W : Kind → Set (Set ℕ)) := expand (W .three) (W .two)

theorem bounds (hw : Laws W) : Nested (firstBound W) (secondBound W) univ :=
  ⟨weak_expand (hw.ideal _) (hw.ideal _), weak_expand (hw.ideal _) (hw.ideal _), full,
    expand_mono (hw.nested _ _ (by decide)) (hw.nested _ _ (by decide)), subset_univ _⟩

theorem firstBound_iff (hw : Laws W) (L : Set ℕ) :
    group ⁻¹' L ∈ firstBound W ↔ L ∈ W .one :=
  (expand_iff (hw.ideal _)).trans
    ⟨And.left, fun h ↦ ⟨h, hw.nested .one .half (by decide) h⟩⟩

theorem secondBound_iff (hw : Laws W) (L : Set ℕ) :
    group ⁻¹' L ∈ secondBound W ↔ L ∈ W .two :=
  (expand_iff (hw.ideal _)).trans
    ⟨And.right, fun h ↦ ⟨hw.nested .two .three (by decide) h, h⟩⟩

/-- The expanded bounds represent the prescribed first four ideals on
all unions of whole groups. -/
theorem requires_iff (hw : Laws W) (L : Set ℕ) (k : Kind) :
    Requires (firstBound W) (secondBound W) (group ⁻¹' L) k ↔ k = .four ∨ L ∈ W k := by
  cases k
  · exact (firstBound_iff hw L).trans (or_iff_right (by simp)).symm
  · refine ⟨fun h ↦ .inr (of_subunions_expand (hw.ideal _) (hw.ideal _) h.2), ?_⟩
    rintro (h | h)
    · contradiction
    exact ⟨(secondBound_iff hw L).mpr (hw.nested .half .two (by decide) h),
      subunions_expand (hw.ideal _) h (hw.subunions L h)⟩
  · exact (secondBound_iff hw L).trans (or_iff_right (by simp)).symm
  · exact ⟨fun h ↦ .inr (of_tall_expand hw.third h),
      fun h ↦ tall_expand (hw.ideal _) (hw.ideal _) (h.resolve_left (by simp))⟩
  exact ⟨fun _ ↦ .inl rfl, fun _ ↦ trivial⟩

end TopologyByExample.Alpha.RowSpectrum
