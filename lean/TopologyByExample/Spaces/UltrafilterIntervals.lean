/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Intervals with ultrafilter endpoints

At each real coordinate attach a left and a right copy of the space of free
ultrafilters. An interval takes only the inward copies at its endpoints.
A free ultrafilter sees overlapping intervals approaching its coordinate
from the indicated side. Consecutive intervals overlap, while intervals
whose indices differ by at least three have disjoint closures in the line.

The two ways of approaching an endpoint are related to the twins of
Clontz and Williams, *Separation axioms among US*, Example 4.5.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.UltrafilterIntervals

open StoneCechRemainder

/-- A real point or an ultrafilter point over a real coordinate.
The Boolean `true` indicates the side to the right. -/
inductive Space
  /-- A point of the ordinary line. -/
  | line : ℝ → Space
  /-- An ultrafilter point over a coordinate and on a specified side. -/
  | tip : ℝ → Bool → StoneCechRemainder → Space

open Space

/-- Projection to the real line. -/
def coord : Space → ℝ
  | line x => x
  | tip x _ _ => x

/-- An interval takes all points in its interior and the inward fibres at its endpoints. -/
def segment (a b : ℝ) : Set Space :=
  coord ⁻¹' Ioo a b ∪ (range (tip a true) ∪ range (tip b false))

/-- A basic neighbourhood of a point of the line omits the two added fibres over it. -/
def ordinary (x a b : ℝ) : Set Space :=
  insert (line x) {y ∈ segment a b | coord y ≠ x}

/-- The scales of the intervals used at the ultrafilter points. -/
def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- Left endpoint of an interval on the chosen side. -/
def lo (x : ℝ) (s : Bool) (n : ℕ) : ℝ :=
  if s then x + radius (n + 2) else x - radius n

/-- Right endpoint of an interval on the chosen side. -/
def hi (x : ℝ) (s : Bool) (n : ℕ) : ℝ :=
  if s then x + radius n else x - radius (n + 2)

/-- The overlapping intervals on one side of a coordinate. -/
def band (x : ℝ) (s : Bool) (n : ℕ) : Set Space := segment (lo x s n) (hi x s n)

/-- A basic neighbourhood of an ultrafilter point. -/
def patch (x : ℝ) (s : Bool) (A : Set ℕ) : Set Space :=
  tip x s '' basicSet A ∪ ⋃ n ∈ A, band x s n

variable {x a b c d : ℝ} {s : Bool} {p : StoneCechRemainder} {n : ℕ} {y : Space}

@[simp] theorem line_mem_segment : line x ∈ segment a b ↔ a < x ∧ x < b := by
  simp [segment, coord]

@[simp] theorem tip_mem_segment :
    tip x s p ∈ segment a b ↔ a < x ∧ x < b ∨ x = a ∧ s = true ∨ x = b ∧ s = false := by
  simp [segment, coord, eq_comm]

/-- The coordinate lies in the ordinary closed interval. -/
theorem coord_mem (hab : a < b) (h : y ∈ segment a b) : coord y ∈ Icc a b := by
  rcases h with h | (⟨p, rfl⟩ | ⟨p, rfl⟩)
  · exact Ioo_subset_Icc_self h
  · exact ⟨le_rfl, hab.le⟩
  exact ⟨hab.le, le_rfl⟩

/-- Narrowing an interval preserves inclusion of its inward endpoint fibres. -/
theorem segment_mono (ha : a ≤ c) (hb : d ≤ b) (hcd : c < d) : segment c d ⊆ segment a b := by
  rintro y (h | (⟨p, rfl⟩ | ⟨p, rfl⟩))
  · exact Or.inl (Ioo_subset_Ioo ha hb h)
  · rw [tip_mem_segment]
    rcases ha.eq_or_lt with rfl | h
    · exact .inr (.inl ⟨rfl, rfl⟩)
    exact .inl ⟨h, hcd.trans_le hb⟩
  rw [tip_mem_segment]
  rcases hb.eq_or_lt with rfl | h
  · exact .inr (.inr ⟨rfl, rfl⟩)
  exact .inl ⟨ha.trans_lt hcd, h⟩

private theorem ordinary_mono (ha : a ≤ c) (hb : d ≤ b) (hcd : c < d) :
    ordinary x c d ⊆ ordinary x a b :=
  insert_subset_insert fun _ h ↦ ⟨segment_mono ha hb hcd h.1, h.2⟩

private theorem patch_mono {A B : Set ℕ} (ha : A ⊆ B) : patch x s A ⊆ patch x s B := by
  refine union_subset_union (image_mono fun p h ↦ mem_of_superset h ha) ?_
  exact iUnion₂_mono' fun n hn ↦ ⟨n, ha hn, Subset.rfl⟩

