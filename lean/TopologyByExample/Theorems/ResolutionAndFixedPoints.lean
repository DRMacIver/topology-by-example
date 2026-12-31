/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# Isolated points, generic points and homeomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- With open orbits, density of isolated points implies discreteness. -/
theorem OpenOrbitsSpace.discrete_of_denseIsolated [OpenOrbitsSpace X]
    (h : DenseIsolatedPoints X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨_, ⟨e, rfl⟩, he⟩ := DenseIsolatedPoints.iff.mp h _ (OpenOrbitsSpace.out x)
    ⟨x, Homeomorph.refl X, rfl⟩
  simpa only [image_singleton, e.symm_apply_apply] using e.symm.isOpenMap _ he

/-- An isolated point in a hyperconnected space belongs to every nonempty open set. -/
theorem HasIsolatedPoint.denseIsolated_of_hyperconnected [PreirreducibleSpace X]
    [h : HasIsolatedPoint X] : DenseIsolatedPoints X := by
  obtain ⟨p, hp⟩ := h.exists_isOpen_singleton
  refine DenseIsolatedPoints.iff.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx, hxp⟩ := nonempty_preirreducible_inter hu hp hn (singleton_nonempty p)
  exact ⟨x, hx, (mem_singleton_iff.mp hxp).symm ▸ hp⟩

/-- In an irresolvable space, every homeomorphism fixes a generic point if one exists. -/
theorem HasGenericPoint.fixedPoint_of_irresolvable [h : HasGenericPoint X]
    (hr : ¬ ResolvableSpace X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.out
  refine ⟨fun e ↦ ⟨p, ?_⟩⟩
  by_contra he
  apply hr
  refine ⟨{e p}, {p}, fun x ↦ ?_, fun x ↦ specializes_iff_mem_closure.mp (hp x),
    disjoint_singleton.mpr he⟩
  apply specializes_iff_mem_closure.mp
  simpa only [e.apply_symm_apply] using (hp (e.symm x)).map e.continuous

end TopologyByExample
