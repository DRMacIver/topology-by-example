/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalSegments
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Compactness of the basic segments

A projected ultrafilter has a real limit in a closed interval.
When its original points avoid the limiting coordinate, the
ordinary point or the inward label at the limit suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- Each real coordinate supports at most three points. -/
theorem finite_fibre (t : ℝ) : (coord ⁻¹' {t}).Finite := by
  refine (show ({left t, ordinary t, right t} : Set Point).Finite from by simp).subset ?_
  rintro (x | x | x) h <;> change x = t at h <;> subst x <;> simp

/-- Each block is compact, regardless of the extra labels in its interior. -/
theorem Block.isCompact (B : Block) : IsCompact B.carrier := by
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro u hu
  have hi : Icc B.a B.b ∈ u.map coord := Ultrafilter.mem_map.mpr
    (mem_of_superset hu fun _ hp ↦ coord_mem B.lt (B.sub hp))
  obtain ⟨x, ⟨ha, hb⟩, ht⟩ := isCompact_Icc.ultrafilter_le_nhds' _ hi
  change Tendsto coord u (𝓝 x) at ht
  by_cases hx : coord ⁻¹' {x} ∈ u
  · obtain ⟨p, ⟨hp, _⟩, ht⟩ := ((finite_fibre x).inter_of_right B.carrier).isCompact
      |>.ultrafilter_le_nhds' u (inter_mem hu hx)
    exact ⟨p, hp, ht⟩
  have hn : ∀ᶠ y in u, coord y ≠ x := u.compl_mem_iff_notMem.mpr hx
  rcases ha.eq_or_lt with rfl | ha
  · refine ⟨right B.a, B.start, tendsto_id'.mp ?_⟩
    refine tendsto_point.mpr ⟨ht, ?_⟩
    exact (show ∀ᶠ p in u, p ∈ B.carrier from hu).mono fun _ hp ↦
      mem_right_sector B.lt (B.sub hp)
  rcases hb.eq_or_lt with rfl | hb
  · refine ⟨left B.b, B.finish, tendsto_id'.mp ?_⟩
    refine tendsto_point.mpr ⟨ht, ?_⟩
    exact (show ∀ᶠ p in u, p ∈ B.carrier from hu).mono fun _ hp ↦
      mem_left_sector B.lt (B.sub hp)
  exact ⟨ordinary x, B.inner _ ⟨ha, hb⟩, tendsto_id'.mp
    (tendsto_point.mpr ⟨ht, hn.mono fun _ h ↦ Or.inr h⟩)⟩

instance : PrespectralSpace Point where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    intro p U hp hu
    obtain ⟨B, hb, hs⟩ := Block.refine_open hu hp
    exact ⟨_, ⟨B.isOpen, B.isCompact⟩, hb, hs⟩

instance : CompactSpace Space := isCompact_iff_compactSpace.mp Block.unit.isCompact

instance : PrespectralSpace Space :=
  (isOpen_segment (a := 0) (b := 1) zero_lt_one).isOpenEmbedding_subtypeVal.prespectralSpace

end TopologyByExample.DirectionalInterval
