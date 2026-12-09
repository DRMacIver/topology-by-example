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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalityBoundCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact2 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact3 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact4 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
theorem fact5 : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic72 _ _ _ _ fact2 fact3 fact4 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact6 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
theorem fact7 : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic34 _ _ _ fact6 fact3 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact8 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
theorem fact9 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact10 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
theorem fact11 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact12 : ¬(IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact13 : ¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic36 _ _ _ fact8 fact12 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact14 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic21 _ _ fact7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact15 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact16 : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact17 : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact18 : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact19 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact20 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
theorem fact21 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact22 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact23 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic30 _ _ _ fact17 fact21 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact24 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic36 _ _ _ fact3 fact23 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact25 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact26 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic43 _ _ _ fact25 fact23 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2))
theorem fact27 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic39 _ _ _ _ fact9 fact3 fact26 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact28 : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact29 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact30 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact31 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact32 : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact33 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact34 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic11 _ _ _ fact2 fact22 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact35 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic42 _ _ _ fact33 fact30 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact36 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact37 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic44 _ _ _ _ _ fact2 fact3 fact4 fact16 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact38 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic89 _ _ _ _ fact36 fact2 fact3 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact39 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic10 _ _ _ _ fact2 fact3 fact5 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h3 := h3))
theorem fact40 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
theorem fact41 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact42 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
theorem fact43 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact44 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
theorem fact45 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
theorem fact46 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ _ fact45 fact41 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact47 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
theorem fact48 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact49 : ¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact50 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic15 _ _ fact40 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact51 : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact52 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact53 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact54 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
theorem fact55 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact56 : ¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact57 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
theorem fact58 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic17 _ _ _ _ fact42 fact57 fact41 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact59 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic14 _ _ _ fact40 fact57 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact60 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic18 _ _ _ _ fact42 fact57 fact59 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact61 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact62 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
theorem fact63 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ _ fact57 fact43 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact64 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact65 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact66 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := by
  have h106 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
  have h105 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) fact43 h106
  exact h105
theorem fact67 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic11 _ _ _ fact42 fact52 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact68 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact69 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic19 _ _ _ _ fact42 fact57 fact59 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact70 : ¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5 _ _ _ fact51 fact59 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact71 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic11 _ _ _ fact44 fact65 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact72 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact73 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact74 : T2Space Circle :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact75 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact76 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic72 _ _ _ _ fact72 fact74 fact75 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)))
theorem fact77 : PerfectlyNormalSpace Circle :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact78 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact79 : RegularSpace Circle :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact80 : WeaklyLocallyCompactSpace Circle :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact81 : CompletelyRegularSpace Circle :=
  propLogic34 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
theorem fact82 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic21 _ _ fact78 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)))
theorem fact83 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic50 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)))
theorem fact84 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)))
theorem fact85 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact86 : ¬(DiscreteTopology Circle) :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact87 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact88 : ¬(Countable Circle) :=
  propLogic90 _ _ _ fact86 fact87 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact89 : TopologyByExample.DyadicSpace Circle :=
  propLogic50 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
theorem fact90 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (Circle)))
theorem fact91 : CountablyCompactSpace Circle :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact92 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
theorem fact93 : SecondCountableTopology Circle :=
  propLogic50 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
theorem fact94 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)))
theorem fact95 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)))
theorem fact96 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact97 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact98 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact99 : ¬(ExtremallyDisconnected Circle) :=
  propLogic22 _ _ _ fact74 fact98 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Circle)))
theorem fact100 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact101 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic76 _ _ _ fact89 fact100 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2))
theorem fact102 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic39 _ _ _ _ fact81 fact74 fact101 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)))
theorem fact103 : FrechetUrysohnSpace Circle :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact104 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)))
theorem fact105 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact106 : TopologyByExample.RadialSpace Circle :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)))
theorem fact107 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic42 _ _ _ fact105 fact86 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact108 : TopologicalSpace.SeparableSpace Circle :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Circle)))
theorem fact109 : SequentialSpace Circle :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact110 : SeqCompactSpace Circle :=
  propLogic45 _ _ _ fact109 fact91 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact111 : T1Space Circle :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact112 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)))
