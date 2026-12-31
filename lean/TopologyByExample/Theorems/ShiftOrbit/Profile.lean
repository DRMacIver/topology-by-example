/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Topology
public import TopologyByExample.Theorems.RigidTraces.Pytkeev
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.TinyBundle045
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.NodecCompactSets
import TopologyByExample.Theorems.Separation

/-!
# Separation and compactness properties of the refined orbits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces (Free)

namespace Action

variable {G : Type} [Group G] (a : Action G) (r : Free)

theorem perfectly_normal [Countable G] : PerfectlyNormalSpace (a.Lift r) := by
  have : HereditarilyLindelofSpace (a.Lift r) := hereditarilyLindelofSpace_of_countable
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

theorem k_analytic [Countable G] : CompactlyAnalytic (a.Lift r) := by
  have : SigmaCompactSpace (a.Lift r) := sigmaCompactSpace_of_countable
  exact CompactlyAnalytic.of_sigmaCompact

theorem sequentially_discrete : SequentiallyDiscreteSpace (a.Lift r) := by
  have := a.extremal r
  exact SequentiallyDiscreteSpace.of_extremallyDisconnected

theorem no_sequence : ¬ HasNontrivialConvergentSequence (a.Lift r) := by
  have := a.sequentially_discrete r
  exact CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence

variable [Infinite G]

theorem anticompact : AnticompactSpace (a.Lift r) := (a.nodec r).anticompact (a.no_isolated r)

theorem pytkeev : PytkeevSpace (a.Lift r) := by
  have := a.pi_weight r
  exact RigidTraces.crowded_weight (a.nodec r) (a.no_isolated r)

theorem not_first_countable : ¬ FirstCountableTopology (a.Lift r) := by
  intro h
  have := a.sequentially_discrete r
  have : DiscreteTopology (a.Lift r) := SequentiallyDiscreteSpace.discreteTopology
  exact a.no_isolated r ⟨a.pt r 1, isOpen_discrete _⟩

theorem not_euclidean : ¬ EuclideanEmbeddable (a.Lift r) := by
  intro h
  have : MetrizableSpace (a.Lift r) := EuclideanEmbeddable.metrizable
  exact a.not_first_countable r inferInstance

/-- In particular, countable π-character can occur together with
homogeneity and sequential discreteness in a nondiscrete K-analytic
completely normal Hausdorff space. -/
theorem profile [Countable G] :
    (CompletelyNormalSpace (a.Lift r) ∧ T2Space (a.Lift r)) ∧
      CountablePiCharacter (a.Lift r) ∧
      ¬ EuclideanEmbeddable (a.Lift r) ∧ ¬ HasNontrivialConvergentSequence (a.Lift r) ∧
      HomogeneousSpace (a.Lift r) ∧ CompactlyAnalytic (a.Lift r) := by
  have := a.perfectly_normal r
  have := a.pi_weight r
  exact ⟨⟨inferInstance, inferInstance⟩, CountablePiWeight.character, a.not_euclidean r,
    a.no_sequence r, a.homogeneous r, a.k_analytic r⟩

end Action

end TopologyByExample.ShiftOrbit
