/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WidelyConnectedRefinements
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Maximal codense ideals and submaximal spaces

A dense set in the refinement has complement in the ideal. Otherwise
the maximality test supplies a nonempty refined open set disjoint from it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

open LocalRefinement

variable {X : Type*} [TopologicalSpace X]

/-- Refinement by a maximal codense ideal makes every dense set open. -/
theorem IsMaxCodense.submaximal {M : Order.Ideal (Set X)} (h : IsMaxCodense M) :
    SubmaximalSpace (LocalRefinement fun _ : X ↦ M) := by
  intro A ha
  let e : (LocalRefinement fun _ : X ↦ M) ≃ X := toBase
  rcases h.mem_or (e.symm ⁻¹' Aᶜ) with hm | ⟨E, he, U, hu, hn, hs⟩
  · exact LocalRefinement.isOpen_iff.mpr fun x _ ↦
      ⟨univ, isOpen_univ, mem_univ _, _, hm, fun _ hx ↦ not_not.mp hx.2⟩
  obtain ⟨z, hz⟩ := h.codense E he U hu hn
  obtain ⟨w, hw, hw'⟩ := dense_iff_inter_open.mp ha _
    ((IsLocal.const h).isOpen_diff hu (disjoint_empty _) he) ⟨e.symm z, hz⟩
  exact ((hs hw.1).resolve_left hw.2 hw').elim

/-- The coarser metric pulls back along the continuous bijection to the original space. -/
theorem LocalRefinement.submetrizable {J : X → Order.Ideal (Set X)} [MetrizableSpace X] :
    SubmetrizableSpace (LocalRefinement J) := by
  refine ⟨_, continuous_iff_le_induced.mp continuous_toBase, ?_⟩
  let : TopologicalSpace (LocalRefinement J) := induced toBase inferInstance
  exact (IsEmbedding.induced toBase.injective).metrizableSpace

variable (X)

/-- The separable refinement by a maximal codense ideal is submaximal. -/
theorem SeparableRefinement.submaximal [SeparableSpace X] :
    SubmaximalSpace (SeparableRefinement X) :=
  (separableIdeal_spec X).1.submaximal

/-- The metacompact refinement by a maximal codense ideal is submaximal. -/
theorem MetacompactRefinement.submaximal [T35Space X] [SecondCountableTopology X]
    [PreconnectedSpace X] [Nontrivial X] : SubmaximalSpace (MetacompactRefinement X) :=
  (labelIdeal_spec X).1.submaximal

/-- In the metacompact construction the original topology is metrizable. -/
theorem MetacompactRefinement.submetrizable [T35Space X] [SecondCountableTopology X] :
    SubmetrizableSpace (MetacompactRefinement X) :=
  LocalRefinement.submetrizable

end TopologyByExample