theorem fact113 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic80 _ _ _ _ _ fact72 fact74 fact73 fact85 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact114 : CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.compactSpace
theorem fact115 : T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.t2Space
theorem fact116 : FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.firstCountableTopology
theorem fact117 : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum :=
  propLogic72 _ _ _ _ fact114 fact115 fact116 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact118 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.hereditarilyParacompactSpace
theorem fact119 : CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic34 _ _ _ fact118 fact115 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact120 : ¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_preconnectedSpace
theorem fact121 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic21 _ _ fact119 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact122 : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.corsonCompactSpace
theorem fact123 : ¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FirstCountableCorsonNonEberlein.not_ccc
theorem fact124 : FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact125 : SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact126 : TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact127 : CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact128 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact129 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_eberleinCompactSpace
theorem fact130 : ¬(HereditarilyLindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact131 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact132 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact133 : SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact134 : LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact135 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic11 _ _ _ fact114 fact129 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact136 : ¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic42 _ _ _ fact134 fact130 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact137 : TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact138 : SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic45 _ _ _ fact125 fact127 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact139 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic10 _ _ _ _ fact114 fact115 fact117 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h3 := h3))
theorem fact140 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact141 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
theorem fact142 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact143 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h224 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h223 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact142 h224
    exact h223
theorem fact144 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
theorem fact145 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact146 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
theorem fact147 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 _ _ fact143 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact148 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
theorem fact149 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ _ fact148 fact140 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact150 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
theorem fact151 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
theorem fact152 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic19 _ _ _ _ fact141 fact150 fact151 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact153 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic17 _ _ _ _ fact141 fact150 fact140 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact154 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h236 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h233 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic24 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact142 fact153 h236
  exact h233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact155 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h238 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h237 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic24 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact142 fact153 h238
  exact h237
theorem fact156 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact157 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact158 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact159 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 _ _ fact159 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact161 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic36 _ _ _ fact150 fact160 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact162 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic39 _ _ _ _ fact145 fact150 fact159 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact163 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic62 _ _ fact159 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact164 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic63 _ _ _ _ fact150 fact148 fact140 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact165 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact166 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h258 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h257 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic64 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact141 fact142 fact153 h258
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact167 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h262 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h261 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) fact142 h262
    exact h261
theorem fact168 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic37 _ _ _ _ fact150 fact167 fact140 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact169 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact170 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact171 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic11 _ _ _ fact156 fact153 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact172 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h270 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h269 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic45 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) fact142 fact156 h270
    exact h269
theorem fact173 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
theorem fact174 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic0 _ _ fact173 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1))
theorem fact175 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact176 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h274 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h273 : CompactSpace TopologyByExample.LexicographicSquare := propLogic0 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) fact175 h274
    exact h273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact177 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h277 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h276 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic1 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact175 h277
    exact h276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact178 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h278 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h275 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact177 h278
    exact h275
theorem fact179 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
theorem fact180 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic21 _ _ fact174 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)))
theorem fact181 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
theorem fact182 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact183 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h284 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h281 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic91 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) fact179 fact177 fact182 h284
  exact h281
theorem fact184 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
theorem fact185 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)))
theorem fact186 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)))
theorem fact187 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)))
theorem fact188 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact189 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)))
theorem fact190 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact191 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h300 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h299 : T2Space TopologyByExample.LexicographicSquare := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) fact177 h300
    exact h299
theorem fact192 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare)))
theorem fact193 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare :=
  have _h302 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicSquare)))
theorem fact194 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact195 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h307 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h306 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic25 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact176 fact177 fact184 h307
    exact h306
