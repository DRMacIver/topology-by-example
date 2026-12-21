/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicLabels
public import TopologyByExample.Spaces.StepInduced

/-!
# A homogeneous metrizable classifying space of the dyadic double group

The group of finite step functions is contractible by cutting off the functions
at a moving time. Constant translations give a covering action and right
translations descend to a transitive action on the base. Compact pieces
parametrised by finitely many cuts give countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.StepDyadic

open DyadicLabels StepOrbits

/-- Finite step functions with values in the dyadic double group, modulo constant translations. -/
abbrev Space := StepOrbits.Space G

theorem nonempty : Nonempty Space := ⟨project 1⟩

theorem metrizable : MetrizableSpace Space := StepOrbits.metrizable

theorem homogeneous : HomogeneousSpace Space := StepOrbits.homogeneous

theorem secondCountable : SecondCountableTopology Space := by
  have := DyadicLabels.countable
  have := StepOrbits.secondCountable (G := G)
  exact (quotient_covering (G := G)).isOpenQuotientMap.secondCountableTopology

theorem sigmaCompact : SigmaCompactSpace Space := by
  have := DyadicLabels.countable
  have := StepOrbits.sigmaCompact (G := G)
  apply isSigmaCompact_univ_iff.mp
  simpa only [Set.range_eq_univ.mpr quotient_covering.surjective] using
    isSigmaCompact_range (quotient_covering (G := G)).continuous

theorem countableDimensional : CountableDimensionalSpace Space := by
  have := DyadicLabels.countable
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

attribute [local instance] pathConnected aspherical

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  DyadicLabels.fg fundamentalGroup

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space :=
  DyadicLabels.torsionFree fundamentalGroup

theorem trivialFirst : TrivialFirstHomologySpace Space :=
  DyadicLabels.trivialFirst fundamentalGroup

theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  DyadicLabels.torsionFreeHomology fundamentalGroup

theorem infinite : ¬ FinitelyGeneratedHomologySpace Space :=
  DyadicLabels.infinite fundamentalGroup

theorem finiteRational : IndependentProjection.FiniteRationalHomology Space :=
  DyadicLabels.finiteRational fundamentalGroup

end TopologyByExample.StepDyadic
