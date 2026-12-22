/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.QuotientImplications
public import TopologyByExample.Theorems.SparseTwin007

/-!
# Further separation theorems without `T₀`

More theorems for `R₀` and `R₁` spaces obtained from their `T₁` and Hausdorff forms through the
Kolmogorov quotient: P-spaces, Rothberger spaces, extremally disconnected spaces, pseudometrisation
and cardinal bounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

universe u

namespace TopologyByExample

open KolmogorovQuotient QuotientCoverTests CoverGames LocalHomotopy

variable {X : Type u} [TopologicalSpace X]

namespace QuotientImplications

/-- The quotient of an `R₀` space is `T₁`. -/
private theorem quotientT1 [R0Space X] : T1Space (SeparationQuotient X) :=
  t1Space_iff_r0Space.2 inferInstance

/-- The quotient of an `R₁` space is Hausdorff. -/
private theorem quotientT2 [R1Space X] : T2Space (SeparationQuotient X) :=
  t2Space_iff_r1Space.2 inferInstance

/-- An `R₀` P-space is aspherical. -/
theorem asphericalSpace_of_pSpace [PSpace X] [R0Space X] : AsphericalSpace X := by
  have := quotientT1 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := PSpace.sequentiallyDiscreteSpace (X := SeparationQuotient X)
  exact (KolmogorovQuotient.asphericalSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.asphericalSpace

/-- An `R₀` P-space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace_of_pSpace [PSpace X] [R0Space X]
    : FiniteFundamentalGroupSpace X := by
  have := quotientT1 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := PSpace.sequentiallyDiscreteSpace (X := SeparationQuotient X)
  exact (KolmogorovQuotient.finiteFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace

/-- An `R₀` P-space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_pSpace [PSpace X] [R0Space X]
    : TorsionFreeFundamentalGroupSpace X := by
  have := quotientT1 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := PSpace.sequentiallyDiscreteSpace (X := SeparationQuotient X)
  exact (KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace

/-- A Rothberger `R₁` space is aspherical. -/
theorem asphericalSpace_of_rothberger (h : Wins .point .one .sequence X) [R1Space X]
    : AsphericalSpace X := by
  have := quotientT2 (X := X)
  have := by_contra fun hn ↦
    ForbiddenTriples.a6_2 (SeparationQuotient X) inferInstance
      ((QuotientCoverTests.wins_iff (X := X)).2 h) hn
  exact (KolmogorovQuotient.asphericalSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.asphericalSpace

/-- A Rothberger `R₁` space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace_of_rothberger (h : Wins .point .one .sequence X) [R1Space X]
    : FiniteFundamentalGroupSpace X := by
  have := quotientT2 (X := X)
  have := by_contra fun hn ↦
    ForbiddenTriples.a6_2 (SeparationQuotient X) inferInstance
      ((QuotientCoverTests.wins_iff (X := X)).2 h) hn
  exact (KolmogorovQuotient.finiteFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace

/-- A Rothberger `R₁` space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_rothberger (h : Wins .point .one .sequence X)
    [R1Space X] : TorsionFreeFundamentalGroupSpace X := by
  have := quotientT2 (X := X)
  have := by_contra fun hn ↦
    ForbiddenTriples.a6_2 (SeparationQuotient X) inferInstance
      ((QuotientCoverTests.wins_iff (X := X)).2 h) hn
  exact (KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace

/-- A countably compact `R₀` P-space has only finitely many open sets. -/
theorem finiteOpens_of_countablyCompact_pSpace [CountablyCompactSpace X] [PSpace X] [R0Space X]
    : Finite (Opens X) := by
  have := quotientT1 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := (KolmogorovQuotient.countablyCompactSpace_iff (X := X)).2 inferInstance
  have := anticompactSpace_of_pSpace_of_t1Space (X := SeparationQuotient X)
  have := seqCompactSpace_of_countablyCompact_pSpace (X := SeparationQuotient X)
  have := finite_of_anticompactSpace_of_seqCompactSpace (X := SeparationQuotient X)
  exact (KolmogorovQuotient.finiteOpens_iff (X := X)).1 inferInstance

/-- A sequentially compact extremally disconnected `R₁` space has only finitely many open sets. -/
theorem finiteOpens_of_seqCompact_extremallyDisconnected [SeqCompactSpace X]
    [ExtremallyDisconnected X] [R1Space X] : Finite (Opens X) := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := seq_of_local_ed (X := SeparationQuotient X)
  have := (KolmogorovQuotient.seqCompactSpace_iff (X := X)).2 inferInstance
  have := SequentiallyDiscreteSpace.finite (X := SeparationQuotient X)
  exact (KolmogorovQuotient.finiteOpens_iff (X := X)).1 inferInstance

/-- A path-connected Rothberger `R₁` space is indiscrete. -/
theorem indiscreteTopology_of_rothberger_pathPreconnected (h : Wins .point .one .sequence X)
    [PathPreconnectedSpace X] [R1Space X] : IndiscreteTopology X := by
  have := quotientT2 (X := X)
  have := by_contra fun hn ↦
    ForbiddenTriples.a6_2 (SeparationQuotient X) inferInstance
      ((QuotientCoverTests.wins_iff (X := X)).2 h) hn
  have : PathPreconnectedSpace (SeparationQuotient X) := ⟨fun x y ↦ by
    obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk x
    obtain ⟨b, rfl⟩ := SeparationQuotient.surjective_mk y
    exact (PathPreconnectedSpace.joined a b).map SeparationQuotient.continuous_mk⟩
  have := TotallyPathDisconnectedSpace.subsingleton (X := SeparationQuotient X)
  exact SeparationQuotient.subsingleton_iff.1 this

/-- A compact `R₁` space with a countable network is pseudometrisable. -/
theorem pseudoMetrizableSpace_of_compact_countableNetwork [CompactSpace X] [CountableNetwork X]
    [R1Space X] : PseudoMetrizableSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.countableNetwork_iff (X := X)).2 inferInstance
  have := Cardinals.Standard.secondCountable_of_compact (X := SeparationQuotient X)
  exact metrizableSpace_iff_pseudoMetrizableSpace.1 (metrizableSpace_of_t3_secondCountable _)

/-- A countably compact `R₁` space with a σ-locally finite network is pseudometrisable. -/
theorem pseudoMetrizableSpace_of_countablyCompact_network [CountablyCompactSpace X]
    [SigmaLocallyFiniteNetwork X] [R1Space X] : PseudoMetrizableSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.countablyCompactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.sigmaLocallyFiniteNetwork_iff (X := X)).2 inferInstance
  have := SigmaLocallyFiniteNetwork.countable_of_countablyCompact (X := SeparationQuotient X)
  have := CountableNetwork.hereditarilySeparable (X := SeparationQuotient X)
  have hd := vanDouwen_of_t1_sigmaLocallyFiniteNetwork (X := SeparationQuotient X)
  have : LindelofSpace (SeparationQuotient X) := by_contra fun hn ↦
    ForbiddenTriples.T715 (SeparationQuotient X) inferInstance hn hd
  have : CompactSpace (SeparationQuotient X) := LindelofSpace.compactSpace
  have := Cardinals.Standard.secondCountable_of_compact (X := SeparationQuotient X)
  exact metrizableSpace_iff_pseudoMetrizableSpace.1 (metrizableSpace_of_t3_secondCountable _)

/-- A core-compact `R₁` space with a σ-locally finite network is locally pseudometrisable. -/
theorem locallyPseudoMetrizableSpace_of_coreCompact_network [CoreCompactSpace X]
    [SigmaLocallyFiniteNetwork X] [R1Space X] : LocallyPseudoMetrizableSpace X := by
  have := quotientT2 (X := X)
  have := (QuotientCoverTests.coreCompact_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.sigmaLocallyFiniteNetwork_iff (X := X)).2 inferInstance
  have := soberSpace_of_t2Space (X := SeparationQuotient X)
  have := wellFilteredSpace_of_soberSpace (X := SeparationQuotient X)
  have := locallyCompactSpace_of_wellFiltered_of_coreCompact (X := SeparationQuotient X)
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := NetworkCompactTests.locallyMetrizable (X := SeparationQuotient X)
  exact (KolmogorovQuotient.locallyPseudoMetrizable_iff (X := X)).1
    LocallyPseudoMetrizableSpace.of_locallyMetrizable

/-- A core-compact hereditarily paracompact `R₁` space is sequential. -/
theorem sequentialSpace_of_coreCompact_hereditarilyParacompact [CoreCompactSpace X]
    [HereditarilyParacompactSpace X] [R1Space X] : SequentialSpace X := by
  have := quotientT2 (X := X)
  have := (QuotientCoverTests.coreCompact_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.hereditarilyParacompactSpace_iff (X := X)).2 inferInstance
  have := soberSpace_of_t2Space (X := SeparationQuotient X)
  have := wellFilteredSpace_of_soberSpace (X := SeparationQuotient X)
  have := R1Space.coherentSpace (X := SeparationQuotient X)
  have := compactlyGenerated_of_coreCompact_wellFiltered_coherent (X := SeparationQuotient X)
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := CompactTests.locallyHausdorff_two_three (X := SeparationQuotient X)
  exact (KolmogorovQuotient.sequentialSpace_iff (X := X)).1
    CompactTests.sequential_of_three_hereditarilyParacompact

/-- A first-countable `R₁` space with the countable chain condition has weight at most the
continuum. -/
theorem weightAtMostContinuum_of_firstCountable_ccc
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    [FirstCountableTopology X] [R1Space X] : WeightAtMostContinuum X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.firstCountableTopology_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.weightAtMostContinuum_iff (X := X)).1
    (firstCountable_cardAtMostContinuum_weightAtMostContinuum
      (HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable
        ((KolmogorovQuotient.countableChainCondition_iff (X := X)).2 h)))

/-- A first-countable Lindelöf `R₁` space has weight at most the continuum. -/
theorem weightAtMostContinuum_of_firstCountable_lindelof [FirstCountableTopology X]
    [LindelofSpace X] [R1Space X] : WeightAtMostContinuum X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.firstCountableTopology_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.lindelofSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.weightAtMostContinuum_iff (X := X)).1
    (firstCountable_cardAtMostContinuum_weightAtMostContinuum
      CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof)

/-- An extremally disconnected `R₁` space whose components are open has a partition topology. -/
theorem partitionTopology_of_openComponents_extremallyDisconnected (h : OpenComponents X)
    [ExtremallyDisconnected X] [R1Space X] : PartitionTopologySpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := seq_of_local_ed (X := SeparationQuotient X)
  have := lc_of_local (localContractible_of_quasiSober_extremallyDisconnected
    (X := SeparationQuotient X) ((KolmogorovQuotient.openComponents_iff (X := X)).2 h))
  have : LocallyPathConnectedSpace (SeparationQuotient X) := by_contra fun hn ↦
    ForbiddenTriples.a5_2 (SeparationQuotient X) this hn
  have := TotallyPathDisconnectedSpace.discreteTopology (X := SeparationQuotient X)
  exact QuotientCoverTests.partition_clauses.2 this

/-- A radial extremally disconnected `R₁` space has a partition topology. -/
theorem partitionTopology_of_radial_extremallyDisconnected [RadialSpace X]
    [ExtremallyDisconnected X] [R1Space X] : PartitionTopologySpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.radialSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := RadialExtremal.locallyConnected (X := SeparationQuotient X)
  exact partitionTopology_of_openComponents_extremallyDisconnected
    ((KolmogorovQuotient.openComponents_iff (X := X)).1 components_of_local)

/-- A separable `R₀` P-space has a partition topology. -/
theorem partitionTopology_of_separable_pSpace [SeparableSpace X] [PSpace X] [R0Space X]
    : PartitionTopologySpace X := by
  have := quotientT1 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := (KolmogorovQuotient.separableSpace_iff (X := X)).2 inferInstance
  have := countableSetsClosed_of_t1_pSpace (X := SeparationQuotient X)
  have := CountableSetsClosed.countable (X := SeparationQuotient X)
  have := PSpace.countableDenseHomogeneousSpace_of_t1Space (X := SeparationQuotient X)
  exact QuotientCoverTests.partition_clauses.2 (by_contra fun hn ↦
    HomeoGroups.countable_not_discrete_not_cdh hn inferInstance)

/-- An ultranormal `R₀` space whose components are open has a partition topology. -/
theorem partitionTopology_of_openComponents_ultranormal (h : OpenComponents X) [UltranormalSpace X]
    [R0Space X] : PartitionTopologySpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.ultranormal_iff (X := X)).2 inferInstance
  have := strong_of_ultranormal (X := SeparationQuotient X)
  have := normal_of_ultranormal (X := SeparationQuotient X)
  have := totallySeparated_of_functional_strong (X := SeparationQuotient X)
  exact QuotientCoverTests.partition_clauses.2 (by_contra fun hn ↦
    ForbiddenTriples.a2_2 (SeparationQuotient X)
      ((KolmogorovQuotient.openComponents_iff (X := X)).2 h) inferInstance hn)

/-- A normal pseudocompact `R₀` space is countably compact. -/
theorem countablyCompactSpace_of_normal_pseudocompact [NormalSpace X] [PseudocompactSpace X]
    [R0Space X] : CountablyCompactSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.normalSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.pseudocompactSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.countablyCompactSpace_iff (X := X)).1
    (countablyCompactSpace_of_limitPointCompact
    (limitPointCompact_of_normalSpace_of_pseudocompactSpace (X := SeparationQuotient X)))

