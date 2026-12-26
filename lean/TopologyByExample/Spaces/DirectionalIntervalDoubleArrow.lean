/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalSegments
public import TopologyByExample.Spaces.DoubleArrow

/-!
# The double arrow as the directional labels

The standard projection agrees with the real level, and rays at a jump
are inverse images of sectors on the directional interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point DoubleArrow

/-- The lower and upper arrows are the left and right labels, respectively. -/
def splitLabel (p : DoubleArrow) : Point :=
  if (ofLex (p : I ×ₗ Bool)).2 then right (proj p) else left (proj p)

theorem split_lower (x : I) (hx : 0 < x) : splitLabel (lower x hx) = left x := rfl

theorem split_upper (x : I) (hx : x < 1) : splitLabel (upper x hx) = right x := rfl

/-- The usual double-arrow projection is recovered on the labels. -/
theorem coord_split (p : DoubleArrow) : coord (splitLabel p) = proj p := by
  induction p using DoubleArrow.induction <;> rfl

/-- Every label of the double arrow lies in the directional unit interval. -/
theorem mem_split (p : DoubleArrow) : splitLabel p ∈ segment 0 1 := by
  induction p using DoubleArrow.induction with
  | lower x hx =>
    rcases x.property.2.lt_or_eq with h | h
    · exact Or.inl ⟨hx, h⟩
    exact Or.inr (Or.inr (congrArg left h))
  | upper x hx =>
    rcases x.property.1.lt_or_eq with h | h
    · exact Or.inl ⟨h, hx⟩
    exact Or.inr (Or.inl (congrArg right h.symm))

variable {x : I}

private theorem below_upper {h : x < 1} (p : DoubleArrow) :
    p < upper x h ↔ splitLabel p ∈ sector (left x) := by
  induction p using DoubleArrow.induction with
  | lower y hy =>
    rw [lower_lt_upper, split_lower]
    change y ≤ x ↔ left (y : ℝ) = left x ∨ (y : ℝ) < x
    rw [left.injEq, Subtype.coe_inj, or_comm]
    exact le_iff_lt_or_eq
  | upper y hy =>
    rw [upper_lt_upper, split_upper]
    exact ⟨fun h ↦ Or.inr h, fun h ↦ h.resolve_left (by simp)⟩

private theorem above_lower {h : 0 < x} (p : DoubleArrow) :
    lower x h < p ↔ splitLabel p ∈ sector (right x) := by
  induction p using DoubleArrow.induction with
  | lower y hy =>
    rw [lower_lt_lower, split_lower]
    exact ⟨fun h ↦ Or.inr h, fun h ↦ h.resolve_left (by simp)⟩
  | upper y hy =>
    rw [lower_lt_upper, split_upper]
    change x ≤ y ↔ right (y : ℝ) = right x ∨ (x : ℝ) < y
    rw [right.injEq, Subtype.coe_inj, eq_comm (a := y), or_comm]
    exact le_iff_lt_or_eq

/-- The coordinate projection and the two inward sectors are continuous tests. -/
theorem continuous_split : Continuous splitLabel := by
  apply continuous_iff_continuousAt.mpr
  intro p
  apply tendsto_point.mpr
  constructor
  · rw [show coord ∘ splitLabel = (Subtype.val : I → ℝ) ∘ proj from funext coord_split,
      coord_split]
    exact (continuous_subtypeVal.comp continuous_proj).tendsto p
  induction p using DoubleArrow.induction with
  | lower x hx =>
    rcases unitInterval.le_one' (t := x) |>.lt_or_eq with h | h
    · exact (isOpen_Iio.eventually_mem
        (show lower x hx ∈ Iio (upper x h) from lower_lt_upper.mpr le_rfl)).mono
        fun q hq ↦ (below_upper q).mp hq
    subst x
    exact Eventually.of_forall fun q ↦ mem_left_sector zero_lt_one (mem_split q)
  | upper x hx =>
    rcases unitInterval.nonneg' (t := x) |>.lt_or_eq with h | h
    · exact (isOpen_Ioi.eventually_mem
        (show upper x hx ∈ Ioi (lower x h) from lower_lt_upper.mpr le_rfl)).mono
        fun q hq ↦ (above_lower q).mp hq
    subst x
    exact Eventually.of_forall fun q ↦ mem_right_sector zero_lt_one (mem_split q)

/-- The directional labels carry exactly the double-arrow topology. -/
theorem embedding_split : IsEmbedding splitLabel := by
  apply IsInducing.isEmbedding
  apply isInducing_iff_nhds.mpr
  intro p
  refine le_antisymm (map_le_iff_le_comap.mp (continuous_split.tendsto p)) ?_
  have ht : Tendsto splitLabel (comap splitLabel (𝓝 (splitLabel p))) (𝓝 (splitLabel p)) :=
    tendsto_comap
  have hc := (continuous_coord.tendsto _).comp ht
  rw [show coord ∘ splitLabel = (Subtype.val : I → ℝ) ∘ proj from funext coord_split,
    coord_split] at hc
  apply tendsto_id'.mp
  apply tendsto_order.mpr
  constructor
  · intro z hz
    induction z using DoubleArrow.induction with
    | lower x hx =>
      exact (ht.eventually ((isOpen_sector _).eventually_mem ((above_lower p).mp hz))).mono
        fun q hq ↦ (above_lower q).mpr hq
    | upper x hx =>
      have hxp : x < proj p := by induction p using DoubleArrow.induction <;> simpa using hz
      exact (hc.eventually (isOpen_Ioi.eventually_mem
        (show (proj p : ℝ) ∈ Ioi (x : ℝ) from hxp))).mono fun q hq ↦ lt_of_proj_lt hq
  intro z hz
  induction z using DoubleArrow.induction with
  | lower x hx =>
    have hpx : proj p < x := by induction p using DoubleArrow.induction <;> simpa using hz
    exact (hc.eventually (isOpen_Iio.eventually_mem
      (show (proj p : ℝ) ∈ Iio (x : ℝ) from hpx))).mono fun q hq ↦ lt_of_proj_lt hq
  | upper x hx =>
    exact (ht.eventually ((isOpen_sector _).eventually_mem ((below_upper p).mp hz))).mono
      fun q hq ↦ (below_upper q).mpr hq

/-- The embedding into the unit interval itself. -/
def arrow (p : DoubleArrow) : Space := ⟨splitLabel p, mem_split p⟩

/-- The restriction to the unit interval remains an embedding. -/
theorem embedding_arrow : IsEmbedding arrow :=
  (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp embedding_split

/-- The image consists precisely of the two types of one-sided labels. -/
theorem range_arrow : range arrow = {p : Space | p.val ≠ ordinary (coord p.val)} := by
  ext p
  constructor
  · rintro ⟨q, rfl⟩
    induction q using DoubleArrow.induction <;> simp [arrow, split_lower, split_upper]
  rintro h
  obtain ⟨p, hp⟩ := p
  change p ≠ ordinary (coord p) at h
  obtain ⟨hl, hu⟩ := coord_mem zero_lt_one hp
  cases p with
  | left t =>
    have ht : 0 < t := (mem_right_sector zero_lt_one hp).resolve_left (by simp)
    exact ⟨lower ⟨t, hl, hu⟩ ht, rfl⟩
  | right t =>
    have ht : t < 1 := (mem_left_sector zero_lt_one hp).resolve_left (by simp)
    exact ⟨upper ⟨t, hl, hu⟩ ht, rfl⟩
  | ordinary _ => exact (h rfl).elim

end TopologyByExample.DirectionalInterval
