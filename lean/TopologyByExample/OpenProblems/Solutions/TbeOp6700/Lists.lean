/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ListDispersion
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormalCountableParacompact
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence
import TopologyByExample.Theorems.WellFilteredKC

/-!
# Further properties of the space of finite lists

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists

open FrontierMined ListDispersion

private theorem not_subsingleton_X : ¬Subsingleton Space := not_subsingleton Space

private theorem has_hasDispersionPoint : HasDispersionPoint Space := inferInstance

private theorem has_t1 : T1Space Space := inferInstance

private theorem has_t0 : T0Space Space :=
  inferInstance

private theorem has_biconnected : BiconnectedSpace Space :=
  inferInstance

private theorem has_countable : Countable Space := inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Space :=
  inferInstance

private theorem no_pathConnected : ¬(PathPreconnectedSpace Space) := by
  intro h
  have := has_totallyPathDisconnected
  apply not_subsingleton_X
  exact TotallyPathDisconnectedSpace.subsingleton

private theorem no_locallyConnected : ¬(LocallyConnectedSpace Space) := by
  intro h
  apply no_pathConnected
  exact pathConnectedSpace_of_hasDispersionPoint_locallyConnected

private theorem no_linearlyOrderable : ¬(∃ o : LinearOrder Space, @OrderTopology Space _
    o.toPreorder) := by
  intro h
  apply not_t2Space
  exact t2Space_of_exists_linearOrder h

private theorem no_finite : ¬(Finite Space) := by
  intro h
  apply no_linearlyOrderable
  exact CompactHausdorff.finite_t1_linearlyOrderable

private theorem no_countablyCompact : ¬(CountablyCompactSpace Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact inferInstance

private theorem no_compact : ¬(CompactSpace Space) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem no_noetherian : ¬(NoetherianSpace Space) := by
  intro h
  apply no_compact
  exact inferInstance

private theorem has_stronglyConnected : StronglyConnectedSpace Space := inferInstance

private theorem has_connected : PreconnectedSpace Space :=
  inferInstance

private theorem has_sober : SoberSpace Space := by
  have := has_t0
  exact t0_hasDispersionPoint_soberSpace

private theorem no_hyperconnected : ¬(PreirreducibleSpace Space) := by
  intro h
  have := has_sober
  apply not_subsingleton_X
  exact subsingleton_of_hyperconnected_t1_sober

private theorem no_extremallyDisconnected : ¬(ExtremallyDisconnected Space) := by
  intro h
  have := has_connected
  apply no_hyperconnected
  exact preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_normal : ¬(NormalSpace Space) := by
  intro h
  apply no_perfectlyNormal
  exact perfectlyNormalSpace_of_countable

private theorem no_ultraconnected : ¬(UltraconnectedSpace Space) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_metrizable : ¬(MetrizableSpace Space) := by
  intro h
  apply not_t2Space
  exact inferInstance

private theorem no_discrete : ¬(DiscreteTopology Space) := by
  intro h
  apply no_metrizable
  exact inferInstance

private theorem no_alexandrov : ¬(AlexandrovDiscrete Space) := by
  intro h
  apply no_discrete
  exact inferInstance

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace Space) := by
  intro h
  have := has_connected
  apply no_pathConnected
  exact pathPreconnectedSpace_of_locallyPathConnectedSpace

private theorem has_wellFiltered : WellFilteredSpace Space :=
  hasDispersionPoint_wellFilteredSpace

private theorem no_hasIsolatedPoint : ¬(HasIsolatedPoint Space) := by
  intro h
  have := has_connected
  apply not_subsingleton_X
  exact PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton

private theorem no_secondCategory : ¬(¬ IsMeagre (Set.univ : Set Space)) := by
  intro h
  apply no_hasIsolatedPoint
  exact hasIsolatedPoint_of_countable_of_not_isMeagre_univ h

private theorem no_baire : ¬(BaireSpace Space) := by
  intro h
  apply not_subsingleton_X
  exact subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp no_secondCategory)

private theorem no_locallyCompact : ¬(LocallyCompactSpace Space) := by
  intro h
  have := has_wellFiltered
  apply no_baire
  exact baireSpace_of_locallyCompact_of_wellFiltered

private theorem no_coreCompact : ¬(CoreCompactSpace Space) := by
  intro h
  have := has_sober
  apply no_locallyCompact
  exact locallyCompactSpace_of_sober_of_coreCompact

private theorem has_secondCountable : SecondCountableTopology Space := inferInstance

private theorem has_firstCountable : FirstCountableTopology Space :=
  inferInstance