/-- A countably compact perfectly normal space is hereditarily collectionwise normal. -/
theorem hereditarilyCollectionwiseNormalSpace_of_countablyCompact [CountablyCompactSpace X]
    [PerfectlyNormalSpace X] : HereditarilyCollectionwiseNormalSpace X := by
  have := r0Space_of_perfectlyNormalSpace (X := X)
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.countablyCompactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.perfectlyNormalSpace_iff (X := X)).2 inferInstance
  have := GDeltaSpace.of_perfectlyNormal (X := SeparationQuotient X)
  have := GDeltaSpace.countableSpread (X := SeparationQuotient X) (fun s hs ↦
    limitPointCompact_of_countablyCompactSpace (X := SeparationQuotient X) s
      fun hf ↦ hs hf.countable)
  exact (KolmogorovQuotient.hereditarilyCollectionwiseNormalSpace_iff (X := X)).1
    hereditaryCollectionwiseNormal_of_spread

/-- A completely regular F-space is aspherical. -/
theorem asphericalSpace_of_completelyRegular_fSpace [CompletelyRegularSpace X] [FSpace X] :
    AsphericalSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.completelyRegularSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.fSpace_iff (X := X)).2 inferInstance
  have := by_contra fun hn ↦
    ForbiddenTriples.f1_1 (SeparationQuotient X) inferInstance inferInstance hn
  exact (KolmogorovQuotient.asphericalSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.asphericalSpace

/-- A completely regular F-space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace_of_completelyRegular_fSpace [CompletelyRegularSpace X]
    [FSpace X] : FiniteFundamentalGroupSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.completelyRegularSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.fSpace_iff (X := X)).2 inferInstance
  have := by_contra fun hn ↦
    ForbiddenTriples.f1_1 (SeparationQuotient X) inferInstance inferInstance hn
  exact (KolmogorovQuotient.finiteFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace

/-- A completely regular F-space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_completelyRegular_fSpace [CompletelyRegularSpace X]
    [FSpace X] : TorsionFreeFundamentalGroupSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.completelyRegularSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.fSpace_iff (X := X)).2 inferInstance
  have := by_contra fun hn ↦
    ForbiddenTriples.f1_1 (SeparationQuotient X) inferInstance inferInstance hn
  exact (KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace

/-- A `k_ω₁` space in which closed sets are `Gδ` has density at most the continuum. -/
theorem densityAtMostContinuum_of_kOmega_gDelta (h : CompactTests.KOmega false X) [GDeltaSpace X] :
    Cardinals.density X ≤ 𝔠 := by
  have := GDeltaSpace.r0 (X := X)
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.gDeltaSpace_iff (X := X)).2 inferInstance
  have : CountableSpread (SeparationQuotient X) := by_contra fun hn ↦
    ForbiddenTriples.T122 (SeparationQuotient X) hn this
      ((KolmogorovQuotient.kOmega_iff (X := X)).2 h)
  exact (KolmogorovQuotient.densityAtMostContinuum_iff (X := X)).1
    (SmallDensity.of_card (PiBounds.spread GDeltaSpace.points))

