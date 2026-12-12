/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
@[expose] public section
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
theorem fact1 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
theorem fact2 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
theorem fact3 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
theorem fact4 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact3 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact5 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact6 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic75 _ _ _ _ _ fact0 fact1 fact2 fact5 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4))
theorem fact7 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic37 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact8 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic37 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact9 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic6 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact10 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact11 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
theorem fact12 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
theorem fact13 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 _ _ _ fact12 fact7 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact14 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact3 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact15 : ¬(Countable TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact16 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic76 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact17 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 _ _ _ fact1 fact4 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact18 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ fact17 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact19 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact13 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact20 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact3 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact21 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic18 _ _ _ fact11 fact20 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact22 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact23 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic41 _ _ _ _ fact1 fact22 fact7 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact24 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic93 _ _ _ _ fact0 fact10 fact2 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact25 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic12 _ _ _ fact22 fact24 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2))
theorem fact26 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic38 _ _ _ fact25 fact18 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact27 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact3 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact28 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 _ _ _ fact2 fact8 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact29 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact30 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact31 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact32 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact33 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h56 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h55 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) fact8 h56
  exact h55
theorem fact34 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact35 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic26 _ _ _ fact32 fact27 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact36 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic86 _ _ _ fact6 fact2 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact37 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic77 _ _ _ _ fact1 fact2 fact36 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact38 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 _ _ _ fact11 fact30 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic35 _ _ _ _ fact34 fact2 fact38 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact40 : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact16 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact41 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
theorem fact42 : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic37 _ _ fact41 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact43 : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
theorem fact44 : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic37 _ _ fact41 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact45 : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
theorem fact46 : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
theorem fact47 : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact48 : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic94 _ _ _ _ _ fact43 fact45 fact47 fact42 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h4 := h4))
theorem fact49 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ fact48 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact50 : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic86 _ _ _ fact41 fact45 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact51 : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic34 _ _ _ fact43 fact50 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact52 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic76 _ _ fact41 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact53 : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
theorem fact54 : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact53 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact55 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
theorem fact56 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic40 _ _ _ fact54 fact55 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact57 : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact44 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact58 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ fact57 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact59 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic18 _ _ _ fact47 fact58 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact60 : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ fact53 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact61 : T1Space TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact62 : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic41 _ _ _ _ fact43 fact61 fact42 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact63 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic29 _ _ _ fact45 fact44 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact64 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact52 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact65 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h108 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h107 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) fact44 h108
  exact h107
theorem fact66 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic77 _ _ _ _ fact43 fact45 fact50 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact67 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic34 _ _ _ fact43 fact50 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact68 : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact52 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact69 : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
theorem fact70 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
theorem fact71 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact72 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact73 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact74 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
theorem fact75 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic14 _ _ _ _ fact72 fact73 fact74 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3))
theorem fact76 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
theorem fact77 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic24 _ _ _ fact76 fact73 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact78 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
theorem fact79 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact80 : ¬(Countable TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact74 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact81 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact82 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic95 _ _ _ _ _ fact72 fact73 fact81 fact75 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact83 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact84 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact85 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact86 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact87 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact86 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact88 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic18 _ _ _ fact72 fact87 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact89 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact82 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact90 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic13 _ _ _ fact81 fact88 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact91 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic19 _ _ _ fact73 fact90 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact92 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic20 _ _ _ _ _ fact72 fact73 fact87 fact79 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact93 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact94 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic41 _ _ _ _ fact72 fact93 fact75 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition95 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := by
  have h158 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  exact h158
theorem fact96 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h159 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition95
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact97 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic22 _ _ _ fact93 fact90 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
theorem fact98 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact99 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic69 _ _ _ _ fact73 fact98 fact75 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact100 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact99 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact101 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact86 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact102 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h172 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h171 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic30 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) fact84 fact94 h172
  exact h171
theorem fact103 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact94 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact104 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact105 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact85 fact94 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact106 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact78 fact101 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact107 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35 _ _ _ _ fact104 fact73 fact106 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact108 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic27 _ _ _ fact83 fact85 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact109 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact78 fact88 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact110 : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact109 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact111 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact112 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
theorem fact113 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact114 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h190 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h189 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact113 h190
    exact h189
theorem fact115 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
theorem fact116 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact117 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
theorem fact118 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact114 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact119 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
theorem fact120 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic29 _ _ _ fact119 fact111 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact121 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
theorem fact122 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
theorem fact123 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic16 _ _ _ _ fact112 fact121 fact122 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact124 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic66 _ _ _ _ fact112 fact121 fact111 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact125 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h202 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h199 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic17 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact113 fact124 h202
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact126 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h204 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h203 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact113 fact124 h204
  exact h203
