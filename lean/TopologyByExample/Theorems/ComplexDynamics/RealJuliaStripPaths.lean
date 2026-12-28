/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripTopology
public import TopologyByExample.Theorems.CylinderPaths

/-!
# Which points on the strip obstruct paths?

The top edge, a Cantor set over the left endpoint, can be
recognised from the topology alone. Its points are exactly those
whose removal leaves the strip path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.RealJuliaStrip

variable {L : ℝ}

/-- Removing a point preserves path connectedness exactly over the
left endpoint of the parameter interval. -/
theorem isPathConnected_compl_iff (hL : 0 < L) (p : realJuliaStrip L) :
    IsPathConnected ({p}ᶜ : Set (realJuliaStrip L)) ↔ p.val.1 = -2 - L := by
  have ht : (cylinderBase (coordinates hL)).Nontrivial := by
    rw [← nontrivial_coe_sort]
    have : Nontrivial (Icc (-2 : ℝ) 2) :=
      nontrivial_coe_sort.mpr ⟨-2, by norm_num, 2, by norm_num, by norm_num⟩
    exact (baseHomeomorph hL).injective.nontrivial
  have hb : IsPathConnected (cylinderBase (coordinates hL)) := by
    have : ContractibleSpace (cylinderBase (coordinates hL)) :=
      (isMappingCylinder hL).contractibleSpace_iff.mp (contractibleSpace hL)
    exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  obtain ⟨⟨t, s⟩, rfl⟩ := surjective_coordinates hL p
  rw [(isMappingCylinder hL).isPathConnected_compl_iff hb ht,
    (isMappingCylinder hL).height_eq]
  change t = 1 ↔ -2 - L * t.val = -2 - L
  constructor
  · rintro rfl
    simp
  · intro h
    exact Subtype.ext (mul_left_cancel₀ hL.ne' ((sub_right_injective h).trans (mul_one L).symm))

end TopologyByExample.RealJuliaStrip
