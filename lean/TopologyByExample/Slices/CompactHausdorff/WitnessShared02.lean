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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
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
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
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
import TopologyByExample.Theorems.Realcompact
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
public import TopologyByExample.Theorems.WeightBounds
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared02
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
theorem fact1 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic42 _ _ fact0 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact2 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic35 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact3 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
theorem fact4 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact5 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact6 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact7 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact8 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic38 _ _ fact7 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact9 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact10 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact11 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic42 _ _ fact10 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact12 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
theorem fact13 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact14 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic42 _ _ fact13 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact15 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 _ _ _ fact14 fact8 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact16 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact17 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic40 _ _ fact16 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact18 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact19 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic7 _ _ _ fact11 fact18 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
theorem fact20 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact21 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact22 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact23 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact24 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact25 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic19 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact26 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic39 _ _ _ fact21 fact25 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact27 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic19 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact28 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic40 _ _ fact27 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact29 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact30 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic42 _ _ fact9 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact31 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact32 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact33 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact34 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic41 _ _ _ fact20 fact33 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact35 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
theorem fact36 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic44 _ _ _ _ fact33 fact20 fact35 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact37 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact38 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact39 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact40 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact41 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ fact39 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact42 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact43 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic14 _ _ _ _ fact40 fact41 fact42 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact44 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ fact37 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact45 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact46 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ fact45 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact47 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact48 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic34 _ _ _ _ fact46 fact41 fact47 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact49 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact50 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact51 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 _ _ _ fact48 fact50 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact52 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic15 _ _ fact44 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact53 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact54 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic8 _ _ _ fact37 fact53 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact55 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ fact39 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact56 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ fact55 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact57 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact58 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact59 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact60 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ _ fact47 fact53 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact61 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic19 _ _ _ fact55 fact59 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact62 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic20 _ _ _ fact41 fact61 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact63 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact64 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ _ _ fact40 fact41 fact63 fact52 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4))
theorem fact65 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic72 _ _ _ _ _ fact40 fact41 fact47 fact53 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact66 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact67 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 _ _ _ fact66 fact61 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact68 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact69 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact70 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ _ fact40 fact60 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact71 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h110 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h107 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic64 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) fact39 fact70 h110
  exact h107
theorem fact72 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ _ fact58 fact65 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact73 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic13 _ _ fact55 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact74 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic18 _ _ _ fact40 fact47 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact75 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact76 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
theorem fact77 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic5 _ _ fact76 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact78 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact79 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact80 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic13 _ _ fact75 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact81 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact82 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic15 _ _ fact77 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)))
theorem fact83 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact84 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact85 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic20 _ _ _ fact83 fact85 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact87 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Helly.Space) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.helly_not_hasCountableDispersionSet
theorem fact88 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.Helly.Space)))
theorem fact89 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact90 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact91 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic13 _ _ fact90 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact92 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic13 _ _ fact91 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact93 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)))
theorem fact94 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic13 _ _ fact78 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact95 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic62 _ _ _ fact89 fact88 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact96 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic11 _ _ _ fact90 fact85 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact97 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact89 fact85 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact98 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact99 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.Helly.Space)))
theorem fact100 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact101 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic11 _ _ _ fact98 fact100 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.Helly.Space)))
theorem fact102 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact103 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact104 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact105 : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic21 _ _ _ _ _ fact78 fact98 fact104 fact82 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4))
theorem fact106 : T1Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition107 : Nonempty TopologyByExample.Helly.Space := by
  have h164 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h164
theorem fact108 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h165 : Nonempty TopologyByExample.Helly.Space := condition107
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact109 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic19 _ _ _ fact91 fact95 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact110 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic25 _ _ _ fact106 fact109 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact111 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ _ fact98 fact79 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact112 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h174 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h173 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic4 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) fact79 h174
  exact h173
theorem fact113 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic13 _ _ fact91 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)))
theorem fact114 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic11 _ _ _ fact106 fact99 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact115 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic27 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact116 : T0Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact117 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic27 _ _ _ fact90 fact77 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact118 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic12 _ _ _ fact116 fact100 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Helly.Space)))
theorem fact119 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
theorem fact120 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic5 _ _ fact119 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1))
theorem fact121 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact122 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h190 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h189 : CompactSpace TopologyByExample.LexicographicSquare := propLogic5 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) fact121 h190
    exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact123 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h193 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h192 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic13 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact121 h193
    exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact124 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h194 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h191 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic5 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact123 h194
    exact h191
theorem fact125 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
theorem fact126 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic15 _ _ fact120 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)))
theorem fact127 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
theorem fact128 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact129 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h200 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h197 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic74 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) fact125 fact123 fact128 h200
  exact h197
