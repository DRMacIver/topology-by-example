/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.SeparationSequences
public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Spaces.BaseLevels
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArtinianFiniteUnit
public import TopologyByExample.Theorems.ArtinianHomotopy
public import TopologyByExample.Theorems.ArtinianQuotient
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.ChoquetPiRegions
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoherentLimitsSelection
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactCircleCriteria
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.CompactLayerCharts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.ContactWeight
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.DendriteCriteria
public import TopologyByExample.Theorems.DendriteLocal
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DimensionCardinality
public import TopologyByExample.Theorems.DimensionSmallClasses
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HereditaryCccLindelof
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.K2Patch
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KThreeSequential
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LeafBundle023
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.LindelofCoherentCore
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.NetworkCompactTests
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PeanoRecognitionLocal
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.QuotientCoherence
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.QuotientCoverTests
public import TopologyByExample.Theorems.QuotientDimensionOne
public import TopologyByExample.Theorems.QuotientFiniteDimension
public import TopologyByExample.Theorems.QuotientFunctionSets
public import TopologyByExample.Theorems.QuotientLocalHomotopy
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.RadialExtremal
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.TightP
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle041
public import TopologyByExample.Theorems.TinyBundle049
public import TopologyByExample.Theorems.TinyBundle067
public import TopologyByExample.Theorems.TinyBundle072
public import TopologyByExample.Theorems.UltrametricPairs
public import TopologyByExample.Theorems.VectorQuotient

/-!
# Separation theorems without `T₀`

Theorems usually stated for `T₀`, `T₁`, Hausdorff or metrisable spaces that hold for all
`R₀`, `R₁` or pseudometrisable spaces: the hypotheses pass to the Kolmogorov quotient, the
separated theorem applies there, and the conclusion passes back.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

universe u

namespace TopologyByExample

open KolmogorovQuotient QuotientCoverTests CoverGames LocalHomotopy

variable {X : Type u} [TopologicalSpace X]

namespace KolmogorovQuotient

/-- A space is pseudometrisable iff its Kolmogorov quotient is metrisable. -/
theorem metrizableSpace_iff_pseudoMetrizableSpace :
    MetrizableSpace (SeparationQuotient X) ↔ PseudoMetrizableSpace X := by
  constructor
  · intro _
    exact SeparationQuotient.isInducing_mk.pseudoMetrizableSpace
  · intro _
    have : PseudoMetrizableSpace (SeparationQuotient X) :=
      isInducing_mkSection.pseudoMetrizableSpace
    infer_instance

/-- Clause form of `metrizableSpace_iff_pseudoMetrizableSpace`. -/
theorem metrizableSpace_iff_pseudoMetrizableSpace_clause :
    (PseudoMetrizableSpace X → MetrizableSpace (SeparationQuotient X)) ∧
    (MetrizableSpace (SeparationQuotient X) → PseudoMetrizableSpace X) :=
  ⟨metrizableSpace_iff_pseudoMetrizableSpace.2, metrizableSpace_iff_pseudoMetrizableSpace.1⟩

