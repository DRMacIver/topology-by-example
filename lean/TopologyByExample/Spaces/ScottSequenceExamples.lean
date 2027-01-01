/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottBoundedSequence
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Spaces.ScottHeSequence
import TopologyByExample.Spaces.ScottTailModel
import TopologyByExample.Spaces.SupportScottSequence
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Theorems.SparseTwin047

/-!
# Sharpness for unbounded sequences converging to every point

In a first-countable locally compact Scott dcpo every such sequence
is bounded. Omitting any one hypothesis allows the full configuration,
including the decreasing upper bounds, the absence of countable tests
and compact antichains with continuum many simultaneous limits.

Use the same first factor throughout. For the second factor use He's
dcpo, the support trees, the tail example or the natural numbers with
the upper topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.ScottSequences

open Set Filter Topology TopologicalSpace

private theorem naturals : UnboundedWithFiniteBounds NatUpperSpace := by
  refine ⟨fun i ↦ ⟨i⟩, ?_, ⟨⟨0⟩, fun i ↦ NatUpperSpace.specLE_iff.mpr (Nat.zero_le i)⟩, ?_, ?_⟩
  · intro y
    refine tendsto_nhds.mpr fun V hv hy ↦ ?_
    exact (eventually_ge_atTop y.val).mono fun i hi ↦
      NatUpperSpace.isOpen_iff_upper.mp hv y hy ⟨i⟩ hi
  · rintro ⟨z, hz⟩
    exact Nat.not_succ_le_self z.val (NatUpperSpace.specLE_iff.mp (hz _))
  intro F hF
  obtain ⟨n, hn⟩ := hF.bddAbove
  exact ⟨⟨n⟩, fun i hi ↦ NatUpperSpace.specLE_iff.mpr (hn hi)⟩

/-- All four hypotheses are essential even if we require the stronger
sequence and antichain conditions. A countable π-base cannot replace
first countability. In the example without directed
completeness the specialisation order is still a partial order. -/
theorem sharpness :
    (∃ (X : Type) (_ : TopologicalSpace X), ¬ FirstCountableTopology X ∧ CountablePiWeight X ∧
      LocallyCompactSpace X ∧ ScottTopologySpace X ∧ DSpace X ∧ ConfigurationWithLayers X) ∧
    (∃ (X : Type) (_ : TopologicalSpace X), FirstCountableTopology X ∧
      ¬ LocallyCompactSpace X ∧ ScottTopologySpace X ∧ DSpace X ∧ ConfigurationWithLayers X) ∧
    (∃ (X : Type) (_ : TopologicalSpace X), FirstCountableTopology X ∧
      LocallyCompactSpace X ∧ ¬ ScottTopologySpace X ∧ DSpace X ∧ ConfigurationWithLayers X) ∧
    (∃ (X : Type) (_ : TopologicalSpace X), FirstCountableTopology X ∧
      LocallyCompactSpace X ∧ ScottTopologySpace X ∧ T0Space X ∧ ¬ DSpace X ∧
      ConfigurationWithLayers X) := by
  obtain ⟨hd, hs, hf, hl, -, htop, hc, ha, he⟩ := Bounded.bounded_sequence
  have hA : HasLayers Bounded.term := ⟨_, ha, he⟩
  have : CoreCompactSpace Bounded.Space := coreCompactSpace_of_locallyCompactSpace
  have : Nonempty Bounded.Space := ⟨Bounded.root⟩
  have prod_d (Y : Type) [TopologicalSpace Y] [Nonempty Y] [DSpace Y] :
      DSpace (Bounded.Space × Y) :=
    dSpace_prod_iff.mpr ⟨hd, inferInstance⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨x, p, hp, -⟩ := he_sequence
    have hh : Configuration HeDcpo := ⟨x, p, hp⟩
    have h := hc.prod hA hh.unboundedWithFiniteBounds
    have : SeparableSpace Bounded.Space := ⟨_, countable_singleton _, htop⟩
    have hpi : CountablePiWeight Bounded.Space := ScottLowerBounds.separable_pi
    have : ScottTopologySpace (Bounded.Space × HeDcpo) := scott_prod_of_coreCompact_left
    have := prod_d HeDcpo
    exact ⟨_, _, fun _ ↦ not_configuration h.configuration, hpi.prod HeDcpo.countablePiWeight,
      inferInstance, inferInstance, inferInstance, h⟩
  · have h := hc.prod hA SupportScott.unboundedWithFiniteBounds
    have : ScottTopologySpace (Bounded.Space × SupportScott.Point) :=
      scott_prod_of_coreCompact_left
    have := prod_d SupportScott.Point
    exact ⟨_, _, inferInstance, fun _ ↦ not_configuration h.configuration,
      inferInstance, inferInstance, h⟩
  · have h := hc.prod hA TailModel.configuration.unboundedWithFiniteBounds
    have : Nonempty TailModel.Point := ⟨TailModel.Point.root⟩
    have := prod_d TailModel.Point
    exact ⟨_, _, inferInstance, inferInstance, fun _ ↦ not_configuration h.configuration,
      inferInstance, h⟩
  · have h := hc.prod hA naturals
    have : T0Space Bounded.Space := DSpace.t0
    have : ScottTopologySpace (Bounded.Space × NatUpperSpace) := scott_prod_of_coreCompact_left
    exact ⟨_, _, inferInstance, inferInstance, inferInstance, inferInstance,
      fun _ ↦ not_configuration h.configuration, h⟩

end TopologyByExample.ScottSequences