theorem fact130 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
theorem fact131 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic13 _ _ fact130 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)))
theorem fact132 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic13 _ _ fact131 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)))
theorem fact133 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)))
theorem fact134 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic13 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact135 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)))
theorem fact136 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact137 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h216 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h215 : T2Space TopologyByExample.LexicographicSquare := propLogic13 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) fact123 h216
    exact h215
theorem fact138 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition139 : Nonempty TopologyByExample.LexicographicSquare := by
  have h218 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  exact h218
theorem fact140 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare :=
  have _h219 : Nonempty TopologyByExample.LexicographicSquare := condition139
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicSquare)))
theorem fact141 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact142 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h224 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h223 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic69 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact122 fact123 fact130 h224
    exact h223
theorem fact143 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
theorem fact144 : SigmaCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic13 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact145 : LindelofSpace TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicSquare)))
theorem fact146 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
theorem fact147 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
theorem fact148 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic64 _ _ _ fact125 fact147 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)))
theorem fact149 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogic8 _ _ _ fact122 fact135 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicSquare)))
theorem fact150 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic13 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact151 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogic62 _ _ _ fact145 fact141 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicSquare)))
theorem fact152 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic13 _ _ fact131 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)))
theorem fact153 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic8 _ _ _ fact146 fact148 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)))
theorem fact154 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic75 _ _ _ _ fact150 fact137 fact153 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)))
theorem fact155 : SeqCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic27 _ _ _ fact132 fact134 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact156 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic27 _ _ _ fact130 fact120 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
theorem fact157 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.measureAlgebraTwoToC_not_cardinalityAtMostTwoToC
theorem fact158 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 _ _ fact157 (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h1 := h1))
theorem fact159 : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.compactSpace
theorem fact160 : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.t2Space
theorem fact161 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
theorem fact162 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
theorem fact163 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic76 _ _ _ _ _ fact159 fact160 fact161 fact162 (fun _ _ h3 h4 ↦ «conditional_rule.compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3) (h4 := h4))
theorem fact164 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact165 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
theorem fact166 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic53 _ _ _ fact165 fact160 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact167 : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_finite
theorem fact168 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic7 _ _ _ fact159 fact167 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact169 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic77 _ _ _ fact166 fact168 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact170 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact171 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic78 _ _ _ _ _ fact159 fact160 fact161 fact162 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
theorem fact172 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact173 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic65 _ _ _ fact167 fact172 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
theorem fact174 : T1Space TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic5 _ _ fact160 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact175 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic6 _ _ _ _ fact159 fact174 fact158 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact176 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact177 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic7 _ _ _ fact161 fact176 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
theorem fact178 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
theorem fact179 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact180 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact181 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact182 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic78 _ _ _ _ _ fact159 fact160 fact161 fact162 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
theorem fact183 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic18 _ _ _ fact165 fact160 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact184 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic5 _ _ fact183 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact185 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic13 _ _ fact159 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact186 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic45 _ _ _ _ fact160 fact184 fact185 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact187 : Cardinal.mk TopologyByExample.OmegaOne ≤ Cardinal.continuum := TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.omegaOne
theorem fact188 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact189 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact190 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h294 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h293 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic5 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact189 h294
    exact h293
theorem fact191 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact192 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact191 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact193 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact194 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact195 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ fact194 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact196 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
theorem fact197 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact198 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h305 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h304 : T2Space TopologyByExample.OmegaOne := propLogic13 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact189 h305
    exact h304
theorem fact199 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact200 : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ fact199 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact201 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic19 _ _ _ fact200 fact197 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact202 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic20 _ _ _ fact198 fact201 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact203 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact204 : T1Space TopologyByExample.OmegaOne :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact205 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic25 _ _ _ fact204 fact201 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact206 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact207 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic19 _ _ _ fact195 fact188 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact208 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic19 _ _ _ fact195 fact188 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact209 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact210 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact211 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic18 _ _ _ fact210 fact204 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact212 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact213 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOne :=
  propLogic27 _ _ _ fact199 fact187 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact214 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic45 _ _ _ _ fact198 fact211 fact212 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact215 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact216 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact217 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ fact215 fact216 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact218 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact219 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact220 : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
