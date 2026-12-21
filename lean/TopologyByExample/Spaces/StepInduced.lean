/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InducedLabels
public import TopologyByExample.Theorems.StepCover
public import TopologyByExample.Theorems.StepCut
public import TopologyByExample.Theorems.StepMotion
public import TopologyByExample.Theorems.StepDim
public import TopologyByExample.Theorems.CoverCharts
public import TopologyByExample.Theorems.LabelQuotient
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# A homogeneous metrizable classifying space of the induced group

The group of finite step functions is contractible by cutting off the functions
at a moving time. Constant translations give a covering action and right
translations descend to a transitive action on the base. Compact pieces
parametrised by finitely many cuts give countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.StepOrbits

variable {G : Type} [Group G]

/-- Translate the basis of contractible balls at the identity to each point. -/
theorem total_localContractible : LocalHomotopy.LocalContractible (Total G) := by
  intro x U hu
  let e := Homeomorph.mulRight x
  have he : e 1 = x := one_mul x
  have hn : e ⁻¹' U ∈ 𝓝 (1 : Total G) :=
    e.continuous.continuousAt.preimage_mem_nhds (by rwa [he])
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hn
  refine ⟨e '' Metric.ball 1 r, ?_, e.isOpenMap _ Metric.isOpen_ball,
    image_subset_iff.mpr hs, (e.image _).contractibleSpace_iff.mp (ball_contractible r hr)⟩
  exact he ▸ e.isOpenMap.image_mem_nhds (Metric.ball_mem_nhds 1 hr)

end TopologyByExample.StepOrbits

namespace TopologyByExample.StepInduced

open InducedLabels StepOrbits

/-- Finite step functions with values in the induced group, modulo constant translations. -/
abbrev Space := StepOrbits.Space G

theorem nonempty : Nonempty Space := ⟨project 1⟩

theorem metrizable : MetrizableSpace Space := StepOrbits.metrizable

theorem homogeneous : HomogeneousSpace Space := StepOrbits.homogeneous

theorem secondCountable : SecondCountableTopology Space := by
  have := InducedLabels.countable
  have := StepOrbits.secondCountable (G := G)
  exact (quotient_covering (G := G)).isOpenQuotientMap.secondCountableTopology

theorem sigmaCompact : SigmaCompactSpace Space := by
  have := InducedLabels.countable
  have := StepOrbits.sigmaCompact (G := G)
  apply isSigmaCompact_univ_iff.mp
  simpa only [Set.range_eq_univ.mpr quotient_covering.surjective] using
    isSigmaCompact_range (quotient_covering (G := G)).continuous

theorem countableDimensional : CountableDimensionalSpace Space := by
  have := InducedLabels.countable
  have := StepOrbits.countableDimensional (G := G)
  have := secondCountable
  exact CoverCharts.countableDimensional quotient_covering.isCoveringMap.isLocalHomeomorph
    quotient_covering.surjective

theorem localContractible : LocalHomotopy.LocalContractible Space :=
  CoverCharts.localContractible quotient_covering.isCoveringMap.isLocalHomeomorph
    quotient_covering.surjective total_localContractible

theorem pathConnected : PathConnectedSpace Space := by
  have := contractible (G := G)
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- A lifted loop records a constant translation at its endpoint. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  LabelCover.group_of_cover quotient_covering contractible x

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  InducedLabels.fg_fundamentalGroup fundamentalGroup

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact InducedLabels.not_torsionFree fundamentalGroup

/-- Acyclicity follows from the classifying space computation for the induced group. -/
theorem acyclic : AcyclicSpace Space := by
  have := pathConnected
  have := aspherical
  exact InducedLabels.acyclic fundamentalGroup

end TopologyByExample.StepInduced
