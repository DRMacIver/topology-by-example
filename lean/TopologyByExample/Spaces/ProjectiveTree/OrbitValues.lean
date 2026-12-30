/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveTree.DimensionValues
public import TopologyByExample.Theorems.ProjectiveTree.ColourOrbits
import TopologyByExample.Theorems.ColourGraph.OpenEndpoints

/-!
# The endpoint colours are invariant

Every interval homeomorphism permutes the endpoints. Hence
every homeomorphism of the coloured tree preserves the union of
the endpoint fibres, ruling out open orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

/-- The union of the two endpoint fibres is preserved by every
homeomorphism of the tree. -/
theorem endpoint_invariant (D : Data unitInterval) (e : D.Space ≃ₜ D.Space)
    (x : D.Space) : (D.colour (e x) = 0 ∨ D.colour (e x) = 1) ↔
      D.colour x = 0 ∨ D.colour x = 1 := by
  let S := ({0,1} : Set unitInterval)
  have hc : IsClosed S := ((finite_singleton (1 : unitInterval)).insert 0).isClosed
  have hi (H : unitInterval ≃ₜ unitInterval) : MapsTo H S S :=
    fun _ h ↦ ColourGraph.open_map_endpoints H.continuous H.isOpenMap h
  refine ⟨fun h ↦ ?_,fun h ↦ Data.maps_to e hc hi (show x ∈ D.colour ⁻¹' S from h)⟩
  have hm := Data.maps_to e.symm hc hi (show e x ∈ D.colour ⁻¹' S from h)
  rwa [e.symm_apply_apply] at hm

/-- The interval-coloured tree has a non-open orbit. -/
theorem not_open_orbits (ht : ExistsBinarySouslinTree) (ch : 𝔠 = ℵ₁) :
    ¬ OpenOrbitsSpace (Space ht ch) := by
  intro h
  have hc : IsClosed ({0,1} : Set unitInterval) :=
    ((finite_singleton (1 : unitInterval)).insert 0).isClosed
  have ho := (interval ht ch).open_invariant hc (fun H _ hx ↦
    ColourGraph.open_map_endpoints H.continuous H.isOpenMap hx)
  have h₀ : IsOpen ({0} : Set unitInterval) := by
    simpa using ho.sdiff (isClosed_singleton (x := 1))
  have he := (show IsClopen ({0} : Set unitInterval) from ⟨isClosed_singleton,h₀⟩).eq_univ
    (singleton_nonempty 0)
  exact one_ne_zero (he.symm.subset (mem_univ (1 : unitInterval)))

end TopologyByExample.ProjectiveTree