/-- A k-Rothberger space in which closed sets are `Gδ` has density at most the
continuum. -/
theorem densityAtMostContinuum_of_kRothberger_gDelta (h : Wins .compact .one .sequence X)
    [GDeltaSpace X] : Cardinals.density X ≤ 𝔠 := by
  have := GDeltaSpace.r0 (X := X)
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.gDeltaSpace_iff (X := X)).2 inferInstance
  have := menger_lindelof ((QuotientCoverTests.wins_iff (X := X)).2 h).finite.point_finite
  have := GDeltaSpace.hereditarilyLindelof (X := SeparationQuotient X)
  have := countableSpread_of_hereditarilyLindelof (X := SeparationQuotient X)
  exact (KolmogorovQuotient.densityAtMostContinuum_iff (X := X)).1
    (SmallDensity.of_card (PiBounds.spread GDeltaSpace.points))

/-- A Markov Rothberger `R₀` space is countable-dimensional. -/
theorem countableDimensional_of_markovRothberger (h : Wins .point .one .current X) [R0Space X]
    : CountableDimensionalSpace X := by
  have := quotientT1 (X := X)
  have : Countable (SeparationQuotient X) := by_contra fun hn ↦
    ForbiddenTriples.k10_1 (X := SeparationQuotient X) inferInstance
      ((QuotientCoverTests.wins_iff (X := X)).2 h) hn
  exact (KolmogorovQuotient.countableDimensional_iff (X := X)).1
    (countableDimensionalSpace_of_countable)