/-- The Kolmogorov quotient preserves and reflects countable π-weight. -/
theorem countablePiWeight_iff :
    CountablePiWeight (SeparationQuotient X) ↔ CountablePiWeight X := by
  constructor
  · intro ⟨⟨B, ⟨hn, hb⟩, hc⟩⟩
    refine ⟨⟨(fun s ↦ SeparationQuotient.mk ⁻¹' s) '' B, ⟨?_, ?_⟩, hc.image _⟩⟩
    · rintro _ ⟨s, hs, rfl⟩
      obtain ⟨ho, hne⟩ := hn s hs
      exact ⟨ho.preimage SeparationQuotient.continuous_mk,
        hne.preimage SeparationQuotient.surjective_mk⟩
    · intro U hU hne
      obtain ⟨s, hs, hsub⟩ :=
        hb _ (SeparationQuotient.isOpenMap_mk U hU) (hne.image _)
      refine ⟨_, ⟨s, hs, rfl⟩, ?_⟩
      rw [← SeparationQuotient.preimage_image_mk_open hU]
      exact preimage_mono hsub
  · intro h
    exact CountablePiWeight.map SeparationQuotient.isOpenMap_mk SeparationQuotient.continuous_mk
      SeparationQuotient.surjective_mk

end KolmogorovQuotient

namespace QuotientImplications

/-- The quotient of an `R₀` space is `T₁`. -/
private theorem quotientT1 [R0Space X] : T1Space (SeparationQuotient X) :=
  t1Space_iff_r0Space.2 inferInstance

/-- The quotient of an `R₁` space is Hausdorff. -/
private theorem quotientT2 [R1Space X] : T2Space (SeparationQuotient X) :=
  t2Space_iff_r1Space.2 inferInstance

/-- A `k_ω₁` `R₁` space is paracompact. -/
theorem paracompactSpace_of_kOmega (h : CompactTests.KOmega false X) [R1Space X]
    : ParacompactSpace X := by
  have := quotientT2 (X := X)
  have := kcSquare_of_t2Space (X := SeparationQuotient X)
  exact (KolmogorovQuotient.paracompactSpace_iff (X := X)).1 (by_contra fun hn ↦
    ForbiddenTriples.T768 (SeparationQuotient X) ((KolmogorovQuotient.kOmega_iff (X := X)).2 h)
      this hn)

/-- An `R₀` P-space is well-filtered. -/
theorem wellFilteredSpace_of_pSpace [PSpace X] [R0Space X] : WellFilteredSpace X := by
  have := quotientT1 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := anticompactSpace_of_pSpace_of_t1Space (X := SeparationQuotient X)
  exact (KolmogorovQuotient.wellFilteredSpace_iff (X := X)).1 anticompact_wellFilteredSpace

/-- A compact `R₁` space has connected quasicomponents. -/
theorem connectedQuasicomponents_of_compact [CompactSpace X] [R1Space X]
    : ConnectedQuasicomponents X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.connectedQuasicomponents_iff (X := X)).1
    (ConnectedQuasicomponents.of_compact)

/-- An `R₀` P-space is coherent. -/
theorem coherentSpace_of_pSpace [PSpace X] [R0Space X] : CoherentSpace X := by
  have := quotientT1 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := anticompactSpace_of_pSpace_of_t1Space (X := SeparationQuotient X)
  have := kcSpace_of_anticompactSpace_of_t1Space (X := SeparationQuotient X)
  exact (KolmogorovQuotient.coherentSpace_iff (X := X)).1 coherentSpace_of_kcSpace

/-- A countably compact `R₁` space is collectionwise Hausdorff. -/
theorem collectionwiseHausdorffSpace_of_countablyCompact [CountablyCompactSpace X] [R1Space X]
    : CollectionwiseHausdorffSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.countablyCompactSpace_iff (X := X)).2 inferInstance
  exact KolmogorovQuotient.collectionwiseHausdorffSpace collectionwiseHausdorff_of_countablyCompact

/-- A Lindelöf `R₁` P-space is normal. -/
theorem normalSpace_of_pSpace_lindelof [PSpace X] [LindelofSpace X] [R1Space X]
    : NormalSpace X := by
  have := quotientT2 (X := X)
  have := (QuotientCoverTests.pSpace_iff (X := X)).2 ‹PSpace X›
  have := (KolmogorovQuotient.lindelofSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.normalSpace_iff (X := X)).1 PSpace.normalSpace_of_lindelofSpace

