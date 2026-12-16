/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Density of dispersion sets in locally connected spaces without isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

/-- With no isolated points, every nonempty connected open set meets any dispersion set. -/
theorem separable_of_locallyConnected_dispersion_noIsolated {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] [HasCountableDispersionSet X] (hi : ¬ HasIsolatedPoint X) :
    SeparableSpace X := by
  obtain ⟨D, hc, hd⟩ := ‹HasCountableDispersionSet X›
  refine ⟨⟨D, hc, dense_iff_inter_open.mpr ?_⟩⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hVU, hv, hxv, hvconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X›
      x U (ho.mem_nhds hx)
  by_contra he
  have hs := hd V (fun y hy hyD ↦ he ⟨y, hVU hy, hyD⟩) hvconn.isPreconnected
  have heq : V = {x} :=
    Subset.antisymm (fun _ hy ↦ hs hy hxv) (singleton_subset_iff.mpr hxv)
  exact hi ⟨x, heq ▸ hv⟩

end TopologyByExample
