/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.CardinalValues
public import TopologyByExample.Theorems.ColourGraph.Recover
public import TopologyByExample.Theorems.ColourGraph.Invariant
public import TopologyByExample.Theorems.ColourGraph.OpenEndpoints

/-!
# An intrinsic description of the endpoint fibres

An endpoint-coloured point is exactly one sent to an endpoint
by every continuous open map from the graph to the unit interval.
This union of two fibres is therefore invariant under homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]
  [BaireSpace D] [PSpace D] {g : GraphMap X D unitInterval}

/-- The endpoint fibres are determined by the topology of the graph. -/
theorem GraphMap.Full.endpoint_iff (h : g.Full) (x : X) :
    (g.value x = 0 ∨ g.value x = 1) ↔
      ∀ f : X → unitInterval, Continuous f → IsOpenMap f → f x = 0 ∨ f x = 1 := by
  refine ⟨fun hx f hf ho ↦ ?_,fun ht ↦ ht g.value g.continuous_value h.open_value⟩
  have hs : IsClosed ({0,1} : Set unitInterval) :=
    (Set.finite_singleton (1 : unitInterval)).insert 0 |>.isClosed
  exact h.mapsTo (S := {0,1}) hs (fun _ hc hm _ he ↦ open_map_endpoints hc hm he)
    hf ho (show x ∈ g.value ⁻¹' {0,1} from hx)

/-- The interval-coloured graph over any nonempty Baire P-space
with all colours dense fails to have open orbits. -/
theorem GraphMap.Full.not_open_orbits [Nonempty D] (h : g.Full) : ¬ OpenOrbitsSpace X := by
  intro hx
  have hs : IsClosed ({0,1} : Set unitInterval) :=
    (Set.finite_singleton (1 : unitInterval)).insert 0 |>.isClosed
  have ho := h.open_invariant hs (fun _ hc hm _ he ↦ open_map_endpoints hc hm he)
  have h₀ : IsOpen ({0} : Set unitInterval) := by
    simpa using ho.sdiff (isClosed_singleton (x := 1))
  exact interval_no_isolated ⟨0,h₀⟩

/-- Some orbit in the graph of the dense interval colouring is not open. -/
theorem not_open_orbits : ¬ OpenOrbitsSpace Space := full.not_open_orbits

/-- Every graph homeomorphism acts by a base homeomorphism and,
on smaller horizontal strips, by homeomorphisms of the interval. -/
theorem homeomorphism_coordinates (e : Space ≃ₜ Space) :
    (∃ F : Base ≃ₜ Base, ∀ x, F (graph.base x) = graph.base (e x)) ∧
    (∀ W : Set Base, IsOpen W → W.Nonempty →
      ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ W ∧
        ∃ G : unitInterval ≃ₜ unitInterval,
          ∀ x, graph.base x ∈ U → graph.value (e x) = G (graph.value x)) :=
  ⟨full.recover_base full projection.surjective projection.surjective e,
    fun _ ↦ full.recover_colours full e⟩

end TopologyByExample.ColourGraph