/-- An extremally disconnected `R₁` space is aspherical. -/
theorem asphericalSpace_of_extremallyDisconnected [ExtremallyDisconnected X] [R1Space X]
    : AsphericalSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := seq_of_local_ed (X := SeparationQuotient X)
  exact (KolmogorovQuotient.asphericalSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.asphericalSpace

/-- An extremally disconnected `R₁` space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace_of_extremallyDisconnected [ExtremallyDisconnected X] [R1Space X]
    : FiniteFundamentalGroupSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := seq_of_local_ed (X := SeparationQuotient X)
  exact (KolmogorovQuotient.finiteFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace

/-- An extremally disconnected `R₁` space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_extremallyDisconnected [ExtremallyDisconnected X]
    [R1Space X] : TorsionFreeFundamentalGroupSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := seq_of_local_ed (X := SeparationQuotient X)
  exact (KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace

/-- An extremally disconnected `R₁` space is α₁. -/
theorem alphaOne_of_extremallyDisconnected [ExtremallyDisconnected X] [R1Space X]
    : Alpha.Space .one X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := seq_of_local_ed (X := SeparationQuotient X)
  exact (KolmogorovQuotient.alphaOne_iff (X := X)).1 (Alpha.of_no_sequence
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence)

/-- An extremally disconnected `R₁` space has connected quasicomponents. -/
theorem connectedQuasicomponents_of_extremallyDisconnected [ExtremallyDisconnected X] [R1Space X]
    : ConnectedQuasicomponents X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := ExtremallyDisconnected.totallySeparatedSpace (X := SeparationQuotient X)
  exact (KolmogorovQuotient.connectedQuasicomponents_iff (X := X)).1
    ConnectedQuasicomponents.of_totallySeparated

/-- A compact hereditarily paracompact `R₁` space is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_of_compact_hereditarilyParacompact [CompactSpace X]
    [HereditarilyParacompactSpace X] [R1Space X] : FrechetUrysohnSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.hereditarilyParacompactSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.frechetUrysohnSpace_iff (X := X)).1
    CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn

/-- An `R₀` space with no nontrivial convergent sequence has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace_of_no_sequence (h : ¬HasNontrivialConvergentSequence X)
    [R0Space X] : FiniteFundamentalGroupSpace X := by
  have := quotientT1 (X := X)
  have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    (X := SeparationQuotient X) (fun hq ↦ h (KolmogorovQuotient.hasNontrivialConvergentSequence hq))
  exact (KolmogorovQuotient.finiteFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace

/-- An `R₀` space with no nontrivial convergent sequence has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_no_sequence (h : ¬HasNontrivialConvergentSequence X)
    [R0Space X] : TorsionFreeFundamentalGroupSpace X := by
  have := quotientT1 (X := X)
  have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    (X := SeparationQuotient X) (fun hq ↦ h (KolmogorovQuotient.hasNontrivialConvergentSequence hq))
  exact (KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace

/-- An `R₀` space with no nontrivial convergent sequence is aspherical. -/
theorem asphericalSpace_of_no_sequence (h : ¬HasNontrivialConvergentSequence X) [R0Space X]
    : AsphericalSpace X := by
  have := quotientT1 (X := X)
  have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    (X := SeparationQuotient X) (fun hq ↦ h (KolmogorovQuotient.hasNontrivialConvergentSequence hq))
  exact (KolmogorovQuotient.asphericalSpace_iff (X := X)).1
    TotallyPathDisconnectedSpace.asphericalSpace

/-- A second-countable σ-compact `R₁` space is developable. -/
theorem developable_of_sigmaCompact [SecondCountableTopology X] [SigmaCompactSpace X] [R1Space X]
    : Develop.Developable X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.secondCountableTopology_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.sigmaCompactSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.developable_iff (X := X)).1 Develop.sigma

/-- A strongly Choquet Rothberger `R₁` space with the countable chain condition has
countable π-weight. -/
theorem countablePiWeight_of_rothberger_choquet
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hr : Wins .point .one .sequence X) [StronglyChoquetSpace X] [R1Space X]
    : CountablePiWeight X := by
  have := quotientT2 (X := X)
  have := SemiHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := (KolmogorovQuotient.stronglyChoquet_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.countablePiWeight_iff (X := X)).1
    (CountablePiWeight.of_choquet_semiHausdorff ((QuotientCoverTests.wins_iff (X := X)).2 hr)
    ((KolmogorovQuotient.countableChainCondition_iff (X := X)).2 h))

/-- A compact, sequentially compact `R₁` space with the countable chain condition has weight
at most the continuum. -/
theorem weightAtMostContinuum_of_compact_seqCompact
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    [CompactSpace X] [SeqCompactSpace X] [R1Space X] : WeightAtMostContinuum X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.seqCompactSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.weightAtMostContinuum_iff (X := X)).1
    (CompactHausdorff.compact_t2_seqCompact_ccc_weightAtMostContinuum
      ((KolmogorovQuotient.countableChainCondition_iff (X := X)).2 h))

/-- A compact completely normal sequential `R₀` space is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_of_compact_completelyNormal [CompactSpace X] [CompletelyNormalSpace X]
    [SequentialSpace X] [R0Space X] : FrechetUrysohnSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.completelyNormalSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.sequentialSpace_iff (X := X)).2 inferInstance
  have : T2Space (SeparationQuotient X) := inferInstance
  exact (KolmogorovQuotient.frechetUrysohnSpace_iff (X := X)).1
    CompactHausdorff.compact_t2_completelyNormal_sequential_frechetUrysohn

/-- A compact `R₁` space with the countable chain condition and no copy of `βℕ` has weight at
most the continuum. -/
theorem weightAtMostContinuum_of_compact_not_containsBetaNat
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hb : ¬ContainsBetaNat X) [CompactSpace X] [R1Space X] : WeightAtMostContinuum X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.weightAtMostContinuum_iff (X := X)).1
    (CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum
      ((KolmogorovQuotient.countableChainCondition_iff (X := X)).2 h)
        (mt (KolmogorovQuotient.containsBetaNat_iff (X := X)).1 hb))

