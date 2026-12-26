/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalFactor

/-!
# A dense ordinary interval

Choose the central interior labels, retaining the unique inward labels
at the ends. This gives a continuous section of the level map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- The projection from a block of length one to the usual unit interval. -/
def level (p : Space) : I := ⟨coord p.val, coord_mem zero_lt_one p.property⟩

/-- Continuity of the level. -/
theorem continuous_level : Continuous level :=
  (continuous_coord.comp continuous_subtypeVal).subtype_mk _

/-- Choose the ordinary point at an interior level and the unique inward
point at either endpoint. -/
def center (x : I) : Space :=
  if h : (x : ℝ) = 0 then ⟨right 0, Or.inr (Or.inl rfl)⟩
  else if k : (x : ℝ) = 1 then ⟨left 1, Or.inr (Or.inr rfl)⟩
  else ⟨ordinary x, Or.inl ⟨lt_of_le_of_ne x.property.1 (Ne.symm h),
    lt_of_le_of_ne x.property.2 k⟩⟩

theorem center_inner {x : I} (h : (x : ℝ) ∈ Ioo (0 : ℝ) 1) :
    (center x).val = ordinary x := by
  simp [center, h.1.ne', h.2.ne]

theorem level_center (x : I) : level (center x) = x := by
  apply Subtype.ext
  unfold center
  split_ifs with h k
  · exact h.symm
  · exact k.symm
  rfl

/-- The chosen labels form an embedded ordinary closed interval. -/
theorem embedding_center : IsEmbedding center := by
  apply Function.LeftInverse.isEmbedding level_center continuous_level
  apply continuous_iff_continuousAt.mpr
  intro x
  apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
  apply tendsto_point.mpr
  constructor
  · have he (y : I) : coord (center y).val = y := congrArg Subtype.val (level_center y)
    rw [show coord ∘ (Subtype.val ∘ center) = (Subtype.val : I → ℝ) from funext he]
    change Tendsto _ _ (𝓝 (coord (center x).val))
    rw [he]
    exact continuous_subtypeVal.tendsto _
  apply Eventually.of_forall
  intro y
  change (center y).val ∈ sector (center x).val
  by_cases h : (x : ℝ) = 0
  · simp only [center, h, ↓reduceDIte]
    exact mem_right_sector zero_lt_one (center y).property
  by_cases k : (x : ℝ) = 1
  · have he : (center x).val = left 1 := by simp [center, k]
    rw [he]
    exact mem_left_sector zero_lt_one (center y).property
  by_cases e : y = x
  · subst y
    exact mem_sector _
  rw [center_inner ⟨lt_of_le_of_ne x.property.1 (Ne.symm h), lt_of_le_of_ne x.property.2 k⟩]
  exact Or.inr fun he ↦ e ((level_center y).symm.trans (Subtype.ext he))

/-- The image of the section is dense. -/
theorem dense_center : DenseRange center := by
  change Dense (range center)
  rw [dense_iff_inter_open]
  intro U hu hn
  have ho := (isOpen_segment zero_lt_one).isOpenEmbedding_subtypeVal.isOpenMap _ hu
  obtain ⟨a, b, hab, hs⟩ := contains_interval ho (hn.image _)
  obtain ⟨t, hat, htb⟩ := exists_between hab
  obtain ⟨p, hp, he⟩ := hs (show ordinary t ∈ coord ⁻¹' Ioo a b from ⟨hat, htb⟩)
  have hm := p.property
  rw [he] at hm
  rcases hm with h | h | h
  · exact ⟨p, hp, ⟨t, h.1.le, h.2.le⟩, Subtype.ext
      ((center_inner (x := ⟨t, h.1.le, h.2.le⟩) h).trans he.symm)⟩
  · cases h
  cases h

end TopologyByExample.DirectionalInterval
