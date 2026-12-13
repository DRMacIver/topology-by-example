/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.FilippovPlane.Local
public import TopologyByExample.OpenProblems.Solutions.FilippovPlane.ProjectedPaths

/-!
# Two local connectedness questions resolved by the Filippov plane

Every path stays in a single direction circle. Its projection into the ordinary
plane is connected, and continuity of its approach directions makes that projection
countable. The connected Filippov plane consequently fails local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology TopologicalSpace
namespace TopologyByExample.FilippovPlane

/-- A path in the resolution has endpoints in the same fibre. -/
theorem projection_eq_of_joined {p q : Space} (h : Joined p q) : projection p = projection q := by
  obtain ⟨γ⟩ := h
  have hf := continuous_projection.comp γ.continuous
  have hc := countable_range_of_approach_directions (projection ∘ γ)
    (fun a ↦ direction a ∘ γ) (fun a ↦ (continuous_direction a).comp γ.continuous)
    (fun a t ↦ coe_direction_eq_div_norm (γ t) a)
  have hs := hc.isTotallyDisconnected _ (Subset.rfl) (isPreconnected_range hf)
  simpa using hs (mem_range_self (0 : unitInterval)) (mem_range_self (1 : unitInterval))

/-- Points over distinct planar centres are in distinct path components. -/
theorem not_pathPreconnected : ¬PathPreconnectedSpace Space := by
  intro h
  have he := projection_eq_of_joined (h.joined (lift 0 1) (lift 1 1))
  exact zero_ne_one (α := ℂ) he

/-- The Filippov plane is connected and fails local path connectedness. -/
theorem not_locallyPathConnected : ¬LocallyPathConnectedSpace Space :=
  fun _ ↦ not_pathPreconnected pathPreconnectedSpace_of_locallyPathConnectedSpace

end TopologyByExample.FilippovPlane

namespace TopologyByExample.OpenProblems.Solutions.FilippovPlane

open FrontierMined TopologyByExample.FilippovPlane

/-- A regular separable locally compact locally connected space failing local path connectedness. -/
theorem op5158 :
    OtherPropertiesRowMUA5x010RegularAndLocallyConnectedAndNotLocallyPathConnH8D6418 :=
  ⟨Space, inferInstance, inferInstance, not_locallyPathConnected, inferInstance,
    inferInstance, inferInstance⟩

/-- The resolved plane satisfies the connected, normal version of the frontier question. -/
theorem op5199 :
    OtherPropertiesRowMUA6x064NormalAndConnectedAndNotPathConnectedAndLocallyHB148BD :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, not_pathPreconnected,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.FilippovPlane