theorem fact127 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact128 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ fact125 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact129 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ fact120 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact130 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact131 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact130 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact132 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic19 _ _ _ fact121 fact131 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact133 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic59 _ _ _ _ fact116 fact121 fact130 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact134 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic46 _ _ fact130 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact135 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic67 _ _ _ _ fact121 fact119 fact111 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact136 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic9 _ _ fact135 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact137 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h224 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h223 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic68 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact112 fact113 fact124 h224
  exact h223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact138 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h228 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h227 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) fact113 h228
    exact h227
theorem fact139 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic69 _ _ _ _ fact121 fact138 fact111 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact140 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic9 _ _ fact139 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact141 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ fact124 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact142 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 _ _ _ fact127 fact124 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact143 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h236 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h235 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic27 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) fact113 fact127 h236
    exact h235
theorem fact144 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
theorem fact145 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact146 : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
theorem fact147 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
theorem fact148 : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
theorem fact149 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic75 _ _ _ _ _ fact145 fact146 fact147 fact148 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4))
theorem fact150 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic37 _ _ fact149 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact151 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic37 _ _ fact149 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact152 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic6 _ _ _ fact144 fact147 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact153 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic18 _ _ _ fact146 fact148 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact154 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic38 _ _ _ fact152 fact153 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact155 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ fact154 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact156 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
theorem fact157 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic76 _ _ fact149 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact158 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
theorem fact159 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
theorem fact160 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic19 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact161 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic21 _ _ _ fact146 fact160 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact162 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic18 _ _ _ fact156 fact161 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
theorem fact163 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ fact154 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact164 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic37 _ _ fact152 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact165 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic68 _ _ _ _ fact146 fact147 fact154 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact166 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ fact159 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact167 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic8 _ _ fact151 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact168 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic38 _ _ _ fact152 fact148 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact169 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic77 _ _ _ _ fact146 fact147 fact168 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact170 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic29 _ _ _ fact152 fact153 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact171 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic11 _ _ _ fact144 fact147 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact172 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact173 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact174 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic28 _ _ _ _ fact147 fact172 fact173 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact175 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact176 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact177 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact178 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact179 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact180 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic14 _ _ _ _ fact177 fact178 fact179 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition181 : Nonempty (ℕ → Bool) := by
  have h294 : Nonempty (ℕ → Bool) := inferInstance
  exact h294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition182 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h296 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h296
theorem fact183 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h295 : Nonempty (ℕ → Bool) := condition181
  have _h297 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  propLogic96 _ _ _ fact180 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact184 : Finite Bool :=
  have h303 : Finite Bool := inferInstance
  let : Finite Bool := h303
  (by
    let X := Bool
    let h_finite := h303
    exact (inferInstance))
theorem fact185 : CompactSpace Bool :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact186 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact185 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact187 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact186 fact177 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact188 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact189 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact190 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact179 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact191 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic84 _ _ _ _ _ fact177 fact178 fact189 fact190 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact192 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ fact188 fact191 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact193 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact194 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact195 : T2Space Bool :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact196 : T1Space Bool :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact197 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact196 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact198 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact199 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact200 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact201 : FirstCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact200 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact202 : ¬(Subsingleton Bool) :=
  have h333 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h333
  (by
    let X := Bool
    let h_nontrivial := h333
    exact (not_subsingleton X))
theorem fact203 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact202 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact204 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic43 _ _ _ _ _ _ _ _ _ fact192 fact197 fact201 fact203 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact205 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact195 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact206 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact199 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact207 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact208 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact209 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact210 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact211 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact212 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic45 _ _ _ _ _ _ _ fact186 fact205 fact208 fact211 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact213 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic46 _ _ fact212 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact214 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic6 _ _ _ fact185 fact194 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact215 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact216 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem fact217 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact216 fact176 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact218 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact219 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic21 _ _ _ fact218 fact190 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact220 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h365 : Nonempty (ℕ → Bool) := condition181
  propLogic10 _ _ fact219 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact221 : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h368 : Nonempty (ℕ → Bool) := condition181
  propLogic10 _ _ fact191 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact222 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact223 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact205 fact178 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact224 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic29 _ _ _ fact223 fact204 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact225 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ fact219 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact226 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact225 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact227 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h381 : Nonempty (ℕ → Bool) := condition181
  have _h382 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  propLogic47 _ _ _ fact226 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact228 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic29 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact229 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ fact177 fact228 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact230 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h390 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h385 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic34 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) fact176 fact229 h390
  exact h385
