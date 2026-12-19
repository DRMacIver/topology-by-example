/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UnitPseudocircle
public import TopologyByExample.Spaces.LeafBundle001
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A connected H-space whose fundamental groups need not be abelian or torsion-free

The presentation complex with a five-sheeted covering supplies noncommuting
loop classes and a nonidentity element of finite order. The space with tips
and a unit retains them and has the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.UnitPresentation

/-- The common vertex of the two target petals in the presentation complex. -/
noncomputable abbrev vertex : Presentation.Five.Space :=
  Presentation.MapCone.incl Presentation.Five.attaching Presentation.Five.o

/-- The presentation complex with tips over the common vertex, and a unit. -/
abbrev Space := UnitTips.Space vertex

/-- The central complex is Hausdorff and hence T₁, giving a fixed point for every self-map. -/
theorem fixedPoint : FixedPointProperty Space := by
  have := Presentation.Five.cw.t2
  exact UnitTips.fixedPoint

/-- The fixed-point property implies connectedness. -/
theorem connected : PreconnectedSpace Space := by
  have := fixedPoint
  exact PolishSpaces.fixedPointProperty_preconnected

/-- The added unit is isolated in path images. -/
theorem not_pathConnected : ¬PathPreconnectedSpace Space := UnitTips.not_pathConnected

/-- Multiplication is strictly unital. -/
theorem hSpace : AdmitsHSpaceStructure Space := by
  have := Presentation.Five.cw.t2
  exact UnitTips.hSpace isClosed_singleton

/-- The noncommuting loop classes stay noncommuting under the central inclusion. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space :=
  fun h ↦ Presentation.Five.not_abelian (UnitTips.abelian_of_unitTips h)

/-- The central copy supplies torsion in a fundamental group. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun h ↦ FivePresentation.not_torsionFree (UnitTips.torsionFree_of_unitTips h)

end TopologyByExample.UnitPresentation