/-- A compact proximal space embeds in a W-group. -/
theorem embedsInWGroup_of_compact_proximal [CompactSpace X] [ProximalSpace X]
    : EmbedsInWGroup X := by
  have := ProximalSpace.completelyRegular (X := X)
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.proximal_iff (X := X)).2 inferInstance
  have := ProximalSpace.collectionwise (A := SeparationQuotient X)
  have := collectionwiseHausdorff_of_collectionwise (X := SeparationQuotient X)
  have := CollectionwiseHausdorffSpace.t2Space (X := SeparationQuotient X)
  have := CorsonGames.proximal (X := SeparationQuotient X)
  exact (KolmogorovQuotient.embedsInWGroup_iff (X := X)).1 PointGames.corson_group

/-- A compact space that embeds in a W-group is proximal. -/
theorem proximalSpace_of_compact_embedsInWGroup [CompactSpace X] [EmbedsInWGroup X]
    : ProximalSpace X := by
  have := EmbedsInWGroup.completelyRegular (X := X)
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.embedsInWGroup_iff (X := X)).2 inferInstance
  have := EmbedsInWGroup.completelyRegular (X := SeparationQuotient X)
  have := CorsonGames.group (X := SeparationQuotient X)
  exact (KolmogorovQuotient.proximal_iff (X := X)).1 PointGames.corson_proximal

/-- A weakly locally compact, locally connected pseudometrizable space is locally path connected. -/
theorem locallyPathConnectedSpace_of_pseudoMetrizable [PseudoMetrizableSpace X]
    [WeaklyLocallyCompactSpace X] [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  have := (metrizableSpace_iff_pseudoMetrizableSpace (X := X)).2 ‹_›
  have := (KolmogorovQuotient.weaklyLocallyCompactSpace_iff (X := X)).2 ‹_›
  have := (KolmogorovQuotient.locallyConnectedSpace_iff (X := X)).2 ‹_›
  have := isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
    (X := SeparationQuotient X)
  exact (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := X)).1
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

end QuotientImplications

end TopologyByExample
