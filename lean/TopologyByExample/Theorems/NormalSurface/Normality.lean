/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Projection
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Perfect normality of the surface

For separated sets choose a projection detecting both closures and
separate their images in Euclidean space. Each closed set is also
a continuous preimage of a closed subset of Euclidean space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

variable (e : Plan)

-- Point has a different topology for each enumeration, with no preferred global instance.
set_option linter.concreteInstances false

variable [t : TopologicalSpace Point] (h : t = e.space)

include h

theorem complete : CompletelyNormalSpace Point := by
  constructor
  intro A B ha hb
  obtain ⟨i, hi⟩ := e.detect h A
  obtain ⟨j, hj⟩ := e.detect h B
  let f := e.project (max i j)
  have hc : Continuous f := e.continuous_project h _
  have hs : Disjoint (closure (f '' A)) (f '' B) := by
    apply Set.disjoint_left.mpr
    rintro _ hx ⟨p, hp, rfl⟩
    exact Set.disjoint_left.mp ha (hi _ (le_max_left i j) p hx) hp
  have ht : Disjoint (f '' A) (closure (f '' B)) := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨p, hp, rfl⟩ hx
    exact Set.disjoint_left.mp hb hp (hj _ (le_max_right i j) p hx)
  exact (hc.tendsto_nhdsSet (mapsTo_image f A)).disjoint (completely_normal hs ht)
    (hc.tendsto_nhdsSet (mapsTo_image f B))

theorem perfect : PerfectlyNormalSpace Point := by
  have := e.complete h
  refine { closed_gdelta := fun A ha ↦ ?_ }
  obtain ⟨i, hi⟩ := e.detect h A
  have he : A = e.project i ⁻¹' closure (e.project i '' A) := by
    refine Subset.antisymm (fun _ hp ↦ subset_closure (mem_image_of_mem (e.project i) hp)) ?_
    intro p hp
    exact ha.closure_eq ▸ hi i le_rfl p hp
  rw [he]
  exact isClosed_closure.isGδ.preimage (e.continuous_project h i)

end Plan

end TopologyByExample.NormalSurface