theorem fact221 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact222 : ¬(Countable TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact223 : ¬(Finite TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact224 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder :=
  propLogic80 _ _ _ _ _ fact220 fact218 fact221 fact223 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (h4 := h4))
theorem fact225 : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
theorem fact226 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ _ fact225 fact217 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact227 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact228 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact229 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic13 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact230 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact231 : ¬(DiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact232 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact233 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact234 : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
theorem fact235 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact236 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic6 _ _ _ _ fact218 fact235 fact217 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact237 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact238 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) :=
  propLogic77 _ _ _ fact237 fact231 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact239 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact237 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact240 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ _ fact221 fact219 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact241 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact242 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact243 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := by
  have h364 : (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := by
    clear * -
    let X : Type _ := TopologyByExample.StoneCechRemainder
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
  have h363 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := propLogic4 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) fact219 h364
  exact h363
theorem fact244 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact245 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact246 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact247 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic10 _ _ _ _ fact218 fact221 fact246 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact248 : ¬(SequentialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic7 _ _ _ fact229 fact246 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact249 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact250 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact251 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact252 : T2Space Circle :=
  propLogic13 _ _ fact251 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact253 : FirstCountableTopology Circle :=
  propLogic5 _ _ fact251 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact254 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic81 _ _ _ _ fact250 fact252 fact253 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)))
theorem fact255 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic82 _ _ fact254 fact254 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
theorem fact256 : CompactSpace (Circle × Circle) :=
  propLogic82 _ _ fact250 fact250 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact257 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic53 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)))
theorem fact258 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic5 _ _ fact257 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)))
theorem fact259 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic82 _ _ fact258 fact258 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact260 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact261 : TopologicalSpace.SeparableSpace Circle :=
  propLogic27 _ _ _ fact260 fact250 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact262 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic82 _ _ fact261 fact261 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
theorem fact263 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact262 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
theorem fact264 : SequentialSpace Circle :=
  propLogic13 _ _ fact260 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem fact265 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic5 _ _ fact264 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem fact266 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic83 _ _ _ _ fact250 fact252 fact265 fact265 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem fact267 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact268 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition269 : Nonempty Circle := by
  have h404 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h404
theorem fact270 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h405 : Nonempty Circle := condition269
  propLogic60 _ _ fact268 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
theorem fact271 : TopologyByExample.DyadicSpace Circle :=
  propLogic53 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
theorem fact272 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic82 _ _ fact271 fact271 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
theorem fact273 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic82 _ _ fact257 fact257 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact274 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact275 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact276 : ¬(TotallySeparatedSpace Circle) :=
  propLogic4 _ _ fact275 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact277 : ¬(ExtremallyDisconnected Circle) :=
  propLogic11 _ _ _ fact252 fact276 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Circle)))
theorem fact278 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h420 : Nonempty Circle := condition269
  propLogic60 _ _ fact277 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
theorem fact279 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact280 : CompletelyRegularSpace Circle :=
  propLogic13 _ _ fact279 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact281 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact282 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic84 _ _ _ fact271 fact281 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2))
theorem fact283 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic31 _ _ _ _ fact280 fact252 fact282 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)))
theorem fact284 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h429 : Nonempty Circle := condition269
  have _h430 : Nonempty Circle := condition269
  propLogic85 _ _ fact283 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
theorem fact285 : FirstCountableTopology (Circle × Circle) :=
  propLogic82 _ _ fact253 fact253 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact286 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h435 : Nonempty Circle := condition269
  have _h436 : Nonempty Circle := condition269
  propLogic86 _ _ fact282 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
theorem fact287 : SequentialSpace (Circle × Circle) :=
  propLogic87 _ _ _ _ _ fact250 fact252 fact253 fact264 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact288 : CountablyCompactSpace Circle :=
  propLogic13 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact289 : SeqCompactSpace Circle :=
  propLogic27 _ _ _ fact264 fact288 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact290 : SeqCompactSpace (Circle × Circle) :=
  propLogic82 _ _ fact289 fact289 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact291 : T1Space Circle :=
  propLogic5 _ _ fact252 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact292 : T1Space (Circle × Circle) :=
  propLogic82 _ _ fact291 fact291 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact293 : T2Space (Circle × Circle) :=
  propLogic82 _ _ fact252 fact252 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact294 : RegularSpace Circle :=
  propLogic13 _ _ fact251 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact295 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic27 _ _ _ fact261 fact294 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Circle)))
theorem fact296 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic82 _ _ fact295 fact295 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
theorem fact297 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic88 _ _ _ _ _ fact250 fact252 fact251 fact267 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact298 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h461 : Nonempty Circle := condition269
  have _h462 : Nonempty Circle := condition269
  propLogic89 _ _ fact297 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
theorem fact299 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic59 _ _ fact43 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition300 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h467 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h467
theorem fact301 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h468 : Nonempty TopologyByExample.FortTwoToC.Space := condition300
  propLogic13 _ _ fact40 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact302 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic40 _ _ fact72 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact303 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic35 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact304 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 _ _ fact303 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
theorem fact305 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic59 _ _ fact52 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact306 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic48 _ _ fact39 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact307 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic13 _ _ fact306 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
theorem fact308 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic13 _ _ fact307 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
theorem fact309 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic48 _ _ fact74 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact310 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic13 _ _ fact41 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact311 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic59 _ _ fact42 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared02
