/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Surface
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.TotalFree
public import TopologyByExample.Spaces.Trifold.Cover
public import TopologyByExample.Spaces.ReflectedPower.Homology

/-!
# Integral homology of the triple quotient

Untwisted base homology is torsion-free by the two-plane
calculation. With coefficients in the first homology of the
fibre we have saturation in each degree. The total complex
therefore has torsion-free homology in all degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature TriangleGroups.Dual.Twisted

attribute [local instance] Signature.infinite

theorem torsion_free : TorsionFreeHomologySpace Space := by
  have := Reflected.base_path
  have := Reflected.base_aspherical
  have := pathConnected
  have := aspherical
  obtain ⟨x⟩ := Reflected.base_path.nonempty
  obtain ⟨y⟩ := nonempty
  obtain ⟨e⟩ := LabelCover.group_of_cover Reflected.base_cover PairedPlanes.contractible x
  exact torsion_free_total row surface_monodromy no_corner finite_row x e y (fundamentalGroup y)
    Reflected.base_homology.torsionFree surface_saturated

assert_standard_axioms torsion_free

end TopologyByExample.TriangleGroups.Trifold
