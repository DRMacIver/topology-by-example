/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SparseTwin034
import TopologyByExample.Spaces.CWSuspendedPlane

/-!
# Finite orbit sets on suspensions

Homeomorphisms of the base and of the interval act on the suspension.
The image of a product of finite sets meeting every orbit in the two
factors therefore meets every orbit in the suspension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.IndependentProjection

open CWSuspension

/-- The suspension of a compact Hausdorff space with finitely many homeomorphism
orbits also has finitely many homeomorphism orbits. -/
theorem suspension_finitelyManyOrbits {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [h : FinitelyManyOrbitsSpace X] : FinitelyManyOrbitsSpace (CWSuspension X) := by
  obtain ⟨S, hs, hx⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨T, ht, hi⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    HomeoGroups.unitInterval_finitelyManyOrbits
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨q '' (S ×ˢ T), (hs.prod ht).image _, fun z ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := onto z
  obtain ⟨a, ha, e, he⟩ := hx x
  obtain ⟨b, hb, f, hf⟩ := hi t
  refine ⟨q (a, b), mem_image_of_mem _ ⟨ha, hb⟩, action e f, ?_⟩
  change move e f (q (a, b)) = q (x, t)
  rw [move_q, he, hf]

end TopologyByExample.IndependentProjection
