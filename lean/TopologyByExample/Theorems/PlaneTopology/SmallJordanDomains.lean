/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.NullInteriorComponents
import TopologyByExample.Theorems.NullFamilies

/-!
# Interior discs inside a prescribed neighbourhood

When infinitely many interior components of a full Peano continuum
approach a point, infinitely many entire closed Jordan discs occur
in each neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti Topology

namespace TopologyByExample

variable {K : Set ℂ} [LocallyConnectedSpace K] {x : ℂ}

/-- Infinitely many components have their entire closures in the
neighbourhood, provided infinitely many meet every neighbourhood. -/
theorem infinite_closures_interior_components_of_frequently (hk : IsCompact K)
    (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    (hx : ∀ V ∈ 𝓝 x, (connectedComponentIn (interior K) '' (interior K ∩ V)).Infinite)
    {U : Set ℂ} (hU : U ∈ 𝓝 x) :
    {V ∈ connectedComponentIn (interior K) '' interior K | closure V ⊆ U}.Infinite := by
  refine infinite_closure_subset_of_null_family ?_
    (fun _ he ↦ finite_large_interior_components hk hc hu he) ?_ hU
  · rintro _ ⟨z, _, rfl⟩
    exact hk.isBounded.subset ((connectedComponentIn_subset _ _).trans interior_subset)
  intro V hv
  apply (hx V hv).mono
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨mem_image_of_mem _ hy.1, y, mem_connectedComponentIn hy.1, hy.2⟩

/-- At each such accumulation point of interior components, every
neighbourhood contains a Jordan curve on the boundary. -/
theorem exists_jordanCurve_subset_frontier_inter (hk : IsCompact K)
    (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    (hx : ∀ V ∈ 𝓝 x, (connectedComponentIn (interior K) '' (interior K ∩ V)).Infinite)
    {U : Set ℂ} (hU : U ∈ 𝓝 x) :
    ∃ C ⊆ frontier K ∩ U, IsJordanCurve C := by
  obtain ⟨_, ⟨y, hy, rfl⟩, hsub⟩ :=
    (infinite_closures_interior_components_of_frequently hk hc hu hx hU).nonempty
  exact ⟨_, subset_inter (frontier_component_interior_subset K y)
    (frontier_subset_closure.trans hsub), (jordan_component_interior hk hu hy).1⟩

end TopologyByExample