theorem fact196 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
theorem fact197 : SigmaCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact198 : LindelofSpace TopologyByExample.LexicographicSquare :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicSquare)))
theorem fact199 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
theorem fact200 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
theorem fact201 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic9 _ _ _ fact179 fact200 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)))
theorem fact202 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogic11 _ _ _ fact176 fact189 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicSquare)))
theorem fact203 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact204 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogic42 _ _ _ fact198 fact194 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicSquare)))
theorem fact205 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)))
theorem fact206 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic11 _ _ _ fact199 fact201 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)))
theorem fact207 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic84 _ _ _ _ fact203 fact191 fact206 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)))
theorem fact208 : ¬(SecondCountableTopology TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact209 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h331 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h330 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic45 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) fact177 fact188 h331
    exact h330
theorem fact210 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic10 _ _ _ _ fact176 fact191 fact174 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3))
theorem fact211 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact212 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact213 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h335 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h334 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact212 h335
    exact h334
theorem fact214 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact215 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact216 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact217 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact218 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact217 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact219 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h344 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h343 : T2Space TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact212 h344
    exact h343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact220 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h347 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h346 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic45 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact212 fact218 h347
    exact h346
theorem fact221 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact211 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact222 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact220 fact221 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact223 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic36 _ _ _ fact219 fact222 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact224 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact225 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact220 fact221 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact226 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact227 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact218 fact211 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact228 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact218 fact211 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact229 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact230 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact231 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact232 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic41 _ _ _ fact230 fact231 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact233 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact234 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic66 _ _ _ _ fact219 fact232 fact233 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact235 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem fact236 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact235 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact237 : Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic92 _ _ fact236 fact236 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
theorem fact238 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact239 : CompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic92 _ _ fact238 fact238 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact240 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact241 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact242 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h378 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h378
  have h379 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h378
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h379
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h378
    let h_infinite := h379
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact243 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact244 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h384 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h384
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h384
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact245 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact246 : ¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic93 _ _ _ _ _ fact238 fact241 fact242 fact245 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact247 : T2Space ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic92 _ _ fact240 fact240 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact248 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact249 : SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic92 _ _ fact248 fact248 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact250 : ¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic2 _ _ _ fact247 fact249 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact251 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact252 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact253 : TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic92 _ _ fact252 fact252 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact254 : FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact255 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact256 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h402 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h401 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic55 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) fact238 fact255 fact244 h402
  exact h401
theorem fact257 : ¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h403 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h404 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic94 _ _ _ fact238 fact256 («conditional_rule.product-linearly-orderable-compact-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact258 : TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact259 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h411 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h411
  have h412 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h411
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h412
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h411
    let h_infinite := h412
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact260 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact261 : TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic92 _ _ fact260 fact260 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact262 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ _ fact238 fact240 fact236 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact263 : TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic92 _ _ fact262 fact262 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact264 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact265 : ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic92 _ _ fact264 fact264 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact266 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact267 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact268 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact269 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic71 _ _ _ fact267 fact268 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact270 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic29 _ _ fact269 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact271 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact272 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact273 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic32 _ _ _ fact271 fact272 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact274 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact275 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic2 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact276 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact277 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h433 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h432 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact270 h433
  exact h432
theorem fact278 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact279 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact280 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic26 _ _ fact279 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact281 : T1Space TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact282 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic26 _ _ fact281 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact283 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact280 fact282 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact284 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic34 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem fact285 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic45 _ _ _ fact267 fact284 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact286 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic33 _ _ _ _ fact272 fact271 fact285 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact287 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact288 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact289 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic66 _ _ _ _ fact271 fact288 fact272 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact290 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic70 _ _ _ fact289 fact272 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact291 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
theorem fact292 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic47 _ _ fact291 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact293 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact294 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  have _h459 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ fact293 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact295 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact296 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
theorem fact297 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact298 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact299 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact300 : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic95 _ _ _ _ fact293 fact297 fact299 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact301 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact302 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact303 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic61 _ _ fact302 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact304 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic40 _ _ _ fact299 fact301 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact305 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic75 _ _ fact304 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact306 : SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic47 _ _ fact298 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact307 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact308 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic25 _ _ _ _ fact293 fact297 fact307 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact309 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic47 _ _ fact308 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact310 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact311 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic10 _ _ _ _ fact293 fact297 fact291 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
theorem fact312 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic47 _ _ fact311 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
