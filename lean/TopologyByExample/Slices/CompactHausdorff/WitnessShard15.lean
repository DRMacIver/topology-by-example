/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared01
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
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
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
import TopologyByExample.Theorems.MediumCluster5MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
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
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 15 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spAR2KRTCV55XE := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)
private noncomputable abbrev spA3WHPI3YGXHX := (TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev spDWRBN37BVI56 := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev spFNEDLAOMNUI6 := (TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)
private noncomputable abbrev spH27OFSA7G7HS := (TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)
private noncomputable abbrev spICKP2R55MUFE := (TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)
private noncomputable abbrev spH26ENZRSFHEB := (TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)
private noncomputable abbrev spL5BNDR5BUWQR := ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)
private theorem factCXGXNMSSCSST : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
private theorem factANQWIOEZOSIB : ¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCXGXNMSSCSST (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factRK5MMWBCVPA3 : ¬(Finite (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factANQWIOEZOSIB («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factML24QNBMQJOK : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.MediumCluster5MainClosures.BetaHalfLineIdentifiedPairClosures.not_hasCountableDispersionSet
private theorem fact5VV6BA2FZQZT : ¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factML24QNBMQJOK (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factE4LOVAMYLC5Y : ¬(Countable (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5VV6BA2FZQZT («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factQP3LJXEGPFFZ : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
private theorem factYUKIJXI2FDKC : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic27A7SAUGIGCQ _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factCQ273JERU3S6 : ¬(Cardinal.mk (spA3WHPI3YGXHX) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYUKIJXI2FDKC («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factC4NUHS6QRA6T : ¬(TopologyByExample.WeightAtMostContinuum (spA3WHPI3YGXHX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQSMPPXGHTVZ5 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factK7TMZDM2S5RB : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factZXBHX7RLBLUR : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factK7TMZDM2S5RB (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factRA7SH4DEXIUC : ¬(TopologicalSpace.MetrizableSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZXBHX7RLBLUR («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factN6N2J7G5THKR : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
private theorem factNXA7YYKPAEN3 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factN6N2J7G5THKR (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factBHLKD5QZLRSH : ¬(TopologicalSpace.SeparableSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNXA7YYKPAEN3 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factKZDQ7DQNDGTL : ¬(∀ S : Set (Set (spA3WHPI3YGXHX)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ factN6N2J7G5THKR («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factS7PY3XKHOZD4 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
private theorem fact3SHCVL6UGDBG : ¬(TopologyByExample.AnticompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic27A7SAUGIGCQ _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-anticompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factUIGZHZAVVOZG : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicMOXRQAPASZVF _ _ _ factS7PY3XKHOZD4 fact3SHCVL6UGDBG (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (h2 := h2))
private theorem factF3GILMKRBU3A : ¬(FirstCountableTopology (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUIGZHZAVVOZG («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factEH6U6KCWO66I : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factSUOIJHJSNOCJ : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factEH6U6KCWO66I (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factFTMXK7TQUJVT : ¬(FrechetUrysohnSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSUOIJHJSNOCJ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factS2H57XPDLWIA : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factNNNTK4MI3KM4 : ¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factS2H57XPDLWIA (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factRVZ7CC6XHOD5 : ¬(SequentialSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNNNTK4MI3KM4 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact5SB33BRPQHFD : ¬(TopologyByExample.CountablyTightSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factS2H57XPDLWIA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factTYHIH4QI76FW : ¬(TopologyByExample.RadialSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEH6U6KCWO66I («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact3SZ3JTKZBNVJ : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
private theorem factM5544IVF54PE : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factQP3LJXEGPFFZ fact3SZ3JTKZBNVJ (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factHFHVW4YQSCSO : ¬(SeqCompactSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factM5544IVF54PE («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factP3C6IUV75DQY : ¬(TopologyByExample.HasNontrivialConvergentSequence (spA3WHPI3YGXHX)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factS7PY3XKHOZD4 Shared01.factO3LMVCJVE75P («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factNUP77OS25GPV : TopologyByExample.ContainsBetaNat (spA3WHPI3YGXHX) :=
  propLogicVQRFM6QVM4GF _ _ _ factQP3LJXEGPFFZ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact3JGYZJSNBJW5 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic27A7SAUGIGCQ _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact7BFJYEQD3LJ2 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3JGYZJSNBJW5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factY2FBS5JXTMRR : ¬(PerfectlyNormalSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7BFJYEQD3LJ2 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factXRIMBBX25I2O : ¬(TopologyByExample.HereditarilyParacompactSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factK7TMZDM2S5RB («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factVGKPYBN2EPKT : ¬(CompletelyNormalSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3JGYZJSNBJW5 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factFO53IV6EI2JK : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factNXA7YYKPAEN3 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factXIP5546KWV7T : ¬(TopologyByExample.HereditarilySeparableSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFO53IV6EI2JK («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact5UCJRUAXZ4SZ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factQX6JYGR4K4VP : ¬(TopologyByExample.ScatteredSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5UCJRUAXZ4SZ («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factX35SZ5WDY4PP : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact3SZ3JTKZBNVJ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factJWG2V4S7Y77M : T0Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factX35SZ5WDY4PP (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factNMQBXWBJKYQP : ¬(TotallyDisconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factML24QNBMQJOK (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factKBFFL3H5RIL5 : ¬(TotallySeparatedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factNMQBXWBJKYQP (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factG3C6G62AWVSF : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factJWG2V4S7Y77M factKBFFL3H5RIL5 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factX7H23KPDCA5U : ¬(ZeroDimensionalSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factG3C6G62AWVSF («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPGAIG2QBIZBX : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factCXGXNMSSCSST (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact4ZGHWVR3DROX : ¬(ExtremallyDisconnected (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPGAIG2QBIZBX («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factUP666LEMB63E : ¬(TopologyByExample.FSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCXGXNMSSCSST («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factJNYOPRKUSELF : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
private theorem factK6AQNXFIG4JG : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
private theorem factJZMQS6AVUBSD : ¬(LocallyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.MediumCluster5MainClosures.BetaHalfLineIdentifiedPairClosures.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGZOVTCVAG6ZF : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := by
  have h95 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (LocallyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineIdentifiedPair.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
  have h94 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) factK6AQNXFIG4JG factJZMQS6AVUBSD h95
  exact h94
private theorem fact6WCMFJWEK4XR : ¬(∃ o : LinearOrder (spA3WHPI3YGXHX), @OrderTopology (spA3WHPI3YGXHX) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factJNYOPRKUSELF Shared01.factZBKXOEQZICEU factGZOVTCVAG6ZF («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factBQYS2JY3NI67 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factN6N2J7G5THKR (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact2JSCAPVWA5DW : ¬(TopologyByExample.DyadicSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBQYS2JY3NI67 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factM7CBTNRVURAO : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
private theorem fact5DGEELOBYBTR : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factM7CBTNRVURAO factYUKIJXI2FDKC (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factBRZ6NPN7OS7I : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact5DGEELOBYBTR (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factDLIOQTKDZRQF : ¬(TopologyByExample.EberleinCompactSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBRZ6NPN7OS7I («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factFIVHJE5ZNRWH : ¬(TopologyByExample.CorsonCompactSpace (spA3WHPI3YGXHX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5DGEELOBYBTR («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionE2FT3TJR66UH : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := by
  have h110 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  exact h110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK6HWTFL7FJ3L : Nonempty TopologyByExample.StoneCechUncountable.Space := by
  have h112 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  exact h112
private theorem factFBGYPADFV6I5 : ¬(PreconnectedSpace (spA3WHPI3YGXHX)) :=
  have _h111 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  have _h113 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factUJPQ3VWZDQG4 : CompactSpace (spA3WHPI3YGXHX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factJNYOPRKUSELF Shared01.factZBKXOEQZICEU («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factALHBZBDBRKPG : T2Space (spA3WHPI3YGXHX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3SZ3JTKZBNVJ Shared01.factESDLUMQW6EXJ («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPCEHP23Y4Y36 : ¬(Finite (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factANQWIOEZOSIB («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factBR77MU57CQDF : ¬(Countable (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5VV6BA2FZQZT («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factK4ZDND4O3PIV : ¬(Cardinal.mk (spH27OFSA7G7HS) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYUKIJXI2FDKC («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factS56AGFCHHRCI : TopologyByExample.WeightAtMostContinuum (spH27OFSA7G7HS) :=
  propLogicWZFWVUAVDWQS _ _ _ factM7CBTNRVURAO Shared01.factJOI4EJFBTMPL («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factWPIGAAOP4VAF : ¬(TopologicalSpace.MetrizableSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZXBHX7RLBLUR («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factC65UGD3F7QNK : ¬(TopologicalSpace.SeparableSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factNXA7YYKPAEN3 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factVOQWVARMSLYI : ¬(∀ S : Set (Set (spH27OFSA7G7HS)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ factN6N2J7G5THKR («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factDH6RR2MRWCFV : ¬(FirstCountableTopology (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUIGZHZAVVOZG («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact7JRLGBLNXC7S : ¬(FrechetUrysohnSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSUOIJHJSNOCJ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factGDONKW77ZQ54 : ¬(SequentialSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factNNNTK4MI3KM4 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factOBQUR3YKMYLO : ¬(TopologyByExample.CountablyTightSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS2H57XPDLWIA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factNW4YI6GWR45X : ¬(TopologyByExample.RadialSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEH6U6KCWO66I («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact2JJQOU4WKSGV : ¬(SeqCompactSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factM5544IVF54PE («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factPPHJDV6CHHIU : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool) :=
  propLogic5WFBFOOQH3TN _ _ Shared01.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Bool)))
private theorem factP5LRYALVZYI5 : ¬(TopologyByExample.HasNontrivialConvergentSequence (spH27OFSA7G7HS)) :=
  propLogicSDYYPOFVIXUN _ _ _ factS7PY3XKHOZD4 factPPHJDV6CHHIU («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factAFYER3GX3X6Z : TopologyByExample.ContainsBetaNat (spH27OFSA7G7HS) :=
  propLogic6MSAPPXFRMD7 _ _ _ factQP3LJXEGPFFZ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factRV5TKGLQKVCY : ¬(PerfectlyNormalSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7BFJYEQD3LJ2 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact54V34U4ZPQB2 : ¬(TopologyByExample.HereditarilyParacompactSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factK7TMZDM2S5RB («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factRJ3FDNDHFYZN : ¬(CompletelyNormalSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3JGYZJSNBJW5 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factIII2M7QYT346 : ¬(TopologyByExample.HereditarilySeparableSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFO53IV6EI2JK («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factGIBCU5YKDPNG : ¬(TopologyByExample.ScatteredSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5UCJRUAXZ4SZ («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factTH2LAPCGB66J : ¬(ZeroDimensionalSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factG3C6G62AWVSF («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factSZN7JUL3D4NU : ¬(ExtremallyDisconnected (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPGAIG2QBIZBX («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factIESCEWXJKFXI : ¬(TopologyByExample.FSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factCXGXNMSSCSST («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factPEPTBQYWUU4X : ¬(∃ o : LinearOrder (spH27OFSA7G7HS), @OrderTopology (spH27OFSA7G7HS) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ factJNYOPRKUSELF Shared01.factDQORMFDCDOSA factGZOVTCVAG6ZF («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact64DY7NAPG556 : ¬(TopologyByExample.DyadicSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBQYS2JY3NI67 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact4A5RRNES2DSN : ¬(TopologyByExample.EberleinCompactSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBRZ6NPN7OS7I («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factKVU2ZPERL62T : ¬(TopologyByExample.CorsonCompactSpace (spH27OFSA7G7HS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5DGEELOBYBTR («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h178 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h178
  have h177 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h178
    exact (inferInstance))
  exact h177
private theorem factBJ3YJDZ67FQ6 : ¬(PreconnectedSpace (spH27OFSA7G7HS)) :=
  have _h176 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  have _h179 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factSFLNOWCBZ4WN : CompactSpace (spH27OFSA7G7HS) :=
  propLogicWZFWVUAVDWQS _ _ _ factJNYOPRKUSELF Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem factVKVUARCGZ3CX : T2Space (spH27OFSA7G7HS) :=
  propLogicWZFWVUAVDWQS _ _ _ fact3SZ3JTKZBNVJ Shared01.factLKYBW25C66W2 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)))
private theorem fact7JTMKTMTUHVU : ¬(Finite (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factACWH7BKGJE2X («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factMI6RDXTWQD5L : ¬(Countable TopologyByExample.StoneCechUncountable.Space) :=
  propLogicHSOW4744KAQM _ _ Shared01.factQSMPPXGHTVZ5 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factLBTIPH3LSW5Z : ¬(Countable (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factMI6RDXTWQD5L («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact5UY2PHC7GEIG : ¬(Cardinal.mk (spFNEDLAOMNUI6) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPUQI67NQBAT («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact576V4G45RFYY : ¬(TopologyByExample.WeightAtMostContinuum (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQSMPPXGHTVZ5 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact5KXWIVXH65FG : ¬(TopologicalSpace.MetrizableSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4KNO5KNGZKKL («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factYIGQEQIINXRQ : ¬(TopologicalSpace.SeparableSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNT2VC4KLYSOY («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factJK3HFXYNWYAO : ¬(∀ S : Set (Set (spFNEDLAOMNUI6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCEQFIM6KGYUS («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factHXRW4TMBYF2B : ¬(FirstCountableTopology (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX6PZP6577HQY («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factPMGEYZYRQ7JO : ¬(FrechetUrysohnSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCCA4BZFMNZVK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factDR6PYHWFMOFW : ¬(SequentialSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCNCB7GYTHDXT («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factMDVKNLNINDEN : ¬(TopologyByExample.CountablyTightSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIQ65T7ZHIGQO («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factSLQ53LHEXIBZ : ¬(TopologyByExample.RadialSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQWF4JM6IN6RB («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factVT5WUVFKUAZ3 : ¬(SeqCompactSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWZEFGIL5NVIF («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h215 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h215
private theorem factK7YBBH4PJRKO : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h216 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h217 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicPCKTLNX6HL5C _ _ Shared01.factP4RYFTBNYFES («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
private theorem factV5DFX7SDMBZ4 : TopologyByExample.HasNontrivialConvergentSequence (spFNEDLAOMNUI6) :=
  propLogic6HVVHUFGWDES _ _ _ factK7YBBH4PJRKO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact5C2IJHKKOS5E : TopologyByExample.ContainsBetaNat (spFNEDLAOMNUI6) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factFSZBSLS5HKXI («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factFWTT3364DVHN : ¬(PerfectlyNormalSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU4H6MKFACPT7 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factA7BZIEZO7CKD : ¬(TopologyByExample.HereditarilyParacompactSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact47ETQVO2S2LM («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact3A4G5MBRJRMM : ¬(CompletelyNormalSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2Y3CJHG7YLDK («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factB32KSS445RMN : ¬(TopologyByExample.HereditarilySeparableSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMQWKZXCZRCNU («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factDPIPCTYHKOZJ : SigmaCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.factZBKXOEQZICEU (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPRLN4QTDD4HE : ¬(TopologyByExample.AnticompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factDPIPCTYHKOZJ factMI6RDXTWQD5L (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factK5JOS2OZEP7T : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared01.factRKTKDKRKRW43 factPRLN4QTDD4HE (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact6PRK2ZWCH7VS : ¬(TopologyByExample.ScatteredSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factK5JOS2OZEP7T («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factT35GWV6OSALZ : ¬(ZeroDimensionalSpace (spFNEDLAOMNUI6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factNZXPVPV7ISTW : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h242 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAHLBXSEGHYIE _ _ Shared01.factPOWGB4AUKFSZ («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem factIPULSVWOHUGL : ¬(ExtremallyDisconnected (spFNEDLAOMNUI6)) :=
  propLogicEORSNBC7IGRK _ _ _ factNZXPVPV7ISTW («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factUNGZL7BFM3LY : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h247 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h248 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2A4QOZ2YRGUV _ _ Shared01.factBJWUOZIXA3HI («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
private theorem factB24V7NI47CHC : ¬(TopologyByExample.FSpace (spFNEDLAOMNUI6)) :=
  propLogicEORSNBC7IGRK _ _ _ factUNGZL7BFM3LY («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factTIH5KBJ67G6O : ¬(∃ o : LinearOrder (spFNEDLAOMNUI6), @OrderTopology (spFNEDLAOMNUI6) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factZBKXOEQZICEU Shared01.factV64C2AT5MJKR Shared01.factGJWB7Q5BADCO («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact73KVQI7P2FY2 : ¬(TopologyByExample.DyadicSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5VOQ62F4YPLH («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factADGZVPZVCFX4 : ¬(TopologyByExample.EberleinCompactSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKWIMZU7TZR5G («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factJLEDD5YM5ESR : ¬(TopologyByExample.CorsonCompactSpace (spFNEDLAOMNUI6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI7EFDSN2Z2WP («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h262 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h262
  have h263 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h263
  have h261 : Nonempty (Circle × Circle) := inferInstance
  exact h261
private theorem factV5BN5FBTLF6Z : ¬(PreconnectedSpace (spFNEDLAOMNUI6)) :=
  have _h260 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  have _h264 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factV6FIHBEPLDNO : CompactSpace (spFNEDLAOMNUI6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZBKXOEQZICEU Shared01.factV64C2AT5MJKR («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem factOF77MF4UK3RH : T2Space (spFNEDLAOMNUI6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factESDLUMQW6EXJ Shared01.factDOUG2WRTL3ZT («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact5GQ4UKHYITTU : ¬(Finite (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSQ7BYM5GABHT («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factBFVY7ZDQHO5P : ¬(Countable (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYD5XS5FNIGSB («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact6DQALNRXCQBI : ¬(Cardinal.mk (spICKP2R55MUFE) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNEEIDRK6JTZ5 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factNEFLL2CLRH4Y : TopologyByExample.WeightAtMostContinuum (spICKP2R55MUFE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY5QPUHW3FPHS Shared01.factHHU6G7QOPSUU («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factIOI3M6LK2H3C : ¬(TopologicalSpace.MetrizableSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJE5PNBF2CGDG («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact5USKDEVV5KTE : ¬(TopologicalSpace.SeparableSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWRY7X774W73U («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factNXRPJEHAPFYX : ¬(∀ S : Set (Set (spICKP2R55MUFE)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZLAKA3WRIOOA («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact6UJKRBCIHO7N : ¬(FirstCountableTopology (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI6ZDLDJRLTOP («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factZYJ44CAAOJVJ : ¬(FrechetUrysohnSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCUHUVP2JVB72 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact55QA6IO4JHF3 : ¬(SequentialSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLQKDN5QCC7VF («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factEKW6X5WSSXLX : ¬(TopologyByExample.CountablyTightSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3KCZQ3TIGQJ5 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factQRAVRURDQ3LD : ¬(TopologyByExample.RadialSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZNAFD7IJFPEZ («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact7RA6QHHO7S4H : ¬(SeqCompactSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5NBAPGMBOVZT («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factHJP6PCZI5ZW2 : TopologyByExample.HasNontrivialConvergentSequence (spICKP2R55MUFE) :=
  propLogic6HVVHUFGWDES _ _ _ factK7YBBH4PJRKO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factTSQNB6NEOE5Y : TopologyByExample.ContainsBetaNat (spICKP2R55MUFE) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.fact5JUQDDUW7JQI («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factSD7CR7WEQIPF : ¬(PerfectlyNormalSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXDZXKELHYUXS («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factUBSPUIF73LSP : ¬(TopologyByExample.HereditarilyParacompactSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIH5FC42KACV7 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factMFN5I7WXAIF5 : ¬(CompletelyNormalSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIYC6CCBFHYWP («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factKIGTQWLK4IMD : ¬(TopologyByExample.HereditarilySeparableSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM3DZ4VUKNFQU («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factW4JGDTTICR64 : ¬(TopologyByExample.ScatteredSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4PBJJBY7DJ6M («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factIRSS7O4DWJEK : ¬(ZeroDimensionalSpace (spICKP2R55MUFE)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factRET3IJIUJS5P : ¬(ExtremallyDisconnected (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRLRITYPCVDB4 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factCQR45XK4MZGL : ¬(TopologyByExample.FSpace (spICKP2R55MUFE)) :=
  propLogicEORSNBC7IGRK _ _ _ factUNGZL7BFM3LY («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factHOQBSTPEHDYV : ¬(∃ o : LinearOrder (spICKP2R55MUFE), @OrderTopology (spICKP2R55MUFE) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factWHTSTPQ6AL3B Shared01.factV64C2AT5MJKR Shared01.fact4H3SGKEVUZP6 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factB7NXGHFWX6VP : ¬(TopologyByExample.DyadicSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4OTRX477V4I («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factOL2UDSUNUMR3 : ¬(TopologyByExample.EberleinCompactSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZXG7HEQBMWXX («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact5K2TILXSV7SR : ¬(TopologyByExample.CorsonCompactSpace (spICKP2R55MUFE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5NQK2Y6GMVFM («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionB63TZD3M3RVH : Nonempty TopologyByExample.StoneCechRemainder := by
  have h325 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  exact h325
private theorem factFWUVG5PWEMPR : ¬(PreconnectedSpace (spICKP2R55MUFE)) :=
  have _h326 : Nonempty TopologyByExample.StoneCechRemainder := conditionB63TZD3M3RVH
  have _h327 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factKIZISSA2ZGIN : CompactSpace (spICKP2R55MUFE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWHTSTPQ6AL3B Shared01.factV64C2AT5MJKR («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factWWJA7WN6A2JY : T2Space (spICKP2R55MUFE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE7TZOPU76QGH Shared01.factDOUG2WRTL3ZT («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem factBQTDZDL3X2JJ : ¬(Finite (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3CE6M4MMPAFG («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factAI7OZIX4XUSK : ¬(Countable (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factD7QUAD73OWKW («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact6VUTOOBH5PAC : ¬(Cardinal.mk (spDWRBN37BVI56) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBAMQ2XO5ER4W («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factORT5Z3MUH36Q : ¬(TopologyByExample.WeightAtMostContinuum (spDWRBN37BVI56)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQSMPPXGHTVZ5 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factRSX2OU4FHTZV : ¬(TopologicalSpace.MetrizableSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB2NZ7ORCGMRI («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact7QCN34I7CAYK : ¬(TopologicalSpace.SeparableSpace (spDWRBN37BVI56)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNT2VC4KLYSOY («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factLQ2RZEKZDNID : ¬(∀ S : Set (Set (spDWRBN37BVI56)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCEQFIM6KGYUS («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factNAKCHHNFEVM2 : ¬(FirstCountableTopology (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factENIQA4ZVMHKO («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factRHTOTFFCPR4G : ¬(FrechetUrysohnSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTEWNLTYGZT6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact34V7Q72BMUWD : ¬(SequentialSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factY3XHL4YY2AIQ («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factGQEJ37UZOGNJ : ¬(TopologyByExample.CountablyTightSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ7H3CQQNAACT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact7VMZCE5FSXWD : ¬(TopologyByExample.RadialSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5BRSFUA2NHEN («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPTV4INOKLRRI : ¬(SeqCompactSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7TCQBDTIWNS («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2HRYJ4AFNXZ4 : ¬(TopologyByExample.HasNontrivialConvergentSequence (spDWRBN37BVI56)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.fact4XXTBPXU3VPN Shared01.factO3LMVCJVE75P («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factHLQENOA3FUZY : TopologyByExample.ContainsBetaNat (spDWRBN37BVI56) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factOJAJUNFMVFHD («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factXRO2MN5ZYBW5 : ¬(PerfectlyNormalSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGMTL7KC43W6P («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPHB4ZZMGJOZH : ¬(TopologyByExample.HereditarilyParacompactSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7MNS5FRTBD63 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factR4D2JYFOCU2Y : ¬(CompletelyNormalSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3GRTISVV4AZD («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factKN4MTZSGEO5J : ¬(TopologyByExample.HereditarilySeparableSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTDRBNWLGCOLS («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factICYQNAVYJN4L : ¬(TopologyByExample.ScatteredSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact75MDZNUD2WJT («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factRNCYPF44FVJS : ZeroDimensionalSpace (spDWRBN37BVI56) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factIBHINF43JPSX Shared01.factFJYS3V52QELA («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factRJC2ZMTPZ2WR : ¬(ExtremallyDisconnected (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNOUEDAWUNIOE («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact3FYMZDDSHCSW : ¬(TopologyByExample.FSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3OII5DAZIVAR («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factKE6CTDKJIYAS : ¬(∃ o : LinearOrder (spDWRBN37BVI56), @OrderTopology (spDWRBN37BVI56) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factM7BUSHEF6DDP Shared01.factZBKXOEQZICEU Shared01.factNT6KIWTQVDKC («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact57KX5OCJQP5C : ¬(TopologyByExample.DyadicSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVWIFJT76DP4D («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4D43WYRIC3Q4 : ¬(TopologyByExample.EberleinCompactSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBYHPA7PYVZQI («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factUWVNYZ3DE65L : ¬(TopologyByExample.CorsonCompactSpace (spDWRBN37BVI56)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNW37YO6KWKOF («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWAZTCQP5FTE2 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := by
  have h388 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  exact h388
private theorem factBXLDIEDBNW2O : ¬(PreconnectedSpace (spDWRBN37BVI56)) :=
  have _h389 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := conditionWAZTCQP5FTE2
  have _h390 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factAQF2VCXDKH5Z : CompactSpace (spDWRBN37BVI56) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factM7BUSHEF6DDP Shared01.factZBKXOEQZICEU («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2ENBOJWDTQDO : T2Space (spDWRBN37BVI56) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact36FBSPNMDF4R Shared01.factESDLUMQW6EXJ («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact53PECZL4JYBG : ¬(Finite (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYWONGS2XB46K («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factE6WFY4D4JSXA : ¬(Countable (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOPYQ2XGUG6CU («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factTQSM263JDLNV : ¬(Cardinal.mk (spH26ENZRSFHEB) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLDUFAPAM3I5C («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact6OCSSWASCLYM : TopologyByExample.WeightAtMostContinuum (spH26ENZRSFHEB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSYSANJY3JUSN Shared01.factJOI4EJFBTMPL («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact5WMH63T6EC3U : ¬(TopologicalSpace.MetrizableSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIGFKL4OGMKC7 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factL6ERPJZ3IJGY : ¬(TopologicalSpace.SeparableSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIYOHYGBCZFT5 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factDMMVESWOHN2B : ¬(∀ S : Set (Set (spH26ENZRSFHEB)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2WZK6DDREPIE («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factKL5AK5FJMV42 : ¬(FirstCountableTopology (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWN2IHFMOCTEK («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factH2FU6GKZ7BW5 : ¬(FrechetUrysohnSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRYLNODNVMK5S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factNGLNUXN2VTAW : ¬(SequentialSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3CZKVQJ7OKOS («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factX2C6LPLBHTXS : ¬(TopologyByExample.CountablyTightSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFUQF6AI3A2ZV («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factP46ZZPD2LIRO : ¬(TopologyByExample.RadialSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2I3JZDNPGHU3 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factE42CD2E3DDFY : ¬(SeqCompactSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factT3APC5R6AON6 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factQDD7AUFJEQSG : ¬(TopologyByExample.HasNontrivialConvergentSequence (spH26ENZRSFHEB)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factIJ2FEDPIVLHX factPPHJDV6CHHIU («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factNLOK6DPWENJK : TopologyByExample.ContainsBetaNat (spH26ENZRSFHEB) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factQM7LJYLPAXTZ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factB75MOOEJJC4A : ¬(PerfectlyNormalSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUO7JYCBHTNE3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factYCJIIU5AEQ67 : ¬(TopologyByExample.HereditarilyParacompactSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTHN6RTHGBCSD («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factPOKXNBUOJLY6 : ¬(CompletelyNormalSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factV3XHENGWA7VN («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factRTQOPND4SF7Z : ¬(TopologyByExample.HereditarilySeparableSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factINYKB3ILBRZE («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factK4FUD7NBLJZN : ¬(TopologyByExample.ScatteredSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHPQOSYN2RFFD («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factNZ46YA5WWLCR : ¬(ZeroDimensionalSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factK7I6FMAOFC6K («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factRZOR64K7OXEJ : ¬(ExtremallyDisconnected (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAR45UHK7ASQW («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact3RJ3ROV7GIKU : TopologyByExample.FSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (Bool)))
private theorem factRZ46LWFE7PFA : TopologyByExample.FSpace (spH26ENZRSFHEB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFK2J7KDB7GYP fact3RJ3ROV7GIKU («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factL3OC2HFYQO3T : ¬(∃ o : LinearOrder (spH26ENZRSFHEB), @OrderTopology (spH26ENZRSFHEB) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factYF3QPFF3ZK36 Shared01.factDQORMFDCDOSA Shared01.fact4UPFUTRIQ7EK («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factE6AHS26XDTKB : ¬(TopologyByExample.DyadicSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXXXMNXU2HVAV («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factTJ7QG5MS7EZU : ¬(TopologyByExample.EberleinCompactSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDJVDXO3VBQBF («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factTJTMEFR762WY : ¬(TopologyByExample.CorsonCompactSpace (spH26ENZRSFHEB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPD7DTRLL22QM («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3PDT2RZWJ7W4 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := by
  have h453 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  exact h453
private theorem factMMSU7LZ4MWBX : ¬(PreconnectedSpace (spH26ENZRSFHEB)) :=
  have _h454 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := condition3PDT2RZWJ7W4
  have _h455 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factRNELEXI2OIXY : CompactSpace (spH26ENZRSFHEB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYF3QPFF3ZK36 Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factD4QZ4HLRPE2E : T2Space (spH26ENZRSFHEB) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBST56MIXOPDZ Shared01.factLKYBW25C66W2 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem factY4PF2MGNND36 : ¬(PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factCEQFIM6KGYUS (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factN2K6WO4CKGK3 : ¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.fact6SCC2KHDVEPZ factY4PF2MGNND36 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factDSAVAFEVTSED : Countable Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
private theorem fact2WBJP6FPDJCJ : Cardinal.mk Bool < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factDSAVAFEVTSED (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Bool)))
private theorem fact5CKA2IUUXJSN : Cardinal.mk Bool ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact2WBJP6FPDJCJ (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Bool)) (h1 := h1))
private theorem factV2DN5HHNS6OA : TopologicalSpace.NoetherianSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
private theorem fact2AFFR3V6Z7FF : ∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factV2DN5HHNS6OA (fun _ ↦ «conditional_rule.noetherian-implies-ccc» (X := (Bool)))
private theorem factRV5FZAXZ52YJ : FrechetUrysohnSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.factFTT4A2X52POO (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
private theorem factMQXG2BPADBHX : TopologyByExample.CWComplexSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
private theorem factAOF6QT7SNXS6 : SequentialSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMQXG2BPADBHX (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
private theorem factV5B3WBALOVH7 : TopologyByExample.CountablyTightSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factAOF6QT7SNXS6 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGYGYREBIPDVU : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h485 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h484 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) Shared01.fact7MBE5QM3AHDX h485
    exact h484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factO5HO7DVZXEIR : TopologyByExample.RadialSpace Bool := by
  first
  | infer_instance
  |
    have h486 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (TopologyByExample.RadialSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Bool)
    have h483 : TopologyByExample.RadialSpace Bool := propLogic2ONNXVYZFURY (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (TopologyByExample.RadialSpace Bool) factGYGYREBIPDVU h486
    exact h483
private theorem fact3BEQ57KWXCTA : ¬(TopologyByExample.ContainsBetaNat Bool) :=
  propLogic2LID34P6SCUI _ _ Shared01.factDXS7A3AEBYTZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (Bool)))
private theorem factKUJG5GSW42FU : PerfectlyNormalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
private theorem factUGCO62QNPAXJ : TopologyByExample.HereditarilyParacompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPOOJSXPSE5TX : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h494 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h493 : CompletelyNormalSpace Bool := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) factGYGYREBIPDVU h494
    exact h493
private theorem fact6KDO7PVH4PHB : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
private theorem factSMTO6IO4J5KQ : ExtremallyDisconnected Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
private theorem factLBESB7QG3ZO2 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
private theorem factHGJNGOIUDTGY : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factLBESB7QG3ZO2 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factWFKUDVJESTKA : ¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factHGJNGOIUDTGY (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJB4FVEI5NTKW : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := by
  have h504 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  exact h504
private theorem fact3IJY4ZM57BSZ : ¬(Finite (spAR2KRTCV55XE)) :=
  have _h505 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h506 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factWFKUDVJESTKA («conditional_rule.product-finite» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact4X2ODUG4BJWU : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_hasCountableDispersionSet
private theorem factMUDV2ZNBQOSZ : ¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ fact4X2ODUG4BJWU (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact5MOXIJDRWXLR : ¬(Countable (spAR2KRTCV55XE)) :=
  have _h511 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h512 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factMUDV2ZNBQOSZ («conditional_rule.product-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factSU6F63TS7L7U : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_mk_le_two_pow_continuum
private theorem factLN5HZW3HAJ7K : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) :=
  propLogicBTI3WTX5LYSO _ _ factSU6F63TS7L7U (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h1 := h1))
private theorem factRFS3S2ST264N : ¬(Cardinal.mk (spAR2KRTCV55XE) ≤ Cardinal.continuum) :=
  have _h517 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h518 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factLN5HZW3HAJ7K («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factQ4NK2XI5UFNE : ¬(TopologyByExample.WeightAtMostContinuum (spAR2KRTCV55XE)) :=
  have _h521 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h522 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factLBESB7QG3ZO2 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factXFC32VPQIDVH : CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.compactSpace
private theorem factGR7VEFF6CC3J : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_countableChainCondition
private theorem fact4E2X2JXHQFQ2 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGR7VEFF6CC3J (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factC25THHKLWKPI : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factXFC32VPQIDVH fact4E2X2JXHQFQ2 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factSCYUJ3OL4OPB : ¬(TopologicalSpace.MetrizableSpace (spAR2KRTCV55XE)) :=
  have _h529 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h530 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factC25THHKLWKPI («conditional_rule.product-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factJJZ6LWIDVA6H : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGR7VEFF6CC3J (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factT7MO4QRRSDX2 : ¬(TopologicalSpace.SeparableSpace (spAR2KRTCV55XE)) :=
  have _h535 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicFMFBO3QBI4TO _ _ factJJZ6LWIDVA6H («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factEZXNGA727OP5 : ¬(∀ S : Set (Set (spAR2KRTCV55XE)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h538 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicFMFBO3QBI4TO _ _ factGR7VEFF6CC3J («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factF23N3ULROFW4 : T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.t2Space
private theorem factWQJCBWH6HTHJ : T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factF23N3ULROFW4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factDTKN4EGRLONY : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicDDLLHAHM7F4X _ _ _ _ factXFC32VPQIDVH factWQJCBWH6HTHJ factLN5HZW3HAJ7K (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factMTO2OWOWRSXV : ¬(FirstCountableTopology (spAR2KRTCV55XE)) :=
  have _h545 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicFMFBO3QBI4TO _ _ factDTKN4EGRLONY («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact3GCKVC5KVXL2 : TopologyByExample.CompactTests.KOmega false TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic2ONNXVYZFURY _ _ factXFC32VPQIDVH (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factTTSFQJYPT32P : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact3GCKVC5KVXL2 factF23N3ULROFW4 (fun h1 _ ↦ «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h1 := h1))
private theorem factRVDN7HSVT63N : TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.fSpace
private theorem factPU3CACIPBEBV : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factTTSFQJYPT32P factRVDN7HSVT63N (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factASY63RNHTQ4P : ¬(LocallyConnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_locallyConnectedSpace
private theorem factQQLZ6XQHFONU : ¬(DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factASY63RNHTQ4P (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factKGNXMKP4AVWP : ¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPU3CACIPBEBV factQQLZ6XQHFONU (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factD5QNWT5W6VV6 : ¬(SequentialSpace (spAR2KRTCV55XE)) :=
  have _h559 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h560 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicNACS6WE5I6RT _ _ _ factKGNXMKP4AVWP («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact2YC2QMFXFEQN : ¬(FrechetUrysohnSpace (spAR2KRTCV55XE)) :=
  propLogicHSOW4744KAQM _ _ factD5QNWT5W6VV6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spAR2KRTCV55XE)))
private theorem factLTRIO6YSIILK : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ factRVDN7HSVT63N factXFC32VPQIDVH factF23N3ULROFW4 factWFKUDVJESTKA (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h4 := h4))
private theorem factXO4PJ7EDGKTC : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5WFBFOOQH3TN _ _ factLTRIO6YSIILK (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factFUOZGLSHCO2H : ¬(TopologyByExample.CountablyTightSpace (spAR2KRTCV55XE)) :=
  have _h568 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h569 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicNACS6WE5I6RT _ _ _ factXO4PJ7EDGKTC («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factQ7OCK2AZ4ZAW : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5WFBFOOQH3TN _ _ factLTRIO6YSIILK (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact53IODQAOOHA7 : ¬(TopologyByExample.RadialSpace (spAR2KRTCV55XE)) :=
  have _h574 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h575 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicNACS6WE5I6RT _ _ _ factQ7OCK2AZ4ZAW («conditional_rule.product-radial-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factK7ZJO4GOMNJH : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factLTRIO6YSIILK factF23N3ULROFW4 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factYCPT64WEM3UZ : ¬(SeqCompactSpace (spAR2KRTCV55XE)) :=
  have _h580 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h581 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factK7ZJO4GOMNJH («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factHBE6EDW2PI76 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogicB6XQEAJICZUX _ _ _ factXFC32VPQIDVH factF23N3ULROFW4 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factMGE43BAX3VZF : CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factHBE6EDW2PI76 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factV4S7WFDVTWB5 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicW4EMBPZ3VI3T _ _ _ _ factRVDN7HSVT63N factMGE43BAX3VZF factF23N3ULROFW4 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factZXV3S4NZ5622 : ¬(TopologyByExample.HasNontrivialConvergentSequence (spAR2KRTCV55XE)) :=
  have _h590 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h591 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicJZ4QQWTL2QRT _ _ _ factV4S7WFDVTWB5 factS7PY3XKHOZD4 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factXH7MWUMSZU7S : TopologyByExample.ContainsBetaNat (spAR2KRTCV55XE) :=
  have _h594 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h595 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicAEAR3JOLIVIF _ _ _ factLTRIO6YSIILK («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factUR3FK7WA4QXA : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space ∧ T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factRVDN7HSVT63N fact4X2ODUG4BJWU (fun _ h2 ↦ «conditional_rule.f-space-perfectly-normal-t1-implies-has-countable-dispersion-set» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h2 := h2))
private theorem factKAJYI53P54ZK : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factWQJCBWH6HTHJ factUR3FK7WA4QXA (fun _ _ ↦ «conditional_rule.conditions-imply-perfectly-normal-t1» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factVTFAVJXVBE2J : ¬(PerfectlyNormalSpace (spAR2KRTCV55XE)) :=
  have _h602 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicFMFBO3QBI4TO _ _ factKAJYI53P54ZK («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factUMDMI2MDNGPA : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5WFBFOOQH3TN _ _ factLTRIO6YSIILK (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact6KEUBOJD5CBP : ¬(TopologyByExample.HereditarilyParacompactSpace (spAR2KRTCV55XE)) :=
  have _h607 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h608 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicNACS6WE5I6RT _ _ _ factUMDMI2MDNGPA («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factL46AL4AEAVNE : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic27A7SAUGIGCQ _ _ factLTRIO6YSIILK (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factX2PGRPTAU4HE : ¬(CompletelyNormalSpace (spAR2KRTCV55XE)) :=
  have _h613 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicFMFBO3QBI4TO _ _ factL46AL4AEAVNE («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factCE4EBBTACMP2 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factJJZ6LWIDVA6H (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factUTJ5NKS6VNOG : ¬(TopologyByExample.HereditarilySeparableSpace (spAR2KRTCV55XE)) :=
  have _h618 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h619 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicNACS6WE5I6RT _ _ _ factCE4EBBTACMP2 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factLLPRUBMQRTQT : ¬(TotallyDisconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4X2ODUG4BJWU (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factQGE76Z5C24ZG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factWQJCBWH6HTHJ factLLPRUBMQRTQT (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factFHME53B2TQV3 : ¬(TopologyByExample.ScatteredSpace (spAR2KRTCV55XE)) :=
  have _h626 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h627 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factQGE76Z5C24ZG («conditional_rule.product-scattered» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factJRBD565L6KG5 : T0Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factWQJCBWH6HTHJ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact64A7CITAPRLV : ¬(TotallySeparatedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ factLLPRUBMQRTQT (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factXMTJ3KGG4YQE : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factJRBD565L6KG5 fact64A7CITAPRLV (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factXD2JI73WQ47Q : ¬(ZeroDimensionalSpace (spAR2KRTCV55XE)) :=
  have _h636 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h637 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factXMTJ3KGG4YQE («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factE3NYPPUJYX7U : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.preconnectedSpace
private theorem factIOXJFYIJYSTW : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factASY63RNHTQ4P (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factRF6FHGBPZKDU : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factE3NYPPUJYX7U factIOXJFYIJYSTW (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact5CPTNYTYFCCB : ¬(ExtremallyDisconnected (spAR2KRTCV55XE)) :=
  have _h644 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicFMFBO3QBI4TO _ _ factRF6FHGBPZKDU («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact4D7NBUVJ2DOX : ¬(TopologyByExample.FSpace (spAR2KRTCV55XE)) :=
  have _h647 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h648 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicJTINVRQPEKBV _ _ _ factCXGXNMSSCSST («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT4IAOJUFDO4V : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := by
  have h652 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) → (LocallyConnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineHighWeightRemainder.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
  have h651 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) factE3NYPPUJYX7U factASY63RNHTQ4P h652
  exact h651
private theorem factIODTY4K4WPNK : ¬(∃ o : LinearOrder (spAR2KRTCV55XE), @OrderTopology (spAR2KRTCV55XE) _ o.toPreorder) :=
  have _h653 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h654 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogicUDR2UYFCEUGC _ _ _ _ _ factXFC32VPQIDVH factT4IAOJUFDO4V («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factXUZC3IEVDBHP : ¬(TopologyByExample.DyadicSpace (spAR2KRTCV55XE)) :=
  have _h657 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h658 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ fact4E2X2JXHQFQ2 («conditional_rule.product-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factWTGAMQC5L4CT : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factPU3CACIPBEBV factQQLZ6XQHFONU (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factQVXB5CYUZGHG : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factWTGAMQC5L4CT (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factV36ETEEHUWEB : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQVXB5CYUZGHG (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem factUICXDRA6G3XD : ¬(TopologyByExample.EberleinCompactSpace (spAR2KRTCV55XE)) :=
  have _h667 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h668 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factV36ETEEHUWEB («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factQTSIE5BVNMNV : ¬(TopologyByExample.CorsonCompactSpace (spAR2KRTCV55XE)) :=
  have _h671 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := conditionJB4FVEI5NTKW
  have _h672 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionE2FT3TJR66UH
  propLogic6X4LPGK4BAIJ _ _ _ factQVXB5CYUZGHG («conditional_rule.product-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact7Y7X3AALW5CV : PreconnectedSpace (spAR2KRTCV55XE) :=
  propLogicNA4FZDH3CX7X _ _ _ factE3NYPPUJYX7U factK6AQNXFIG4JG (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factV73AT7AT7EE6 : CompactSpace (spAR2KRTCV55XE) :=
  propLogicNA4FZDH3CX7X _ _ _ factXFC32VPQIDVH factJNYOPRKUSELF (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factSB4XYFUFN4JE : T2Space (spAR2KRTCV55XE) :=
  propLogicNA4FZDH3CX7X _ _ _ factF23N3ULROFW4 fact3SZ3JTKZBNVJ (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factNY2AE7XYZ2QJ : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factNXA7YYKPAEN3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factENEDJYRLMX7Y : ¬(SecondCountableTopology (spL5BNDR5BUWQR)) :=
  propLogicNKU4AAMQSKQG _ _ factNY2AE7XYZ2QJ («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factACP26RLVTQDL : ¬(Finite (spL5BNDR5BUWQR)) :=
  propLogicHSOW4744KAQM _ _ factENEDJYRLMX7Y (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spL5BNDR5BUWQR)))
private theorem factCPWGCEHE24D6 : ¬(TopologicalSpace.SeparableSpace (spL5BNDR5BUWQR)) :=
  propLogicNKU4AAMQSKQG _ _ factNXA7YYKPAEN3 («conditional_rule.countable-power-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factWS6M6KT3HDAQ : ¬(Countable (spL5BNDR5BUWQR)) :=
  propLogicHSOW4744KAQM _ _ factCPWGCEHE24D6 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spL5BNDR5BUWQR)))
private theorem factYFXDDAFR5PPG : ¬(Cardinal.mk (spL5BNDR5BUWQR) ≤ Cardinal.continuum) :=
  propLogicAHLBXSEGHYIE _ _ factYUKIJXI2FDKC («conditional_rule.countable-power-cardinality-at-most-c-reflection» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factJA36UVK3EHMQ : TopologyByExample.WeightAtMostContinuum (spL5BNDR5BUWQR) :=
  propLogic2ONNXVYZFURY _ _ factM7CBTNRVURAO (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factDAL46N7URN7B : ¬(TopologicalSpace.MetrizableSpace (spL5BNDR5BUWQR)) :=
  propLogicNKU4AAMQSKQG _ _ factZXBHX7RLBLUR («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factDDH5QFXX6UGU : ¬(∀ S : Set (Set (spL5BNDR5BUWQR)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicAHLBXSEGHYIE _ _ factN6N2J7G5THKR («conditional_rule.countable-power-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact2N2W2IPKK7OH : ¬(FirstCountableTopology (spL5BNDR5BUWQR)) :=
  propLogicNKU4AAMQSKQG _ _ factUIGZHZAVVOZG («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factF2NJ3CRJEJAE : ¬(FrechetUrysohnSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ factSUOIJHJSNOCJ («conditional_rule.countable-power-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact43ZYDSLRSXR6 : ¬(SequentialSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ factNNNTK4MI3KM4 («conditional_rule.countable-power-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factMARGMXB56OMJ : ¬(TopologyByExample.CountablyTightSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ factS2H57XPDLWIA («conditional_rule.countable-power-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factSSQRVZJCMUXC : ¬(TopologyByExample.RadialSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ factEH6U6KCWO66I («conditional_rule.countable-power-radial-reflection» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factJUXQA2Z77QAE : ¬(SeqCompactSpace (spL5BNDR5BUWQR)) :=
  propLogicNKU4AAMQSKQG _ _ factM5544IVF54PE («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTO2RV5UB5L5Z : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space := by
  have h711 : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nontrivial
  exact h711
private theorem factGZTHI3MYME6C : TopologyByExample.HasNontrivialConvergentSequence (spL5BNDR5BUWQR) :=
  have _h712 : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space := conditionTO2RV5UB5L5Z
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.countable-power-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact6HFDSKEQM7QC : TopologyByExample.ContainsBetaNat (spL5BNDR5BUWQR) :=
  propLogic2ONNXVYZFURY _ _ factQP3LJXEGPFFZ (fun _ ↦ «conditional_rule.countable-power-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factS74YI6FWYUZY : ¬(PerfectlyNormalSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ fact7BFJYEQD3LJ2 («conditional_rule.countable-power-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factSMFECYPWHE72 : ¬(TopologyByExample.HereditarilyParacompactSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ factK7TMZDM2S5RB («conditional_rule.countable-power-hereditarily-paracompact-reflection» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factXJDI6PWCOPHZ : ¬(CompletelyNormalSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ fact3JGYZJSNBJW5 («conditional_rule.countable-power-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factYIMBDPLAGWBT : ¬(TopologyByExample.HereditarilySeparableSpace (spL5BNDR5BUWQR)) :=
  propLogicAHLBXSEGHYIE _ _ factFO53IV6EI2JK («conditional_rule.countable-power-hereditarily-separable-reflection» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factBZKOC3XY7AEM : ¬(DiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factJZMQS6AVUBSD (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factOVS5EH5F5XBW : ¬(Subsingleton TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factBZKOC3XY7AEM (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factFJUIJJTRVYFG : ¬(TopologyByExample.ScatteredSpace (spL5BNDR5BUWQR)) :=
  propLogicQVVFWS6YJUX6 _ _ factOVS5EH5F5XBW («conditional_rule.countable-power-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factP75IE5NBLXCP : ¬(ZeroDimensionalSpace (spL5BNDR5BUWQR)) :=
  propLogicNKU4AAMQSKQG _ _ factG3C6G62AWVSF («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factR4QYK6OPFNQR : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factJZMQS6AVUBSD (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factP6BHCKOXH2YU : ¬(ExtremallyDisconnected (spL5BNDR5BUWQR)) :=
  propLogicQVVFWS6YJUX6 _ _ factR4QYK6OPFNQR («conditional_rule.countable-power-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factYB2HRSFJCOQQ : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCXGXNMSSCSST (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factELGQW5BKQ4GJ : ¬(TopologyByExample.FSpace (spL5BNDR5BUWQR)) :=
  propLogicFMFBO3QBI4TO _ _ factYB2HRSFJCOQQ («conditional_rule.countable-power-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factECYW7FOHVK6F : ¬(∃ o : LinearOrder (spL5BNDR5BUWQR), @OrderTopology (spL5BNDR5BUWQR) _ o.toPreorder) := by
  have h741 : (∃ o : LinearOrder (spL5BNDR5BUWQR), @OrderTopology (spL5BNDR5BUWQR) _ o.toPreorder) → (CompletelyNormalSpace (spL5BNDR5BUWQR)) := by
    clear * -
    let X : Type _ := spL5BNDR5BUWQR
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spL5BNDR5BUWQR))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spL5BNDR5BUWQR))
  have h740 : ¬(∃ o : LinearOrder (spL5BNDR5BUWQR), @OrderTopology (spL5BNDR5BUWQR) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spL5BNDR5BUWQR)) (∃ o : LinearOrder (spL5BNDR5BUWQR), @OrderTopology (spL5BNDR5BUWQR) _ o.toPreorder) factXJDI6PWCOPHZ h741
  exact h740
private theorem factZP7ZCELT7JY2 : ¬(TopologyByExample.DyadicSpace (spL5BNDR5BUWQR)) :=
  propLogicBTI3WTX5LYSO _ _ factDDH5QFXX6UGU (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spL5BNDR5BUWQR)))
private theorem factPB2KADTRAVTD : ¬(TopologyByExample.CorsonCompactSpace (spL5BNDR5BUWQR)) :=
  propLogicHSOW4744KAQM _ _ factF2NJ3CRJEJAE (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spL5BNDR5BUWQR)))
private theorem factZRCQ22DAKAOF : ¬(TopologyByExample.EberleinCompactSpace (spL5BNDR5BUWQR)) :=
  propLogicBTI3WTX5LYSO _ _ factPB2KADTRAVTD (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (spL5BNDR5BUWQR)))
private theorem factDC4A4ROZJKKE : PreconnectedSpace (spL5BNDR5BUWQR) :=
  propLogic4PMWLDHUWOJX _ _ factK6AQNXFIG4JG («conditional_rule.countable-power-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact7RTEKZ6YZUOS : CompactSpace (spL5BNDR5BUWQR) :=
  propLogic4PMWLDHUWOJX _ _ factJNYOPRKUSELF («conditional_rule.countable-power-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem factXGZMNWF4SAZE : T2Space (spL5BNDR5BUWQR) :=
  propLogic4PMWLDHUWOJX _ _ fact3SZ3JTKZBNVJ («conditional_rule.countable-power-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
-- 0000000000000010000000000000: sum(beta-half-line-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨factRK5MMWBCVPA3, factE4LOVAMYLC5Y, factCQ273JERU3S6, factC4NUHS6QRA6T, factRA7SH4DEXIUC, factBHLKD5QZLRSH, factKZDQ7DQNDGTL, factF3GILMKRBU3A, factFTMXK7TQUJVT, factRVZ7CC6XHOD5, fact5SB33BRPQHFD, factTYHIH4QI76FW, factHFHVW4YQSCSO, factP3C6IUV75DQY, factNUP77OS25GPV, factY2FBS5JXTMRR, factXRIMBBX25I2O, factVGKPYBN2EPKT, factXIP5546KWV7T, factQX6JYGR4K4VP, factX7H23KPDCA5U, fact4ZGHWVR3DROX, factUP666LEMB63E, fact6WCMFJWEK4XR, fact2JSCAPVWA5DW, factDLIOQTKDZRQF, factFIVHJE5ZNRWH, factFBGYPADFV6I5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (16384 : Nat).testBit i.val) :=
  Core.mk_realises 16384 (dec_false factRK5MMWBCVPA3) (dec_false factE4LOVAMYLC5Y) (dec_false factCQ273JERU3S6) (dec_false factC4NUHS6QRA6T) (dec_false factRA7SH4DEXIUC) (dec_false factBHLKD5QZLRSH) (dec_false factKZDQ7DQNDGTL) (dec_false factF3GILMKRBU3A) (dec_false factFTMXK7TQUJVT) (dec_false factRVZ7CC6XHOD5) (dec_false fact5SB33BRPQHFD) (dec_false factTYHIH4QI76FW) (dec_false factHFHVW4YQSCSO) (dec_false factP3C6IUV75DQY) (dec_true factNUP77OS25GPV) (dec_false factY2FBS5JXTMRR) (dec_false factXRIMBBX25I2O) (dec_false factVGKPYBN2EPKT) (dec_false factXIP5546KWV7T) (dec_false factQX6JYGR4K4VP) (dec_false factX7H23KPDCA5U) (dec_false fact4ZGHWVR3DROX) (dec_false factUP666LEMB63E) (dec_false fact6WCMFJWEK4XR) (dec_false fact2JSCAPVWA5DW) (dec_false factDLIOQTKDZRQF) (dec_false factFIVHJE5ZNRWH) (dec_false factFBGYPADFV6I5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨factUJPQ3VWZDQG4, factALHBZBDBRKPG⟩, realises15⟩
-- 0001000000000010000000000000: sum(beta-half-line-identified-pair, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) := ⟨factPCEHP23Y4Y36, factBR77MU57CQDF, factK4ZDND4O3PIV, factS56AGFCHHRCI, factWPIGAAOP4VAF, factC65UGD3F7QNK, factVOQWVARMSLYI, factDH6RR2MRWCFV, fact7JRLGBLNXC7S, factGDONKW77ZQ54, factOBQUR3YKMYLO, factNW4YI6GWR45X, fact2JJQOU4WKSGV, factP5LRYALVZYI5, factAFYER3GX3X6Z, factRV5TKGLQKVCY, fact54V34U4ZPQB2, factRJ3FDNDHFYZN, factIII2M7QYT346, factGIBCU5YKDPNG, factTH2LAPCGB66J, factSZN7JUL3D4NU, factIESCEWXJKFXI, factPEPTBQYWUU4X, fact64DY7NAPG556, fact4A5RRNES2DSN, factKVU2ZPERL62T, factBJ3YJDZ67FQ6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) = (fun i ↦ (16392 : Nat).testBit i.val) :=
  Core.mk_realises 16392 (dec_false factPCEHP23Y4Y36) (dec_false factBR77MU57CQDF) (dec_false factK4ZDND4O3PIV) (dec_true factS56AGFCHHRCI) (dec_false factWPIGAAOP4VAF) (dec_false factC65UGD3F7QNK) (dec_false factVOQWVARMSLYI) (dec_false factDH6RR2MRWCFV) (dec_false fact7JRLGBLNXC7S) (dec_false factGDONKW77ZQ54) (dec_false factOBQUR3YKMYLO) (dec_false factNW4YI6GWR45X) (dec_false fact2JJQOU4WKSGV) (dec_false factP5LRYALVZYI5) (dec_true factAFYER3GX3X6Z) (dec_false factRV5TKGLQKVCY) (dec_false fact54V34U4ZPQB2) (dec_false factRJ3FDNDHFYZN) (dec_false factIII2M7QYT346) (dec_false factGIBCU5YKDPNG) (dec_false factTH2LAPCGB66J) (dec_false factSZN7JUL3D4NU) (dec_false factIESCEWXJKFXI) (dec_false factPEPTBQYWUU4X) (dec_false fact64DY7NAPG556) (dec_false fact4A5RRNES2DSN) (dec_false factKVU2ZPERL62T) (dec_false factBJ3YJDZ67FQ6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), inferInstance, ⟨factSFLNOWCBZ4WN, factVKVUARCGZ3CX⟩, realises16⟩
-- 0000000000000110000000000000: sum(stone-cech-uncountable, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(Finite ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) := ⟨fact7JTMKTMTUHVU, factLBTIPH3LSW5Z, fact5UY2PHC7GEIG, fact576V4G45RFYY, fact5KXWIVXH65FG, factYIGQEQIINXRQ, factJK3HFXYNWYAO, factHXRW4TMBYF2B, factPMGEYZYRQ7JO, factDR6PYHWFMOFW, factMDVKNLNINDEN, factSLQ53LHEXIBZ, factVT5WUVFKUAZ3, factV5DFX7SDMBZ4, fact5C2IJHKKOS5E, factFWTT3364DVHN, factA7BZIEZO7CKD, fact3A4G5MBRJRMM, factB32KSS445RMN, fact6PRK2ZWCH7VS, factT35GWV6OSALZ, factIPULSVWOHUGL, factB24V7NI47CHC, factTIH5KBJ67G6O, fact73KVQI7P2FY2, factADGZVPZVCFX4, factJLEDD5YM5ESR, factV5BN5FBTLF6Z⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) = (fun i ↦ (24576 : Nat).testBit i.val) :=
  Core.mk_realises 24576 (dec_false fact7JTMKTMTUHVU) (dec_false factLBTIPH3LSW5Z) (dec_false fact5UY2PHC7GEIG) (dec_false fact576V4G45RFYY) (dec_false fact5KXWIVXH65FG) (dec_false factYIGQEQIINXRQ) (dec_false factJK3HFXYNWYAO) (dec_false factHXRW4TMBYF2B) (dec_false factPMGEYZYRQ7JO) (dec_false factDR6PYHWFMOFW) (dec_false factMDVKNLNINDEN) (dec_false factSLQ53LHEXIBZ) (dec_false factVT5WUVFKUAZ3) (dec_true factV5DFX7SDMBZ4) (dec_true fact5C2IJHKKOS5E) (dec_false factFWTT3364DVHN) (dec_false factA7BZIEZO7CKD) (dec_false fact3A4G5MBRJRMM) (dec_false factB32KSS445RMN) (dec_false fact6PRK2ZWCH7VS) (dec_false factT35GWV6OSALZ) (dec_false factIPULSVWOHUGL) (dec_false factB24V7NI47CHC) (dec_false factTIH5KBJ67G6O) (dec_false fact73KVQI7P2FY2) (dec_false factADGZVPZVCFX4) (dec_false factJLEDD5YM5ESR) (dec_false factV5BN5FBTLF6Z)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), inferInstance, ⟨factV6FIHBEPLDNO, factOF77MF4UK3RH⟩, realises17⟩
-- 0001000000000110000000000000: sum(stone-cech-remainder, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) := ⟨fact5GQ4UKHYITTU, factBFVY7ZDQHO5P, fact6DQALNRXCQBI, factNEFLL2CLRH4Y, factIOI3M6LK2H3C, fact5USKDEVV5KTE, factNXRPJEHAPFYX, fact6UJKRBCIHO7N, factZYJ44CAAOJVJ, fact55QA6IO4JHF3, factEKW6X5WSSXLX, factQRAVRURDQ3LD, fact7RA6QHHO7S4H, factHJP6PCZI5ZW2, factTSQNB6NEOE5Y, factSD7CR7WEQIPF, factUBSPUIF73LSP, factMFN5I7WXAIF5, factKIGTQWLK4IMD, factW4JGDTTICR64, factIRSS7O4DWJEK, factRET3IJIUJS5P, factCQR45XK4MZGL, factHOQBSTPEHDYV, factB7NXGHFWX6VP, factOL2UDSUNUMR3, fact5K2TILXSV7SR, factFWUVG5PWEMPR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) = (fun i ↦ (24584 : Nat).testBit i.val) :=
  Core.mk_realises 24584 (dec_false fact5GQ4UKHYITTU) (dec_false factBFVY7ZDQHO5P) (dec_false fact6DQALNRXCQBI) (dec_true factNEFLL2CLRH4Y) (dec_false factIOI3M6LK2H3C) (dec_false fact5USKDEVV5KTE) (dec_false factNXRPJEHAPFYX) (dec_false fact6UJKRBCIHO7N) (dec_false factZYJ44CAAOJVJ) (dec_false fact55QA6IO4JHF3) (dec_false factEKW6X5WSSXLX) (dec_false factQRAVRURDQ3LD) (dec_false fact7RA6QHHO7S4H) (dec_true factHJP6PCZI5ZW2) (dec_true factTSQNB6NEOE5Y) (dec_false factSD7CR7WEQIPF) (dec_false factUBSPUIF73LSP) (dec_false factMFN5I7WXAIF5) (dec_false factKIGTQWLK4IMD) (dec_false factW4JGDTTICR64) (dec_false factIRSS7O4DWJEK) (dec_false factRET3IJIUJS5P) (dec_false factCQR45XK4MZGL) (dec_false factHOQBSTPEHDYV) (dec_false factB7NXGHFWX6VP) (dec_false factOL2UDSUNUMR3) (dec_false fact5K2TILXSV7SR) (dec_false factFWUVG5PWEMPR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), inferInstance, ⟨factKIZISSA2ZGIN, factWWJA7WN6A2JY⟩, realises18⟩
-- 0000000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨factBQTDZDL3X2JJ, factAI7OZIX4XUSK, fact6VUTOOBH5PAC, factORT5Z3MUH36Q, factRSX2OU4FHTZV, fact7QCN34I7CAYK, factLQ2RZEKZDNID, factNAKCHHNFEVM2, factRHTOTFFCPR4G, fact34V7Q72BMUWD, factGQEJ37UZOGNJ, fact7VMZCE5FSXWD, factPTV4INOKLRRI, fact2HRYJ4AFNXZ4, factHLQENOA3FUZY, factXRO2MN5ZYBW5, factPHB4ZZMGJOZH, factR4D2JYFOCU2Y, factKN4MTZSGEO5J, factICYQNAVYJN4L, factRNCYPF44FVJS, factRJC2ZMTPZ2WR, fact3FYMZDDSHCSW, factKE6CTDKJIYAS, fact57KX5OCJQP5C, fact4D43WYRIC3Q4, factUWVNYZ3DE65L, factBXLDIEDBNW2O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  Core.mk_realises 1064960 (dec_false factBQTDZDL3X2JJ) (dec_false factAI7OZIX4XUSK) (dec_false fact6VUTOOBH5PAC) (dec_false factORT5Z3MUH36Q) (dec_false factRSX2OU4FHTZV) (dec_false fact7QCN34I7CAYK) (dec_false factLQ2RZEKZDNID) (dec_false factNAKCHHNFEVM2) (dec_false factRHTOTFFCPR4G) (dec_false fact34V7Q72BMUWD) (dec_false factGQEJ37UZOGNJ) (dec_false fact7VMZCE5FSXWD) (dec_false factPTV4INOKLRRI) (dec_false fact2HRYJ4AFNXZ4) (dec_true factHLQENOA3FUZY) (dec_false factXRO2MN5ZYBW5) (dec_false factPHB4ZZMGJOZH) (dec_false factR4D2JYFOCU2Y) (dec_false factKN4MTZSGEO5J) (dec_false factICYQNAVYJN4L) (dec_true factRNCYPF44FVJS) (dec_false factRJC2ZMTPZ2WR) (dec_false fact3FYMZDDSHCSW) (dec_false factKE6CTDKJIYAS) (dec_false fact57KX5OCJQP5C) (dec_false fact4D43WYRIC3Q4) (dec_false factUWVNYZ3DE65L) (dec_false factBXLDIEDBNW2O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨factAQF2VCXDKH5Z, fact2ENBOJWDTQDO⟩, realises43⟩
-- 0001000000000010000000100000: sum(beta-half-line-remainder, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) := ⟨fact53PECZL4JYBG, factE6WFY4D4JSXA, factTQSM263JDLNV, fact6OCSSWASCLYM, fact5WMH63T6EC3U, factL6ERPJZ3IJGY, factDMMVESWOHN2B, factKL5AK5FJMV42, factH2FU6GKZ7BW5, factNGLNUXN2VTAW, factX2C6LPLBHTXS, factP46ZZPD2LIRO, factE42CD2E3DDFY, factQDD7AUFJEQSG, factNLOK6DPWENJK, factB75MOOEJJC4A, factYCJIIU5AEQ67, factPOKXNBUOJLY6, factRTQOPND4SF7Z, factK4FUD7NBLJZN, factNZ46YA5WWLCR, factRZOR64K7OXEJ, factRZ46LWFE7PFA, factL3OC2HFYQO3T, factE6AHS26XDTKB, factTJ7QG5MS7EZU, factTJTMEFR762WY, factMMSU7LZ4MWBX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  Core.mk_realises 4210696 (dec_false fact53PECZL4JYBG) (dec_false factE6WFY4D4JSXA) (dec_false factTQSM263JDLNV) (dec_true fact6OCSSWASCLYM) (dec_false fact5WMH63T6EC3U) (dec_false factL6ERPJZ3IJGY) (dec_false factDMMVESWOHN2B) (dec_false factKL5AK5FJMV42) (dec_false factH2FU6GKZ7BW5) (dec_false factNGLNUXN2VTAW) (dec_false factX2C6LPLBHTXS) (dec_false factP46ZZPD2LIRO) (dec_false factE42CD2E3DDFY) (dec_false factQDD7AUFJEQSG) (dec_true factNLOK6DPWENJK) (dec_false factB75MOOEJJC4A) (dec_false factYCJIIU5AEQ67) (dec_false factPOKXNBUOJLY6) (dec_false factRTQOPND4SF7Z) (dec_false factK4FUD7NBLJZN) (dec_false factNZ46YA5WWLCR) (dec_false factRZOR64K7OXEJ) (dec_true factRZ46LWFE7PFA) (dec_false factL3OC2HFYQO3T) (dec_false factE6AHS26XDTKB) (dec_false factTJ7QG5MS7EZU) (dec_false factTJTMEFR762WY) (dec_false factMMSU7LZ4MWBX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), inferInstance, ⟨factRNELEXI2OIXY, factD4QZ4HLRPE2E⟩, realises74⟩
-- 0000000000000010000011100000: stone-cech-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Countable TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space)) := ⟨Shared01.factACWH7BKGJE2X, factMI6RDXTWQD5L, Shared01.factTPUQI67NQBAT, Shared01.factQSMPPXGHTVZ5, Shared01.fact4KNO5KNGZKKL, Shared01.factNT2VC4KLYSOY, Shared01.factCEQFIM6KGYUS, Shared01.factX6PZP6577HQY, Shared01.factCCA4BZFMNZVK, Shared01.factCNCB7GYTHDXT, Shared01.factIQ65T7ZHIGQO, Shared01.factQWF4JM6IN6RB, Shared01.factWZEFGIL5NVIF, Shared01.factO3LMVCJVE75P, Shared01.factFSZBSLS5HKXI, Shared01.factU4H6MKFACPT7, Shared01.fact47ETQVO2S2LM, Shared01.fact2Y3CJHG7YLDK, Shared01.factMQWKZXCZRCNU, factK5JOS2OZEP7T, Shared01.factFJYS3V52QELA, Shared01.fact6SCC2KHDVEPZ, Shared01.factJBE5FVYTVOBR, Shared01.factGJWB7Q5BADCO, Shared01.fact5VOQ62F4YPLH, Shared01.factKWIMZU7TZR5G, Shared01.factI7EFDSN2Z2WP, factN2K6WO4CKGK3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.StoneCechUncountable.Space) = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  Core.mk_realises 7356416 (dec_false Shared01.factACWH7BKGJE2X) (dec_false factMI6RDXTWQD5L) (dec_false Shared01.factTPUQI67NQBAT) (dec_false Shared01.factQSMPPXGHTVZ5) (dec_false Shared01.fact4KNO5KNGZKKL) (dec_false Shared01.factNT2VC4KLYSOY) (dec_false Shared01.factCEQFIM6KGYUS) (dec_false Shared01.factX6PZP6577HQY) (dec_false Shared01.factCCA4BZFMNZVK) (dec_false Shared01.factCNCB7GYTHDXT) (dec_false Shared01.factIQ65T7ZHIGQO) (dec_false Shared01.factQWF4JM6IN6RB) (dec_false Shared01.factWZEFGIL5NVIF) (dec_false Shared01.factO3LMVCJVE75P) (dec_true Shared01.factFSZBSLS5HKXI) (dec_false Shared01.factU4H6MKFACPT7) (dec_false Shared01.fact47ETQVO2S2LM) (dec_false Shared01.fact2Y3CJHG7YLDK) (dec_false Shared01.factMQWKZXCZRCNU) (dec_false factK5JOS2OZEP7T) (dec_true Shared01.factFJYS3V52QELA) (dec_true Shared01.fact6SCC2KHDVEPZ) (dec_true Shared01.factJBE5FVYTVOBR) (dec_false Shared01.factGJWB7Q5BADCO) (dec_false Shared01.fact5VOQ62F4YPLH) (dec_false Shared01.factKWIMZU7TZR5G) (dec_false Shared01.factI7EFDSN2Z2WP) (dec_false factN2K6WO4CKGK3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechUncountable.Space), inferInstance, ⟨Shared01.factZBKXOEQZICEU, Shared01.factESDLUMQW6EXJ⟩, realises77⟩
-- 1111111111111001111111111110: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (Finite Bool) ∧ (Countable Bool) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Bool) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.SeparableSpace Bool) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Bool) ∧ (FrechetUrysohnSpace Bool) ∧ (SequentialSpace Bool) ∧ (TopologyByExample.CountablyTightSpace Bool) ∧ (TopologyByExample.RadialSpace Bool) ∧ (SeqCompactSpace Bool) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat Bool)) ∧ (PerfectlyNormalSpace Bool) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool) ∧ (CompletelyNormalSpace Bool) ∧ (TopologyByExample.HereditarilySeparableSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (ExtremallyDisconnected Bool) ∧ (TopologyByExample.FSpace Bool) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Bool) ∧ (TopologyByExample.EberleinCompactSpace Bool) ∧ (TopologyByExample.CorsonCompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) := ⟨Shared01.fact5IWEQYX7BZJ7, factDSAVAFEVTSED, fact5CKA2IUUXJSN, Shared01.factJOI4EJFBTMPL, Shared01.factGV3FNNNYAAQM, Shared01.factHBQD4VHIGSBB, fact2AFFR3V6Z7FF, Shared01.factFTT4A2X52POO, factRV5FZAXZ52YJ, factAOF6QT7SNXS6, factV5B3WBALOVH7, factO5HO7DVZXEIR, Shared01.factC3WPRN7K3TTP, factPPHJDV6CHHIU, fact3BEQ57KWXCTA, factKUJG5GSW42FU, factUGCO62QNPAXJ, factPOOJSXPSE5TX, fact6KDO7PVH4PHB, Shared01.factDXS7A3AEBYTZ, Shared01.factI6M7N4X37LMJ, factSMTO6IO4J5KQ, fact3RJ3ROV7GIKU, factGYGYREBIPDVU, Shared01.factDCUJ4DFITFDL, Shared01.factHRTVXKA3AJGW, Shared01.factHIU4YM3B2XH2, Shared01.factL2AEPAGEGLDJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow (Bool) = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  Core.mk_realises 134193151 (dec_true Shared01.fact5IWEQYX7BZJ7) (dec_true factDSAVAFEVTSED) (dec_true fact5CKA2IUUXJSN) (dec_true Shared01.factJOI4EJFBTMPL) (dec_true Shared01.factGV3FNNNYAAQM) (dec_true Shared01.factHBQD4VHIGSBB) (dec_true fact2AFFR3V6Z7FF) (dec_true Shared01.factFTT4A2X52POO) (dec_true factRV5FZAXZ52YJ) (dec_true factAOF6QT7SNXS6) (dec_true factV5B3WBALOVH7) (dec_true factO5HO7DVZXEIR) (dec_true Shared01.factC3WPRN7K3TTP) (dec_false factPPHJDV6CHHIU) (dec_false fact3BEQ57KWXCTA) (dec_true factKUJG5GSW42FU) (dec_true factUGCO62QNPAXJ) (dec_true factPOOJSXPSE5TX) (dec_true fact6KDO7PVH4PHB) (dec_true Shared01.factDXS7A3AEBYTZ) (dec_true Shared01.factI6M7N4X37LMJ) (dec_true factSMTO6IO4J5KQ) (dec_true fact3RJ3ROV7GIKU) (dec_true factGYGYREBIPDVU) (dec_true Shared01.factDCUJ4DFITFDL) (dec_true Shared01.factHRTVXKA3AJGW) (dec_true Shared01.factHIU4YM3B2XH2) (dec_false Shared01.factL2AEPAGEGLDJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134193151 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared01.factDQORMFDCDOSA, Shared01.factLKYBW25C66W2⟩, realises129⟩
-- 0000000000000010000000000001: product(beta-half-line-high-weight-remainder, beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(Finite ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨fact3IJY4ZM57BSZ, fact5MOXIJDRWXLR, factRFS3S2ST264N, factQ4NK2XI5UFNE, factSCYUJ3OL4OPB, factT7MO4QRRSDX2, factEZXNGA727OP5, factMTO2OWOWRSXV, fact2YC2QMFXFEQN, factD5QNWT5W6VV6, factFUOZGLSHCO2H, fact53IODQAOOHA7, factYCPT64WEM3UZ, factZXV3S4NZ5622, factXH7MWUMSZU7S, factVTFAVJXVBE2J, fact6KEUBOJD5CBP, factX2PGRPTAU4HE, factUTJ5NKS6VNOG, factFHME53B2TQV3, factXD2JI73WQ47Q, fact5CPTNYTYFCCB, fact4D7NBUVJ2DOX, factIODTY4K4WPNK, factXUZC3IEVDBHP, factUICXDRA6G3XD, factQTSIE5BVNMNV, fact7Y7X3AALW5CV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  Core.mk_realises 134234112 (dec_false fact3IJY4ZM57BSZ) (dec_false fact5MOXIJDRWXLR) (dec_false factRFS3S2ST264N) (dec_false factQ4NK2XI5UFNE) (dec_false factSCYUJ3OL4OPB) (dec_false factT7MO4QRRSDX2) (dec_false factEZXNGA727OP5) (dec_false factMTO2OWOWRSXV) (dec_false fact2YC2QMFXFEQN) (dec_false factD5QNWT5W6VV6) (dec_false factFUOZGLSHCO2H) (dec_false fact53IODQAOOHA7) (dec_false factYCPT64WEM3UZ) (dec_false factZXV3S4NZ5622) (dec_true factXH7MWUMSZU7S) (dec_false factVTFAVJXVBE2J) (dec_false fact6KEUBOJD5CBP) (dec_false factX2PGRPTAU4HE) (dec_false factUTJ5NKS6VNOG) (dec_false factFHME53B2TQV3) (dec_false factXD2JI73WQ47Q) (dec_false fact5CPTNYTYFCCB) (dec_false fact4D7NBUVJ2DOX) (dec_false factIODTY4K4WPNK) (dec_false factXUZC3IEVDBHP) (dec_false factUICXDRA6G3XD) (dec_false factQTSIE5BVNMNV) (dec_true fact7Y7X3AALW5CV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨factV73AT7AT7EE6, factSB4XYFUFN4JE⟩, realises145⟩
-- 0001000000000010000000000001: beta-half-line-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := ⟨factANQWIOEZOSIB, fact5VV6BA2FZQZT, factYUKIJXI2FDKC, factM7CBTNRVURAO, factZXBHX7RLBLUR, factNXA7YYKPAEN3, factN6N2J7G5THKR, factUIGZHZAVVOZG, factSUOIJHJSNOCJ, factNNNTK4MI3KM4, factS2H57XPDLWIA, factEH6U6KCWO66I, factM5544IVF54PE, factS7PY3XKHOZD4, factQP3LJXEGPFFZ, fact7BFJYEQD3LJ2, factK7TMZDM2S5RB, fact3JGYZJSNBJW5, factFO53IV6EI2JK, fact5UCJRUAXZ4SZ, factG3C6G62AWVSF, factPGAIG2QBIZBX, factCXGXNMSSCSST, factGZOVTCVAG6ZF, factBQYS2JY3NI67, factBRZ6NPN7OS7I, fact5DGEELOBYBTR, factK6AQNXFIG4JG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.BetaHalfLineIdentifiedPair.Space) = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  Core.mk_realises 134234120 (dec_false factANQWIOEZOSIB) (dec_false fact5VV6BA2FZQZT) (dec_false factYUKIJXI2FDKC) (dec_true factM7CBTNRVURAO) (dec_false factZXBHX7RLBLUR) (dec_false factNXA7YYKPAEN3) (dec_false factN6N2J7G5THKR) (dec_false factUIGZHZAVVOZG) (dec_false factSUOIJHJSNOCJ) (dec_false factNNNTK4MI3KM4) (dec_false factS2H57XPDLWIA) (dec_false factEH6U6KCWO66I) (dec_false factM5544IVF54PE) (dec_false factS7PY3XKHOZD4) (dec_true factQP3LJXEGPFFZ) (dec_false fact7BFJYEQD3LJ2) (dec_false factK7TMZDM2S5RB) (dec_false fact3JGYZJSNBJW5) (dec_false factFO53IV6EI2JK) (dec_false fact5UCJRUAXZ4SZ) (dec_false factG3C6G62AWVSF) (dec_false factPGAIG2QBIZBX) (dec_false factCXGXNMSSCSST) (dec_false factGZOVTCVAG6ZF) (dec_false factBQYS2JY3NI67) (dec_false factBRZ6NPN7OS7I) (dec_false fact5DGEELOBYBTR) (dec_true factK6AQNXFIG4JG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineIdentifiedPair.Space), inferInstance, ⟨factJNYOPRKUSELF, fact3SZ3JTKZBNVJ⟩, realises146⟩
-- 0001000000000110000000000001: countable-power(beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(Finite (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (TopologyByExample.ContainsBetaNat (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨factACP26RLVTQDL, factWS6M6KT3HDAQ, factYFXDDAFR5PPG, factJA36UVK3EHMQ, factDAL46N7URN7B, factCPWGCEHE24D6, factDDH5QFXX6UGU, fact2N2W2IPKK7OH, factF2NJ3CRJEJAE, fact43ZYDSLRSXR6, factMARGMXB56OMJ, factSSQRVZJCMUXC, factJUXQA2Z77QAE, factGZTHI3MYME6C, fact6HFDSKEQM7QC, factS74YI6FWYUZY, factSMFECYPWHE72, factXJDI6PWCOPHZ, factYIMBDPLAGWBT, factFJUIJJTRVYFG, factP75IE5NBLXCP, factP6BHCKOXH2YU, factELGQW5BKQ4GJ, factECYW7FOHVK6F, factZP7ZCELT7JY2, factZRCQ22DAKAOF, factPB2KADTRAVTD, factDC4A4ROZJKKE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134242312 : Nat).testBit i.val) :=
  Core.mk_realises 134242312 (dec_false factACP26RLVTQDL) (dec_false factWS6M6KT3HDAQ) (dec_false factYFXDDAFR5PPG) (dec_true factJA36UVK3EHMQ) (dec_false factDAL46N7URN7B) (dec_false factCPWGCEHE24D6) (dec_false factDDH5QFXX6UGU) (dec_false fact2N2W2IPKK7OH) (dec_false factF2NJ3CRJEJAE) (dec_false fact43ZYDSLRSXR6) (dec_false factMARGMXB56OMJ) (dec_false factSSQRVZJCMUXC) (dec_false factJUXQA2Z77QAE) (dec_true factGZTHI3MYME6C) (dec_true fact6HFDSKEQM7QC) (dec_false factS74YI6FWYUZY) (dec_false factSMFECYPWHE72) (dec_false factXJDI6PWCOPHZ) (dec_false factYIMBDPLAGWBT) (dec_false factFJUIJJTRVYFG) (dec_false factP75IE5NBLXCP) (dec_false factP6BHCKOXH2YU) (dec_false factELGQW5BKQ4GJ) (dec_false factECYW7FOHVK6F) (dec_false factZP7ZCELT7JY2) (dec_false factZRCQ22DAKAOF) (dec_false factPB2KADTRAVTD) (dec_true factDC4A4ROZJKKE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242312 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨fact7RTEKZ6YZUOS, factXGZMNWF4SAZE⟩, realises148⟩
-- 0000000000000010000000100001: beta-half-line-high-weight-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := ⟨factWFKUDVJESTKA, factMUDV2ZNBQOSZ, factLN5HZW3HAJ7K, factLBESB7QG3ZO2, factC25THHKLWKPI, factJJZ6LWIDVA6H, factGR7VEFF6CC3J, factDTKN4EGRLONY, factWTGAMQC5L4CT, factKGNXMKP4AVWP, factXO4PJ7EDGKTC, factQ7OCK2AZ4ZAW, factK7ZJO4GOMNJH, factV4S7WFDVTWB5, factLTRIO6YSIILK, factKAJYI53P54ZK, factUMDMI2MDNGPA, factL46AL4AEAVNE, factCE4EBBTACMP2, factQGE76Z5C24ZG, factXMTJ3KGG4YQE, factRF6FHGBPZKDU, factRVDN7HSVT63N, factT4IAOJUFDO4V, fact4E2X2JXHQFQ2, factV36ETEEHUWEB, factQVXB5CYUZGHG, factE3NYPPUJYX7U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  Core.mk_realises 138428416 (dec_false factWFKUDVJESTKA) (dec_false factMUDV2ZNBQOSZ) (dec_false factLN5HZW3HAJ7K) (dec_false factLBESB7QG3ZO2) (dec_false factC25THHKLWKPI) (dec_false factJJZ6LWIDVA6H) (dec_false factGR7VEFF6CC3J) (dec_false factDTKN4EGRLONY) (dec_false factWTGAMQC5L4CT) (dec_false factKGNXMKP4AVWP) (dec_false factXO4PJ7EDGKTC) (dec_false factQ7OCK2AZ4ZAW) (dec_false factK7ZJO4GOMNJH) (dec_false factV4S7WFDVTWB5) (dec_true factLTRIO6YSIILK) (dec_false factKAJYI53P54ZK) (dec_false factUMDMI2MDNGPA) (dec_false factL46AL4AEAVNE) (dec_false factCE4EBBTACMP2) (dec_false factQGE76Z5C24ZG) (dec_false factXMTJ3KGG4YQE) (dec_false factRF6FHGBPZKDU) (dec_true factRVDN7HSVT63N) (dec_false factT4IAOJUFDO4V) (dec_false fact4E2X2JXHQFQ2) (dec_false factV36ETEEHUWEB) (dec_false factQVXB5CYUZGHG) (dec_true factE3NYPPUJYX7U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineHighWeightRemainder.Space), inferInstance, ⟨factXFC32VPQIDVH, factF23N3ULROFW4⟩, realises159⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