theorem fact231 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h391 : Nonempty (ℕ → Bool) := condition181
  have _h392 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  propLogic49 _ _ _ _ _ fact177 fact230 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact232 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h395 : Nonempty (ℕ → Bool) := condition181
  propLogic10 _ _ fact192 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact233 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact234 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact202 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact235 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h402 : Nonempty (ℕ → Bool) := condition181
  have _h403 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  propLogic50 _ _ _ fact234 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact236 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h406 : Nonempty (ℕ → Bool) := condition181
  propLogic10 _ _ fact225 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact237 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic51 _ _ _ _ _ _ _ _ _ fact186 fact205 fact201 fact210 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact238 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact239 : SeqCompactSpace Bool :=
  propLogic11 _ _ _ fact185 fact238 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact240 : SeqCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact239 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact241 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 _ _ _ fact177 fact189 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact242 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact243 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h421 : Nonempty (ℕ → Bool) := condition181
  have _h422 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  propLogic96 _ _ _ fact179 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact244 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact245 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact244 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact246 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact247 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact248 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic32 _ _ _ _ fact247 fact178 fact189 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact249 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact245 fact248 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact250 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact251 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact252 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact253 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic92 _ _ _ fact251 fact252 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact254 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic10 _ _ fact253 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact255 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
theorem fact256 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic0 _ _ fact255 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
theorem fact257 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact258 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic10 _ _ fact257 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.RationalSequence)))
theorem fact259 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact260 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h447 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h446 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact254 h447
  exact h446
theorem fact261 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact262 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact263 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic61 _ _ fact262 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact264 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact265 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact266 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact267 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic64 _ _ _ fact265 fact266 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact268 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic24 _ _ _ fact265 fact266 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem fact269 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic27 _ _ _ fact251 fact268 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact270 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic65 _ _ _ _ fact266 fact265 fact269 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact271 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact272 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact273 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic28 _ _ _ _ fact265 fact272 fact266 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact274 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic73 _ _ _ fact273 fact266 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact275 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
theorem fact276 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
theorem fact277 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact278 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
theorem fact279 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact276 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact280 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic24 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact281 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
theorem fact282 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
theorem fact283 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact282 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact284 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact283 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact285 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic19 _ _ _ fact281 fact284 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact286 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic5 _ _ fact275 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact287 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
theorem fact288 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact287 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact289 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact288 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact290 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact276 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact291 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact292 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact293 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact294 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
theorem fact295 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact294 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact296 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact287 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact297 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
theorem fact298 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic13 _ _ _ fact290 fact295 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact299 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic19 _ _ _ fact279 fact298 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact300 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact283 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact301 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic20 _ _ _ _ _ fact277 fact279 fact300 fact286 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4))
theorem fact302 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact303 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic22 _ _ _ fact302 fact298 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2))
theorem fact304 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact288 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact305 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact306 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h513 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h510 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic34 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) fact276 fact305 h513
  exact h510
theorem fact307 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic21 _ _ _ fact293 fact282 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact308 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact309 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic27 _ _ _ fact291 fact293 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact310 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic31 _ _ _ _ fact277 fact279 fact275 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3))
theorem fact311 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact312 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h524 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h523 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact311 h524
    exact h523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition313 : Nonempty TopologyByExample.DoubleArrow := by
  have h525 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h525
theorem fact314 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h526 : Nonempty TopologyByExample.DoubleArrow := condition313
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact315 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h533 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h532 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact311 h533
    exact h532
theorem fact316 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact317 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h534 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h531 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic23 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact312 fact315 fact316 h534
    exact h531
theorem fact318 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact319 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact320 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact321 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact322 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact312 fact321 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact323 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact324 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic25 _ _ _ _ _ fact317 fact319 fact322 fact323 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact325 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact324 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact326 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact327 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic52 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact328 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact329 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem fact330 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic0 _ _ fact329 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact331 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic5 _ _ fact330 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
theorem fact332 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact331 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
theorem fact333 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact334 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic19 _ _ _ fact318 fact333 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact335 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic19 _ _ _ fact318 fact334 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact336 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact335 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact337 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic18 _ _ _ fact319 fact334 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact338 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact337 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact339 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h567 : Nonempty TopologyByExample.DoubleArrow := condition313
  propLogic85 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.DoubleArrow)))
theorem fact340 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact316 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact341 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact342 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h574 : Nonempty TopologyByExample.DoubleArrow := condition313
  propLogic52 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)))
theorem fact343 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic54 _ _ fact334 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact344 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact345 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h581 : Nonempty TopologyByExample.DoubleArrow := condition313
  propLogic85 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.DoubleArrow)))
theorem fact346 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic54 _ _ fact333 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact347 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact348 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact349 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact350 : SeqCompactSpace TopologyByExample.DoubleArrow :=
  propLogic27 _ _ _ fact348 fact349 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact351 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact350 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact352 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact353 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h598 : Nonempty TopologyByExample.DoubleArrow := condition313
  propLogic85 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