/-- A compact, locally path-connected, semilocally simply connected `R₁` space has finitely
generated fundamental groups. -/
theorem finitelyGeneratedFundamentalGroupSpace_of_compact (h : SemiSimple X) [CompactSpace X]
    [LocallyPathConnectedSpace X] [R1Space X] : FinitelyGeneratedFundamentalGroupSpace X := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.compactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.finitelyGeneratedFundamentalGroupSpace_iff (X := X)).1
    (PolishSpaces.fg_of_compact_semiSimple ((KolmogorovQuotient.semiSimple_iff (X := X)).2 h))

/-- A hereditarily Lindelöf, coherent, core-compact `R₀` space is locally compact. -/
theorem locallyCompactSpace_of_hereditarilyLindelof [HereditarilyLindelofSpace X] [CoherentSpace X]
    [CoreCompactSpace X] [R0Space X] : LocallyCompactSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.coherentSpace_iff (X := X)).2 inferInstance
  have := (QuotientCoverTests.coreCompact_iff (X := X)).2 inferInstance
  have := dSpace_of_t1Space (X := SeparationQuotient X)
  have := (KolmogorovQuotient.hereditarilyLindelofSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.locallyCompactSpace_iff (X := X)).1
    LindelofCoherentCore.locallyCompact_of_dSpace

/-- A first-countable, coherent, core-compact `R₀` space is locally compact. -/
theorem locallyCompactSpace_of_firstCountable [FirstCountableTopology X] [CoherentSpace X]
    [CoreCompactSpace X] [R0Space X] : LocallyCompactSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.coherentSpace_iff (X := X)).2 inferInstance
  have := (QuotientCoverTests.coreCompact_iff (X := X)).2 inferInstance
  have := dSpace_of_t1Space (X := SeparationQuotient X)
  have := (KolmogorovQuotient.firstCountableTopology_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.locallyCompactSpace_iff (X := X)).1
    CoherentFirstLocal.locallyCompactSpace_of_dSpace

/-- A coherent, core-compact `R₀` W-space is locally compact. -/
theorem locallyCompactSpace_of_wSpace [WSpace X] [CoherentSpace X] [CoreCompactSpace X] [R0Space X]
    : LocallyCompactSpace X := by
  have := quotientT1 (X := X)
  have := (KolmogorovQuotient.coherentSpace_iff (X := X)).2 inferInstance
  have := (QuotientCoverTests.coreCompact_iff (X := X)).2 inferInstance
  have := dSpace_of_t1Space (X := SeparationQuotient X)
  have := (KolmogorovQuotient.wSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.locallyCompactSpace_iff (X := X)).1
    locallyCompactSpace_of_coherent_coreCompact_dSpace_wSpace

/-- A nonempty first-countable zero-dimensional space admits an H-space structure. -/
theorem admitsHSpace_of_firstCountable [Nonempty X] [FirstCountableTopology X]
    [ZeroDimensionalSpace X] : AdmitsHSpaceStructure X := by
  have := (KolmogorovQuotient.firstCountableTopology_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.zeroDimensionalSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.admitsHSpace_iff (X := X)).1
    admitsHSpace_of_firstCountable_zeroDimensional

/-- A nonempty zero-dimensional T₁ space whose points are `Gδ` admits an H-space structure. -/
theorem admitsHSpace_of_gdelta_point [Nonempty X] [T1Space X] [ZeroDimensionalSpace X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) : AdmitsHSpaceStructure X := by
  obtain ⟨e⟩ := ‹Nonempty X›
  obtain ⟨V, hVo, hV⟩ := (h e).eq_iInter_nat
  have aux (n : ℕ) : ∃ U : Set X, IsClopen U ∧ e ∈ U ∧ U ⊆ V n := by
    have he : e ∈ ⋂ n, V n := hV.subset (mem_singleton e)
    obtain ⟨U, hu, heu, huv⟩ := exists_isClopen_mem_of_isOpen (hVo n) (mem_iInter.1 he n)
    exact ⟨U, hu, heu, huv⟩
  choose U hu he hs using aux
  refine admitsHSpace_of_clopen_sequence e U hu he fun x hx ↦ ?_
  by_contra hc
  push Not at hc
  have : x ∈ ⋂ n, V n := mem_iInter.2 fun n ↦ hs n (hc n)
  exact hx (hV.symm.subset this)

