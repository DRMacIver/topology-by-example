/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.StrongLocalSeparation
public import TopologyByExample.Theorems.SeparationMore

/-!
# Semi-Hausdorff separation under strong local homogeneity

Any regular open set meeting an open hyperconnected component contains the entire
component. Thus semi-Hausdorff separation rules out the components that would
witness a failure of Hausdorff separation in a strongly locally homogeneous space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StrongLocalSeparation

/-- Every semi-Hausdorff strongly locally homogeneous space is Hausdorff. -/
theorem t2_of_semiHausdorff {X : Type*} [TopologicalSpace X]
    [StronglyLocallyHomogeneousSpace X] [SemiHausdorffSpace X] : T2Space X := by
  have : T1Space X := SemiHausdorffSpace.t1
  refine t2Space_iff_disjoint_nhds.mpr fun x y hxy ↦ ?_
  by_contra hr
  obtain ⟨he, hc, hi⟩ := component hr (fun h ↦ hxy (inseparable_iff_eq.mp h))
  have hy : y ∈ connectedComponent x := by rwa [← he]
  obtain ⟨U, hu, hx, hn⟩ := SemiHausdorffSpace.out hxy
  have hs : connectedComponent x ⊆ closure U := by
    intro z hz
    refine mem_closure_iff.mpr fun V hv hzv ↦ ?_
    obtain ⟨w, _, hw⟩ := hi V U hv hu.isOpen ⟨z, hz, hzv⟩ ⟨x, mem_connectedComponent, hx⟩
    exact ⟨w, hw⟩
  apply hn
  rw [← isRegularOpen_iff.mp hu]
  exact interior_maximal hs hc.isOpen hy

end TopologyByExample.StrongLocalSeparation