private theorem no_pSpace : ¬(PSpace Space) := by
  intro h
  have := has_firstCountable
  apply no_discrete
  exact PSpace.discreteTopology

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Space) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem no_paracompact : ¬(ParacompactSpace Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Space) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_limitPointCompact : ¬(∀ s : Set Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  apply no_countablyCompact
  exact countablyCompactSpace_of_limitPointCompact h

private theorem no_uniqueSequentialLimits : ¬(UniqueSequentialLimitsSpace Space) := by
  intro h
  have := has_firstCountable
  apply not_t2Space
  exact t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

private theorem no_kcSpace : ¬(KCSpace Space) := by
  intro h
  apply no_uniqueSequentialLimits
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem no_coherent : ¬(CoherentSpace Space) := by
  intro h
  have := has_wellFiltered
  have := has_firstCountable
  apply no_kcSpace
  exact OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable

private theorem no_fullyT4 : ¬(FullyT4Space Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact FullyT4Space.countablyParacompactSpace

private theorem no_functionallyHausdorff : ¬(FunctionallyHausdorffSpace Space) := by
  intro h
  apply not_subsingleton_X
  exact subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

private theorem no_completelyRegular : ¬(CompletelyRegularSpace Space) := by
  intro h
  have := has_t0
  apply no_functionallyHausdorff
  exact inferInstance

private theorem no_anticompact : ¬(AnticompactSpace Space) := by
  intro h
  apply no_kcSpace
  exact kcSpace_of_anticompactSpace_of_t1Space

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Space) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_urysohn : ¬(T25Space Space) := by
  intro h
  apply not_t2Space
  exact inferInstance

private theorem no_regular : ¬(RegularSpace Space) := by
  intro h
  have := has_t0
  apply no_urysohn
  exact t25Space_of_t0Space_of_regularSpace

private theorem no_sequentiallyDiscrete : ¬(SequentiallyDiscreteSpace Space) := by
  intro h
  apply no_uniqueSequentialLimits
  exact uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem has_hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  by_contra h
  apply no_sequentiallyDiscrete
  exact CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h

/-- TBE-OP-6762 follows from the space of finite lists. -/
theorem op6762 : Curated100Frontier6762 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, has_t0, not_fixedPointProperty⟩

/-- TBE-OP-6883 follows from the space of finite lists. -/
theorem op6883 : Curated100Frontier6883 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_locallyConnected⟩

/-- TBE-OP-6922 follows from the space of finite lists. -/
theorem op6922 : Curated100Frontier6922 :=
  ⟨Space, inferInstance, has_biconnected, no_finite, not_fixedPointProperty⟩

/-- TBE-OP-6929 follows from the space of finite lists. -/
theorem op6929 : Curated100Frontier6929 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_noetherian⟩

/-- TBE-OP-6942 follows from the space of finite lists. -/
theorem op6942 : Curated100Frontier6942 :=
  ⟨Space, inferInstance, has_biconnected, no_compact, not_fixedPointProperty⟩

/-- TBE-OP-6947 follows from the space of finite lists. -/
theorem op6947 : Curated100Frontier6947 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_pathConnected⟩

/-- TBE-OP-6972 follows from the space of finite lists. -/
theorem op6972 : Curated100Frontier6972 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_finite, not_fixedPointProperty⟩

/-- TBE-OP-7001 follows from the space of finite lists. -/
theorem op7001 : Curated100Frontier7001 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_extremallyDisconnected,
    not_fixedPointProperty⟩

/-- TBE-OP-7009 follows from the space of finite lists. -/
theorem op7009 : Curated100Frontier7009 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_ultraconnected⟩

/-- TBE-OP-7017 follows from the space of finite lists. -/
theorem op7017 : Curated100Frontier7017 :=
  ⟨Space, inferInstance, has_biconnected, no_alexandrov, not_fixedPointProperty⟩

/-- TBE-OP-7025 follows from the space of finite lists. -/
theorem op7025 : Curated100Frontier7025 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_locallyPathConnected⟩

/-- TBE-OP-7033 follows from the space of finite lists. -/
theorem op7033 : Curated100Frontier7033 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_locallyCompact⟩

/-- TBE-OP-7035 follows from the space of finite lists. -/
theorem op7035 : Curated100Frontier7035 :=
  ⟨Space, inferInstance, has_biconnected, no_coreCompact, not_fixedPointProperty⟩

/-- TBE-OP-7067 follows from the space of finite lists. -/
theorem op7067 : Curated100Frontier7067 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_noetherian⟩

/-- TBE-OP-7105 follows from the space of finite lists. -/
theorem op7105 : Curated100Frontier7105 :=
  ⟨Space, inferInstance, has_biconnected, no_extremallyDisconnected, not_fixedPointProperty⟩

/-- TBE-OP-7116 follows from the space of finite lists. -/
theorem op7116 : Curated100Frontier7116 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_pSpace⟩

/-- TBE-OP-7169 follows from the space of finite lists. -/
theorem op7169 : Curated100Frontier7169 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_alexandrov, not_fixedPointProperty⟩

/-- TBE-OP-7298 follows from the space of finite lists. -/
theorem op7298 : Curated100Frontier7298 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_countablyParacompactSpace,
    not_fixedPointProperty⟩

/-- TBE-OP-7415 follows from the space of finite lists. -/
theorem op7415 : Curated100Frontier7415 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_compact, not_fixedPointProperty⟩

/-- TBE-OP-7502 follows from the space of finite lists. -/
theorem op7502 : Curated100Frontier7502 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_sequentiallyCompact⟩

/-- TBE-OP-7515 follows from the space of finite lists. -/
theorem op7515 : Curated100Frontier7515 :=
  ⟨Space, inferInstance, has_biconnected, no_countablyCompact, not_fixedPointProperty⟩

/-- TBE-OP-7524 follows from the space of finite lists. -/
theorem op7524 : Curated100Frontier7524 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_paracompact⟩

/-- TBE-OP-7535 follows from the space of finite lists. -/
theorem op7535 : Curated100Frontier7535 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_perfectlyNormal⟩

/-- TBE-OP-7572 follows from the space of finite lists. -/
theorem op7572 : Curated100Frontier7572 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7573 follows from the space of finite lists. -/
theorem op7573 : Curated100Frontier7573 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_limitPointCompact⟩

/-- TBE-OP-7574 follows from the space of finite lists. -/
theorem op7574 : Curated100Frontier7574 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_paracompact⟩

/-- TBE-OP-7575 follows from the space of finite lists. -/
theorem op7575 : Curated100Frontier7575 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_sequentiallyCompact⟩

/-- TBE-OP-7581 follows from the space of finite lists. -/
theorem op7581 : Curated100Frontier7581 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_coherent, not_fixedPointProperty⟩

/-- TBE-OP-7582 follows from the space of finite lists. -/
theorem op7582 : Curated100Frontier7582 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_countablyCompact, not_fixedPointProperty⟩

/-- TBE-OP-7584 follows from the space of finite lists. -/
theorem op7584 : Curated100Frontier7584 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_locallyCompact⟩

/-- TBE-OP-7640 follows from the space of finite lists. -/
theorem op7640 : Curated100Frontier7640 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_hereditarilyParacompact⟩

/-- TBE-OP-7698 follows from the space of finite lists. -/
theorem op7698 : Curated100Frontier7698 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_limitPointCompact⟩

/-- TBE-OP-7712 follows from the space of finite lists. -/
theorem op7712 : Curated100Frontier7712 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_fullyT4⟩

/-- TBE-OP-7715 follows from the space of finite lists. -/
theorem op7715 : Curated100Frontier7715 :=
  ⟨Space, inferInstance, has_biconnected, not_countablyParacompactSpace, not_fixedPointProperty⟩

/-- TBE-OP-7721 follows from the space of finite lists. -/
theorem op7721 : Curated100Frontier7721 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_completelyRegular, not_fixedPointProperty⟩

/-- TBE-OP-7726 follows from the space of finite lists. -/
theorem op7726 : Curated100Frontier7726 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_anticompact, not_fixedPointProperty⟩

/-- TBE-OP-7729 follows from the space of finite lists. -/
theorem op7729 : Curated100Frontier7729 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_completelyNormal, not_fixedPointProperty⟩

/-- TBE-OP-7731 follows from the space of finite lists. -/
theorem op7731 : Curated100Frontier7731 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_pSpace⟩

/-- TBE-OP-7732 follows from the space of finite lists. -/
theorem op7732 : Curated100Frontier7732 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_regular⟩

/-- TBE-OP-7742 follows from the space of finite lists. -/
theorem op7742 : Curated100Frontier7742 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_normal⟩

/-- TBE-OP-7799 follows from the space of finite lists. -/
theorem op7799 : Curated100Frontier7799 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_fullyT4⟩

/-- TBE-OP-7808 follows from the space of finite lists. -/
theorem op7808 : Curated100Frontier7808 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_baire, not_fixedPointProperty⟩

/-- TBE-OP-7884 follows from the space of finite lists. -/
theorem op7884 : Curated100Frontier7884 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, has_hasNontrivialConvergentSequence,
    not_fixedPointProperty⟩

/-- TBE-OP-8093 follows from the space of finite lists. -/
theorem op8093 : Curated100Frontier8093 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_secondCategory⟩

/-- TBE-OP-8128 follows from the space of finite lists. -/
theorem op8128 : Curated100Frontier8128 :=
  ⟨Space, inferInstance, has_biconnected, no_anticompact, not_fixedPointProperty⟩

/-- TBE-OP-8174 follows from the space of finite lists. -/
theorem op8174 : Curated100Frontier8174 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_normal⟩

/-- TBE-OP-8197 follows from the space of finite lists. -/
theorem op8197 : Curated100Frontier8197 :=
  ⟨Space, inferInstance, has_biconnected, no_coherent, not_fixedPointProperty⟩

/-- TBE-OP-8316 follows from the space of finite lists. -/
theorem op8316 : Curated100Frontier8316 :=
  ⟨Space, inferInstance, has_biconnected, no_completelyNormal, not_fixedPointProperty⟩

/-- TBE-OP-8369 follows from the space of finite lists. -/
theorem op8369 : Curated100Frontier8369 :=
  ⟨Space, inferInstance, has_biconnected, has_hasNontrivialConvergentSequence,
    not_fixedPointProperty⟩

/-- TBE-OP-9703 follows from the space of finite lists. -/
theorem op9703 : Curated100Frontier9703 :=
  ⟨Space, inferInstance, has_biconnected, no_baire, not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