/-- The topology specified separately at the old and the added points. -/
instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ x, line x ∈ U → ∃ a < x, ∃ b > x, ordinary x a b ⊆ U) ∧
    (∀ x s p, tip x s p ∈ U → ∃ A ∈ p.val, patch x s A ⊆ U)
  isOpen_univ :=
    ⟨fun x _ ↦ ⟨x - 1, by linarith, x + 1, by linarith, subset_univ _⟩,
      fun _ _ _ _ ↦ ⟨univ, univ_mem, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro x h
      obtain ⟨a, ha, b, hb, hU⟩ := hu.1 _ h.1
      obtain ⟨c, hc, d, hd, hV⟩ := hv.1 _ h.2
      have hl := max_lt ha hc
      have hr := lt_min hb hd
      exact ⟨_, hl, _, hr, subset_inter
        ((ordinary_mono (le_max_left _ _) (min_le_left _ _) (hl.trans hr)).trans hU)
        ((ordinary_mono (le_max_right _ _) (min_le_right _ _) (hl.trans hr)).trans hV)⟩
    intro x s p h
    obtain ⟨A, ha, hU⟩ := hu.2 _ _ _ h.1
    obtain ⟨B, hb, hV⟩ := hv.2 _ _ _ h.2
    exact ⟨A ∩ B, inter_mem ha hb, subset_inter
      ((patch_mono inter_subset_left).trans hU) ((patch_mono inter_subset_right).trans hV)⟩
  isOpen_sUnion Us h := by
    constructor
    · rintro x ⟨U, hu, hx⟩
      obtain ⟨a, ha, b, hb, hU⟩ := (h U hu).1 _ hx
      exact ⟨a, ha, b, hb, hU.trans (subset_sUnion_of_mem hu)⟩
    rintro x s p ⟨U, hu, hx⟩
    obtain ⟨A, ha, hU⟩ := (h U hu).2 _ _ _ hx
    exact ⟨A, ha, hU.trans (subset_sUnion_of_mem hu)⟩

/-- The radii are positive. -/
theorem radius_pos (n : ℕ) : 0 < radius n :=
  one_div_pos.mpr (add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) zero_lt_one)

/-- The radii are strictly decreasing. -/
theorem radius_anti : StrictAnti radius := by
  intro i j h
  exact one_div_lt_one_div_of_lt (add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) zero_lt_one)
    (add_lt_add_left (Nat.cast_lt.mpr h) _)

/-- The radii tend to zero. -/
theorem radius_tendsto : Tendsto radius atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

/-- Each band has nonempty interior on the ordinary line. -/
theorem lo_lt_hi (x : ℝ) (s : Bool) (n : ℕ) : lo x s n < hi x s n := by
  have h := radius_anti (show n < n + 2 by omega)
  cases s <;> simp only [lo, hi, Bool.false_eq_true, ↓reduceIte] <;> linarith

/-- The coordinate in a band lies on the indicated side. -/
theorem coord_band (h : y ∈ band x s n) :
    radius (n + 2) ≤ (if s then coord y - x else x - coord y) ∧
      (if s then coord y - x else x - coord y) ≤ radius n := by
  obtain ⟨hl, hr⟩ := coord_mem (lo_lt_hi x s n) h
  cases s <;> simp only [lo, hi, Bool.false_eq_true, ↓reduceIte] at * <;> constructor <;> linarith

/-- No band meets its own limiting coordinate. -/
theorem coord_ne_of_mem_band (h : y ∈ band x s n) : coord y ≠ x := by
  intro he
  have ht := (radius_pos _).trans_le (coord_band h).1
  simp [he] at ht

/-- The basic neighbourhood meets its defining fibre in the prescribed clopen. -/
@[simp] theorem tip_mem_patch {A : Set ℕ} : tip x s p ∈ patch x s A ↔ A ∈ p.val := by
  constructor
  · rintro (⟨q, hq, h⟩ | h)
    · exact (Space.tip.inj h).2.2 ▸ hq
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp h
    exact (coord_ne_of_mem_band hn rfl).elim
  exact fun h ↦ Or.inl ⟨p, h, rfl⟩

/-- An open set containing a point of the line contains an ordinary neighbourhood. -/
theorem ordinary_subset {U : Set Space} (ho : IsOpen U) (hx : line x ∈ U) :
    ∃ a < x, ∃ b > x, ordinary x a b ⊆ U := ho.1 _ hx

/-- An open set containing an ultrafilter point contains a patch. -/
theorem patch_subset {U : Set Space} (ho : IsOpen U) (hx : tip x s p ∈ U) :
    ∃ A ∈ p.val, patch x s A ⊆ U := ho.2 _ _ _ hx

end TopologyByExample.UltrafilterIntervals