/-- A separable, locally path-connected, semilocally simply connected pseudometrisable space
of dimension at most one is locally contractible. -/
theorem localContractible_of_dimAtMostOne (h : SemiSimple X) [PseudoMetrizableSpace X]
    [SeparableSpace X] [DimAtMostOneSpace X] [LocallyPathConnectedSpace X]
    : LocalContractible X := by
  have := (metrizableSpace_iff_pseudoMetrizableSpace (X := X)).2 inferInstance
  have := (KolmogorovQuotient.separableSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.dimAtMostOneSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.localContractible_iff (X := X)).1
    (LocalHomotopy.localContractible_of_semiSimple
      ((KolmogorovQuotient.semiSimple_iff (X := X)).2 h))

/-- An aspherical, finite-dimensional, semilocally simply connected pseudometrisable space has
torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_finiteDimensional (h : SemiSimple X)
    [PseudoMetrizableSpace X] [AsphericalSpace X] [FiniteDimensionalSpace X]
    : TorsionFreeFundamentalGroupSpace X := by
  have := (metrizableSpace_iff_pseudoMetrizableSpace (X := X)).2 inferInstance
  have := (KolmogorovQuotient.asphericalSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.finiteDimensional_iff (X := X)).2 inferInstance
  have hs := (KolmogorovQuotient.semiSimple_iff (X := X)).2 h
  have := ProximalSpace.of_pseudometrizable (X := SeparationQuotient X)
  have := ProximalSpace.collectionwise (A := SeparationQuotient X)
  have := ProximalSpace.countablyParacompact (A := SeparationQuotient X)
  have := collectionwiseHausdorff_of_collectionwise (X := SeparationQuotient X)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := SeparationQuotient X)
  have := SigmaLocallyFiniteBase.metaLindelof (X := SeparationQuotient X)
  exact (KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff (X := X)).1 (by
    exact CWComplexes.CyclicChains.BasedLoops.cwh_meta hs)

/-- An extremally disconnected `R₁` space with finitely generated homology has only finitely
many open sets. -/
theorem finiteOpens_of_finitelyGeneratedHomology [ExtremallyDisconnected X]
    [FinitelyGeneratedHomologySpace X] [R1Space X] : Finite (Opens X) := by
  have := quotientT2 (X := X)
  have := (KolmogorovQuotient.extremallyDisconnected_iff (X := X)).2 inferInstance
  have := LocallyHausdorffSpace.of_t2 (X := SeparationQuotient X)
  have := seq_of_local_ed (X := SeparationQuotient X)
  have := (KolmogorovQuotient.finitelyGeneratedHomologySpace_iff (X := X)).2 inferInstance
  have := TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology
    (X := SeparationQuotient X)
  exact (KolmogorovQuotient.finiteOpens_iff (X := X)).1 inferInstance

/-- A countable-dimensional, hereditarily paracompact space of countable π-character with the
countable chain condition has weight at most the continuum. -/
theorem weightAtMostContinuum_of_countableDimensional
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    [CountableDimensionalSpace X] [CountablePiCharacter X] [HereditarilyParacompactSpace X]
    : WeightAtMostContinuum X := by
  have := (KolmogorovQuotient.countableDimensional_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.countablePiCharacter_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.hereditarilyParacompactSpace_iff (X := X)).2 inferInstance
  have hq := (KolmogorovQuotient.countableChainCondition_iff (X := X)).2 h
  have := hereditarilyLindelof_of_ccc_hp hq
  exact (KolmogorovQuotient.weightAtMostContinuum_iff (X := X)).1
    (HereditarilyParacompactSpace.weight_of_countableDimensional
    hq SpreadDimension.lindelof_t0)

/-- A nonempty, connected, separable, locally path-connected pseudometrisable space of
dimension at most one with trivial first homology is contractible. -/
theorem contractibleSpace_of_dimAtMostOne [Nonempty X] [PreconnectedSpace X]
    [PseudoMetrizableSpace X] [SeparableSpace X] [DimAtMostOneSpace X] [LocallyPathConnectedSpace X]
    [TrivialFirstHomologySpace X] : ContractibleSpace X := by
  have := (metrizableSpace_iff_pseudoMetrizableSpace (X := X)).2 inferInstance
  have := (KolmogorovQuotient.preconnectedSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.separableSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.dimAtMostOneSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.trivialFirstHomologySpace_iff (X := X)).2 inferInstance
  exact (KolmogorovQuotient.contractible_iff (X := X)).1
    (DendriteCriteria.contractible_of_trivial (not_isEmpty_of_nonempty _))

end QuotientImplications

end TopologyByExample
