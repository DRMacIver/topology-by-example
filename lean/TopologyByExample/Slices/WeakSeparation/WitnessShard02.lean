/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Slices.WeakSeparation.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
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
public import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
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
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointGames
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
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
private noncomputable abbrev spLAN5GOZZXLFL := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev spE2ULBPPZCGII := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp7TBDG4S3FLP2 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev spPOWNBHWCHEGG := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp45O4KXAYKGZJ := (TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev spCYJQ4AIZRQXX := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev spXOHD62UYF2VI := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spMNAFUV37R3MV := (TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev spAC2TZ6KGHNHI := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spRGZCU53Z6QTF := (TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spWJM2TN3FPLO7 := (TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev spUV7CAUITAWVL := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spDAHULSWO35S3 := OnePoint TopologyByExample.ArensFort
private theorem factYI63UGEJP34M : ¬(T1Space (spUV7CAUITAWVL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHSUD5MLLXIBC : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spUV7CAUITAWVL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact36P4PJQ7GNPX : ¬(TopologyByExample.KCSpace (spUV7CAUITAWVL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factUJHTMUXEDRBV : ¬(TopologyByExample.KCSquare (spUV7CAUITAWVL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factK5QMJCNTPSKH : ¬(T2Space (spUV7CAUITAWVL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factBCX65WPVHC4T : ¬(CompactSpace (spUV7CAUITAWVL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC54DPOPSIUFB («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factKOVADRRIQH4D : ¬(CountablyCompactSpace (spUV7CAUITAWVL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factR3YLJKEACUF4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factGMRIWWRXW3R5 : ¬(TopologyByExample.AnticompactSpace (spUV7CAUITAWVL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7GCEYIN6USUV («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factNZTKQBXYBM45 : ¬(LocallyCompactSpace (spUV7CAUITAWVL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPN2JQP4X3SSG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factL2J4IW42U756 : ¬(TopologyByExample.CoherentSpace (spUV7CAUITAWVL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factAYJVQ7Z3JTCZ : SequentialSpace (spUV7CAUITAWVL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factA43L2DEH6S6S Shared00.fact5AAX7NDZRMMR («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factYXTYJRRJN25B : ¬(FrechetUrysohnSpace (spUV7CAUITAWVL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPPQV5AFJG2FN («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCG7QWR7Y3H3V : ¬(FirstCountableTopology (spUV7CAUITAWVL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHAJ6EUHASKRY («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factX6IOMY2LEDEY : ¬(TopologyByExample.SequentiallyDiscreteSpace (spUV7CAUITAWVL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC2OUB45TNQ5G («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6G7DLX7BO62I : TopologyByExample.CountablyTightSpace (spUV7CAUITAWVL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2ZWANFCUBX4H Shared00.factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factKSOBRNTBAG5U : ¬(T1Space (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factMKMTEY2YUFTT : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factZ7Q2I24EY6B3 : ¬(TopologyByExample.KCSpace (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factWHQLOZZPT7NQ : ¬(TopologyByExample.KCSquare (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3DZ5BM7MBEGV : ¬(T2Space (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factYLJYJK3TMBS6 : ¬(CompactSpace (spAC2TZ6KGHNHI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5TXSHM6ZQMPP : CountablyCompactSpace (spAC2TZ6KGHNHI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXUETBPPR5ZK4 Shared00.factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2SQ7IMUX64SA : ¬(TopologyByExample.AnticompactSpace (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact3K2VOVEFKPXC («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factPREVX5WG2QSA : ¬(LocallyCompactSpace (spAC2TZ6KGHNHI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factAYP2YLAKEYN7 : ¬(TopologyByExample.CoherentSpace (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factUYRBKUJY37TE : ¬(SequentialSpace (spAC2TZ6KGHNHI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCHZ36IVJZ7BZ : ¬(FrechetUrysohnSpace (spAC2TZ6KGHNHI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factXVPULY4DCVHU : ¬(FirstCountableTopology (spAC2TZ6KGHNHI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factMWI6OSAPWSFM : ¬(TopologyByExample.SequentiallyDiscreteSpace (spAC2TZ6KGHNHI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIISUDW4G635Y («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCOW2S325LKWM : ¬(TopologyByExample.CountablyTightSpace (spAC2TZ6KGHNHI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3755QBX2EZ4H : ¬(T1Space (spCYJQ4AIZRQXX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact42KD4WB7DYVW : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spCYJQ4AIZRQXX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factVD2WDGMIKP74 : ¬(TopologyByExample.KCSpace (spCYJQ4AIZRQXX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factO5ZWITYL3GQ5 : ¬(TopologyByExample.KCSquare (spCYJQ4AIZRQXX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factSRES6RPXQ7EY : ¬(T2Space (spCYJQ4AIZRQXX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factPNACTG5RGL56 : ¬(CompactSpace (spCYJQ4AIZRQXX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factSODDROG2PJBQ : CountablyCompactSpace (spCYJQ4AIZRQXX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.factXUETBPPR5ZK4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact3NC2SNTRLDHZ : ¬(TopologyByExample.AnticompactSpace (spCYJQ4AIZRQXX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factUWTUY3X34BOQ : ¬(LocallyCompactSpace (spCYJQ4AIZRQXX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factMAOVNZZ5KPIL : TopologyByExample.CoherentSpace (spCYJQ4AIZRQXX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFH7UPCXXE4IB Shared00.fact4XLDXFVAOWJZ («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factU3BKVMADUITV : ¬(SequentialSpace (spCYJQ4AIZRQXX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factRJMJLIRHQSC6 : ¬(FrechetUrysohnSpace (spCYJQ4AIZRQXX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factC7STW4WKVJNT : ¬(FirstCountableTopology (spCYJQ4AIZRQXX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factMOW6FMW3FTPZ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spCYJQ4AIZRQXX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factRBV5F7QG7JPT : ¬(TopologyByExample.CountablyTightSpace (spCYJQ4AIZRQXX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factT7LKCJRWBFHF : ¬(T1Space (spXOHD62UYF2VI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factZE5RX3C2NRJD : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spXOHD62UYF2VI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factPSZUCEIPZ7BR : ¬(TopologyByExample.KCSpace (spXOHD62UYF2VI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factF2SEDBGVL6GQ : ¬(TopologyByExample.KCSquare (spXOHD62UYF2VI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factRF23B3SCM2S4 : ¬(T2Space (spXOHD62UYF2VI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factFFB4FLLUSQ2K : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionCXVJ5ZM27YQC : Nonempty TopologyByExample.OmegaOne := by
  have h103 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQ4554BANPSWP : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h105 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h105
private theorem factJ4J5KBNPIA3G : ¬(CompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h104 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h106 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicLPSBYM6D73SM _ _ _ factFFB4FLLUSQ2K («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factGLIKYKHXYZU3 : ¬(CompactSpace (spXOHD62UYF2VI)) :=
  propLogicEORSNBC7IGRK _ _ _ factJ4J5KBNPIA3G («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factNO77NSTZ6KHM : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
private theorem factAVAMQJU6MMT3 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNO77NSTZ6KHM (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem factAIZ67CZPNW6O : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem factFBRTJFUGWGVU : CountablyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic3IB6Y4VOEJAJ _ _ _ _ _ factAVAMQJU6MMT3 factAIZ67CZPNW6O («conditional_rule.product-countably-compact-compact-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factK6GGZFCZD7SH : CountablyCompactSpace (spXOHD62UYF2VI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factLZ4QVRZFXXHZ factFBRTJFUGWGVU («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factGSBMQ3UJGMFN : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGH3LC7OEYI4T : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h122 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h121 : T2Space TopologyByExample.OmegaOne := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) factGSBMQ3UJGMFN h122
    exact h121
private theorem factTRFS4PSNK5OC : T1Space TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGH3LC7OEYI4T (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
private theorem factPFVCTJAWE3TN : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
private theorem factYZBFWDCTUUWD : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factPFVCTJAWE3TN (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
private theorem factNC2T23T56SVA : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
private theorem factL26MC52ZZ6NR : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNC2T23T56SVA (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
private theorem factTEMCBTUMLK3V : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factYZBFWDCTUUWD factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem factL6UKNMGI5V2P : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOne) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTRFS4PSNK5OC factTEMCBTUMLK3V (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem factVT2VOVEA4UHB : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h131 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h132 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicLPSBYM6D73SM _ _ _ factL6UKNMGI5V2P («conditional_rule.product-anticompact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factKHXGVNWP4SBP : ¬(TopologyByExample.AnticompactSpace (spXOHD62UYF2VI)) :=
  propLogicEORSNBC7IGRK _ _ _ factVT2VOVEA4UHB («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact7WYZTZZPIAH3 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ Shared00.factQDIPPLT22LOQ (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
private theorem factF6KAGNKYYBNU : TopologyByExample.OrdinalTopologySpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.ordinalTopology
private theorem factYWDJMWQ3VXYU : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factF6KAGNKYYBNU (fun _ ↦ «conditional_rule.ordinal-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem factO2WBQ3CKJSPA : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factYWDJMWQ3VXYU (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem factUVLD76PJAD2D : TopologyByExample.OrdinalTopologySpace (OnePoint TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePlusOne.ordinalTopology
private theorem factCQOVKZAJK5KS : PrespectralSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicOVQ5B3QYRHE2 _ _ factUVLD76PJAD2D (fun _ ↦ «conditional_rule.ordinal-space-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem factJPV5QGV2KK3S : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic2ONNXVYZFURY _ _ factCQOVKZAJK5KS (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem factQYRRPR7UHC2P : LocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogicIRMZMUXRMMDI _ _ _ factO2WBQ3CKJSPA factJPV5QGV2KK3S (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact543L7C4R6VEB : LocallyCompactSpace (spXOHD62UYF2VI) :=
  propLogicWZFWVUAVDWQS _ _ _ fact7WYZTZZPIAH3 factQYRRPR7UHC2P («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factSBTKOTPDZEUE : ¬(TopologyByExample.CoherentSpace (spXOHD62UYF2VI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factVNYAJGND3PRA : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem factHJMBS5KAF5LJ : ¬(SequentialSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h153 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h154 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicOPB6HJ3EFHA4 _ _ _ factVNYAJGND3PRA («conditional_rule.product-sequential-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact4KLOIM5M3HL7 : ¬(SequentialSpace (spXOHD62UYF2VI)) :=
  propLogicEORSNBC7IGRK _ _ _ factHJMBS5KAF5LJ («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact6LDPBQEH53CI : ¬(FrechetUrysohnSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  propLogicHSOW4744KAQM _ _ factHJMBS5KAF5LJ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factAZJLPR4XOAKZ : ¬(FrechetUrysohnSpace (spXOHD62UYF2VI)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6LDPBQEH53CI («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factNQTXWWFPNQLI : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
private theorem factHINXEOS2MYFW : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNQTXWWFPNQLI (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
private theorem factHSXXWUSJ7WKL : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicTEVUGE4BC52B _ _ _ factTRFS4PSNK5OC factHINXEOS2MYFW («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem factJYDIGXIAGAR4 : ¬(FirstCountableTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h167 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicAHLBXSEGHYIE _ _ factHSXXWUSJ7WKL («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact4F44ULGRGDU4 : ¬(FirstCountableTopology (spXOHD62UYF2VI)) :=
  propLogicEORSNBC7IGRK _ _ _ factJYDIGXIAGAR4 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factXBTHZGKA47CI : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
private theorem factHEMWJ52YLN37 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ factXBTHZGKA47CI («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem factG7R5KKOS4RDO : TopologyByExample.ScatteredSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogicIRMZMUXRMMDI _ _ _ factXBTHZGKA47CI factHEMWJ52YLN37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factQLOCQ6I3WDA2 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factG7R5KKOS4RDO factVT2VOVEA4UHB (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factZOA2SRZRIA5B : ¬(TopologyByExample.SequentiallyDiscreteSpace (spXOHD62UYF2VI)) :=
  propLogicEORSNBC7IGRK _ _ _ factQLOCQ6I3WDA2 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact5EG6BHBOUQGK : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZURRHSNF35KK : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h181 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h180 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogicNDFIW4KYMVYV (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact5EG6BHBOUQGK factHSXXWUSJ7WKL h181
  exact h180
private theorem fact33XHREVDMBLX : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h182 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  have _h183 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicOPB6HJ3EFHA4 _ _ _ factZURRHSNF35KK («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factGTPFHXMGC4IK : ¬(TopologyByExample.CountablyTightSpace (spXOHD62UYF2VI)) :=
  propLogicEORSNBC7IGRK _ _ _ fact33XHREVDMBLX («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factLZ43E6DH3QRH : ¬(T1Space (spE2ULBPPZCGII)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factE5HBWWTARFFE : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spE2ULBPPZCGII)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factWZUAH3WJ5XQL : ¬(TopologyByExample.KCSpace (spE2ULBPPZCGII)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factVKNIY36LJZKB : ¬(TopologyByExample.KCSquare (spE2ULBPPZCGII)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factJVI4UT55FFYP : ¬(T2Space (spE2ULBPPZCGII)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact47USWXUBPCQB : ¬(CompactSpace (spE2ULBPPZCGII)) :=
  propLogicEORSNBC7IGRK _ _ _ factJ4J5KBNPIA3G («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factC7NIEFZ5TXAF : CountablyCompactSpace (spE2ULBPPZCGII) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5BE3QQSJYVQQ factFBRTJFUGWGVU («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factXWOC4DWS45U3 : ¬(TopologyByExample.AnticompactSpace (spE2ULBPPZCGII)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factYUPR534QMEF3 : LocallyCompactSpace (spE2ULBPPZCGII) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBZMFL7VBRMKF factQYRRPR7UHC2P («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact2SYIIM7GHO6C : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
private theorem factRCR7TN7KAGII : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact2SYIIM7GHO6C (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
private theorem fact6ISFOM6UJPYQ : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factRCR7TN7KAGII (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
private theorem factBTKGR7VPDLO2 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
private theorem factGBQVSRHQAHIA : RegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicXNMFIWURJSDA _ _ _ _ factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem factJMO6A54OSSGO : RegularSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogicIRMZMUXRMMDI _ _ _ fact6ISFOM6UJPYQ factGBQVSRHQAHIA (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factABZ7R25XLY4J : TopologyByExample.CoherentSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogicOVQ5B3QYRHE2 _ _ factJMO6A54OSSGO (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factXBFB4EF6RGB2 : TopologyByExample.CoherentSpace (spE2ULBPPZCGII) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFH7UPCXXE4IB factABZ7R25XLY4J («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factEPY2QYWX3TUT : ¬(SequentialSpace (spE2ULBPPZCGII)) :=
  propLogicEORSNBC7IGRK _ _ _ factHJMBS5KAF5LJ («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factG2723YEFE27G : ¬(FrechetUrysohnSpace (spE2ULBPPZCGII)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6LDPBQEH53CI («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factOQGIF4WBEB6G : ¬(FirstCountableTopology (spE2ULBPPZCGII)) :=
  propLogicEORSNBC7IGRK _ _ _ factJYDIGXIAGAR4 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact4CUORJKUFNYL : ¬(TopologyByExample.SequentiallyDiscreteSpace (spE2ULBPPZCGII)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factZDZN63IZ4MUH : ¬(TopologyByExample.CountablyTightSpace (spE2ULBPPZCGII)) :=
  propLogicEORSNBC7IGRK _ _ _ fact33XHREVDMBLX («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact72ID4WPPAJRT : ¬(T1Space (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factZBVPQERJOJ4W : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factYH2SKQ6RTZTW : ¬(TopologyByExample.KCSpace (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factQ4XGV2I3BOS2 : ¬(TopologyByExample.KCSquare (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factLDP6YQQBHD57 : ¬(T2Space (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factDZPUIXOK3ZDS : CompactSpace (sp7TBDG4S3FLP2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factENO5UV6IIRBU Shared00.fact3BYZGSOEQPHH («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factURDWIYLSVJLR : CountablyCompactSpace (sp7TBDG4S3FLP2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLZ4QVRZFXXHZ Shared00.factG25TEKBQA6DZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factNGVDOAU7GKWH : ¬(TopologyByExample.AnticompactSpace (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3K2VOVEFKPXC («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factH65ARJERMULU : ¬(LocallyCompactSpace (sp7TBDG4S3FLP2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factI6ZUBV5OFMAV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factGLCD4LYXPPMG : ¬(TopologyByExample.CoherentSpace (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factZBJ3WHULG4WU : SequentialSpace (sp7TBDG4S3FLP2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5AAX7NDZRMMR Shared00.factMIQLCXVXCXCU («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factUBXC6K74A57A : FrechetUrysohnSpace (sp7TBDG4S3FLP2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6GYLFOLZOLHY Shared00.factFZYUR4D55NQC («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factQQSETXNNTGBR : ¬(FirstCountableTopology (sp7TBDG4S3FLP2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact53G775BMZWZO («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factFTP3JRDN4SEL : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7TBDG4S3FLP2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIISUDW4G635Y («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factRS3UR4SGQQUF : TopologyByExample.CountablyTightSpace (sp7TBDG4S3FLP2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRC7ERQAHPBDI Shared00.factVAM5EEI4ANUB («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factLFHL7EHJUBFB : T1Space (spMNAFUV37R3MV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQSXSVQL6BMAJ Shared00.factT27H2U5S2QYM («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factHDDKZEUZT4KT : TopologyByExample.UniqueSequentialLimitsSpace (spMNAFUV37R3MV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPRB4KIMGKBWB Shared00.factFQLI3P7SOETA («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factW2QXSK6N5HXU : ¬(TopologyByExample.KCSpace (spMNAFUV37R3MV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZZA6VJ7TL4ID («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factHUHRPPTXP74T : ¬(TopologyByExample.KCSquare (spMNAFUV37R3MV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUTW3XGP3ZZDZ («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factXYHL277PBVEF : ¬(T2Space (spMNAFUV37R3MV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7JDXZC3OIBBZ («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem fact4RSHXX4YFKEM : ¬(CompactSpace (spMNAFUV37R3MV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factSJO36ZTXGHWL : CountablyCompactSpace (spMNAFUV37R3MV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXUETBPPR5ZK4 Shared00.fact5AA23YSIM3WA («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factY2MHBIUIZVF3 : ¬(TopologyByExample.AnticompactSpace (spMNAFUV37R3MV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factO2I25OERMAPY («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factIP47D326NSMU : ¬(LocallyCompactSpace (spMNAFUV37R3MV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factGHU7QZMBMHPV : TopologyByExample.CoherentSpace (spMNAFUV37R3MV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4XLDXFVAOWJZ Shared00.factDRYAHW3W2IH7 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem fact3WAFMBVNO4G3 : ¬(SequentialSpace (spMNAFUV37R3MV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem fact26DEJQB7GKYU : ¬(FrechetUrysohnSpace (spMNAFUV37R3MV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem fact2KBRDHCEOMNW : ¬(FirstCountableTopology (spMNAFUV37R3MV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem factTMGON7BWUPXL : ¬(TopologyByExample.SequentiallyDiscreteSpace (spMNAFUV37R3MV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWK2FGM4PTPYF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem fact32LWA2LKRXK7 : ¬(TopologyByExample.CountablyTightSpace (spMNAFUV37R3MV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (spDAHULSWO35S3)))
private theorem fact7VRFFLOVIOTH : T1Space (spWJM2TN3FPLO7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factU54EA26I3X4O Shared00.factT27H2U5S2QYM («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factOLS2FCSVS2JT : TopologyByExample.UniqueSequentialLimitsSpace (spWJM2TN3FPLO7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSPENSDOJV2B5 Shared00.factFQLI3P7SOETA («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factWOU27ZCMYCBN : ¬(TopologyByExample.KCSpace (spWJM2TN3FPLO7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZZA6VJ7TL4ID («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factENVCXN6M7G6O : ¬(TopologyByExample.KCSquare (spWJM2TN3FPLO7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUTW3XGP3ZZDZ («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factEUQLLMVVFHK4 : ¬(T2Space (spWJM2TN3FPLO7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7JDXZC3OIBBZ («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factXA4WANWGW7IX : ¬(CompactSpace (spWJM2TN3FPLO7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factXTLY6ELKMSFY : CountablyCompactSpace (spWJM2TN3FPLO7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factV57I7D3BVCGR Shared00.fact5AA23YSIM3WA («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factXMET2X2PURX3 : ¬(TopologyByExample.AnticompactSpace (spWJM2TN3FPLO7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factAIFIQNAC3BXP («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factQH3MBVRHZXXZ : ¬(LocallyCompactSpace (spWJM2TN3FPLO7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHWRK3F4QSMKT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factIS4XIJNW3DSY : TopologyByExample.CoherentSpace (spWJM2TN3FPLO7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYEZA6BJT2KIO Shared00.factDRYAHW3W2IH7 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factBHI6E4N35XBD : ¬(SequentialSpace (spWJM2TN3FPLO7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUFNCET4A3VTI («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem fact2HCMSU2UPRAW : ¬(FrechetUrysohnSpace (spWJM2TN3FPLO7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDGELAEDQBNEJ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem fact5QZVH3ML63V2 : ¬(FirstCountableTopology (spWJM2TN3FPLO7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYODMIJ62T6OV («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factK6IWZXPZVEZX : ¬(TopologyByExample.SequentiallyDiscreteSpace (spWJM2TN3FPLO7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factK52QPTC5R7HZ : TopologyByExample.CountablyTightSpace (spWJM2TN3FPLO7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFUCKOBNC3I65 Shared00.factQ5HQWZMTMN4I («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (spDAHULSWO35S3)))
private theorem factA32ZE4A4EAQ6 : T1Space (spRGZCU53Z6QTF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factU54EA26I3X4O Shared00.factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factIE5RTD74KZ3Z : TopologyByExample.UniqueSequentialLimitsSpace (spRGZCU53Z6QTF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSPENSDOJV2B5 Shared00.factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGVAA3VEUYCVZ : ¬(TopologyByExample.KCSpace (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factEDXHKHZFE6TS : ¬(TopologyByExample.KCSquare (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factP6AWQRYSL2PL : ¬(T2Space (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact42GDWL43QGFQ : ¬(CompactSpace (spRGZCU53Z6QTF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factDQOGHDLABDMF : CountablyCompactSpace (spRGZCU53Z6QTF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factV57I7D3BVCGR Shared00.factTYHCER237IRE («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factN4SEPKOACKEX : ¬(TopologyByExample.AnticompactSpace (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3Y4BAF4BSLW5 : LocallyCompactSpace (spRGZCU53Z6QTF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAMM3WOYIQXUO Shared00.factUE36E6TTKEI2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGPPYGRNB26QK : ¬(TopologyByExample.CoherentSpace (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5HQEH66FVLKC : ¬(SequentialSpace (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factDN75UKMVICNK : ¬(FrechetUrysohnSpace (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factLWICZUL2VEKO : ¬(FirstCountableTopology (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factRNLEPHCNOF4A : ¬(TopologyByExample.SequentiallyDiscreteSpace (spRGZCU53Z6QTF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factIN6L4GKTWYSE : ¬(TopologyByExample.CountablyTightSpace (spRGZCU53Z6QTF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factS6CJG5MB5ZAZ : T1Space (spPOWNBHWCHEGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5UDOMEBJFFOX Shared00.factOHPPNJCKJJY3 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factNBEXOBASZS7G : TopologyByExample.UniqueSequentialLimitsSpace (spPOWNBHWCHEGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGTVV37GQAMCQ Shared00.fact64AZ5WRI2RQJ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factN7OVN6QQGL4H : TopologyByExample.KCSpace (spPOWNBHWCHEGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNYC6LDMMTHTG Shared00.factLNVMMNJCPAWS («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factIWK3Y4OS3O2T : ¬(TopologyByExample.KCSquare (spPOWNBHWCHEGG)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIBBGONEQIV7D («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factNBTPSU36MZAF : ¬(T2Space (spPOWNBHWCHEGG)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRPHTBQANZUE3 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factYNU26LBFZYQM : ¬(CompactSpace (spPOWNBHWCHEGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC54DPOPSIUFB («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factPZU76NOP4DD6 : ¬(CountablyCompactSpace (spPOWNBHWCHEGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factR3YLJKEACUF4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factBFBLMEM4GX42 : ¬(TopologyByExample.AnticompactSpace (spPOWNBHWCHEGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7GCEYIN6USUV («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factYF53WA2MCIRL : ¬(LocallyCompactSpace (spPOWNBHWCHEGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPN2JQP4X3SSG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factAPONYXV5LUU3 : TopologyByExample.CoherentSpace (spPOWNBHWCHEGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUB7UDRTKQ56F Shared00.factVXNXKYLLHBUO («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factGECKGN2LD37H : SequentialSpace (spPOWNBHWCHEGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factA43L2DEH6S6S Shared00.factMIQLCXVXCXCU («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factEPC36D3V7SCS : ¬(FrechetUrysohnSpace (spPOWNBHWCHEGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPPQV5AFJG2FN («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factT6XIEEPMBDEX : ¬(FirstCountableTopology (spPOWNBHWCHEGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHAJ6EUHASKRY («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factEN2QW2MZZJD2 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spPOWNBHWCHEGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC2OUB45TNQ5G («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factU3VL7VAH4VE3 : TopologyByExample.CountablyTightSpace (spPOWNBHWCHEGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2ZWANFCUBX4H Shared00.factVAM5EEI4ANUB («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factMTFHF2PI4HIE : T1Space (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factU54EA26I3X4O Shared00.factOHPPNJCKJJY3 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factI7DCTD6TQ3R3 : T1Space (spLAN5GOZZXLFL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7GPQMHMZ2FWU factMTFHF2PI4HIE («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factHBLSQVZOSS5H : TopologyByExample.UniqueSequentialLimitsSpace (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSPENSDOJV2B5 Shared00.fact64AZ5WRI2RQJ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factWF73TVMKQRYP : TopologyByExample.UniqueSequentialLimitsSpace (spLAN5GOZZXLFL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2IYCFLSKQY3X factHBLSQVZOSS5H («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factK4YEM5MYHLAO : TopologyByExample.KCSpace (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6L4W33OSCQNR Shared00.factLNVMMNJCPAWS («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factGADQGHZ2AZDU : TopologyByExample.KCSpace (spLAN5GOZZXLFL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKUKCSCERBFJS factK4YEM5MYHLAO («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factLJ3ZGJBP43BT : ¬(TopologyByExample.KCSquare (sp45O4KXAYKGZJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIBBGONEQIV7D («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factDLYE6KTYLANX : ¬(TopologyByExample.KCSquare (spLAN5GOZZXLFL)) :=
  propLogicEORSNBC7IGRK _ _ _ factLJ3ZGJBP43BT («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factYU3ANTI6OBXY : ¬(T2Space (sp45O4KXAYKGZJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRPHTBQANZUE3 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factEOT2UMGLVJCP : ¬(T2Space (spLAN5GOZZXLFL)) :=
  propLogicEORSNBC7IGRK _ _ _ factYU3ANTI6OBXY («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factJSNPIBDKXTK4 : ¬(CompactSpace (sp45O4KXAYKGZJ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factVACSTF7ICAHQ : ¬(CompactSpace (spLAN5GOZZXLFL)) :=
  propLogicEORSNBC7IGRK _ _ _ factJSNPIBDKXTK4 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factUSGJCIZF7MUA : CountablyCompactSpace (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factV57I7D3BVCGR Shared00.factG25TEKBQA6DZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factNC4DIH6RRTBL : CountablyCompactSpace (spLAN5GOZZXLFL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7MVMRALPLNRM factUSGJCIZF7MUA («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factWSLICU7JOSLY : ¬(TopologyByExample.AnticompactSpace (spLAN5GOZZXLFL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factBP4BD2Z7RFSP : ¬(LocallyCompactSpace (sp45O4KXAYKGZJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factI6ZUBV5OFMAV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factJTYYCQSP5RDJ : ¬(LocallyCompactSpace (spLAN5GOZZXLFL)) :=
  propLogicEORSNBC7IGRK _ _ _ factBP4BD2Z7RFSP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factBVJ4DER2TMHT : TopologyByExample.CoherentSpace (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYEZA6BJT2KIO Shared00.factVXNXKYLLHBUO («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factMKYAGGZVEUN5 : TopologyByExample.CoherentSpace (spLAN5GOZZXLFL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQWKCPFDIPXQP factBVJ4DER2TMHT («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem fact4TQTHPU73NOK : SequentialSpace (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYFQYRULYNLNE Shared00.factMIQLCXVXCXCU («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factOQDKD2L6LF5W : SequentialSpace (spLAN5GOZZXLFL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVLPGSHHQMWD3 fact4TQTHPU73NOK («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factWDPJHQCZZN5O : ¬(FrechetUrysohnSpace (spLAN5GOZZXLFL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factFVHZO7NVOMW7 : ¬(FirstCountableTopology (spLAN5GOZZXLFL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factHQOHKUUPHKKV : ¬(TopologyByExample.SequentiallyDiscreteSpace (spLAN5GOZZXLFL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factOA5VHYZ2VUDY : TopologyByExample.CountablyTightSpace (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFUCKOBNC3I65 Shared00.factVAM5EEI4ANUB («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factKXKKHLT7IYYW : TopologyByExample.CountablyTightSpace (spLAN5GOZZXLFL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTEJQOTZ3D6ZQ factOA5VHYZ2VUDY («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp45O4KXAYKGZJ)))
private theorem factWDICEXO75GJF : ¬(TopologyByExample.AnticompactSpace (sp45O4KXAYKGZJ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAIFIQNAC3BXP («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factRBYJGQC2YZJY : FrechetUrysohnSpace (sp45O4KXAYKGZJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOFX6BM46PN5P Shared00.factFZYUR4D55NQC («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factZNXO7A4W4RRT : ¬(FirstCountableTopology (sp45O4KXAYKGZJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact53G775BMZWZO («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factLKQEZJ4OQPOQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp45O4KXAYKGZJ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
-- 000000000010001: sum(arens-space, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factYI63UGEJP34M, factHSUD5MLLXIBC, fact36P4PJQ7GNPX, factUJHTMUXEDRBV, factK5QMJCNTPSKH, factBCX65WPVHC4T, factKOVADRRIQH4D, factGMRIWWRXW3R5, factNZTKQBXYBM45, factL2J4IW42U756, factAYJVQ7Z3JTCZ, factYXTYJRRJN25B, factCG7QWR7Y3H3V, factX6IOMY2LEDEY, fact6G7DLX7BO62I⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (17408 : Nat).testBit i.val) :=
  Core.mk_realises 17408 (dec_false factYI63UGEJP34M) (dec_false factHSUD5MLLXIBC) (dec_false fact36P4PJQ7GNPX) (dec_false factUJHTMUXEDRBV) (dec_false factK5QMJCNTPSKH) (dec_false factBCX65WPVHC4T) (dec_false factKOVADRRIQH4D) (dec_false factGMRIWWRXW3R5) (dec_false factNZTKQBXYBM45) (dec_false factL2J4IW42U756) (dec_true factAYJVQ7Z3JTCZ) (dec_false factYXTYJRRJN25B) (dec_false factCG7QWR7Y3H3V) (dec_false factX6IOMY2LEDEY) (dec_true fact6G7DLX7BO62I)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17408 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises2⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 17408 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factYI63UGEJP34M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factHSUD5MLLXIBC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact36P4PJQ7GNPX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factUJHTMUXEDRBV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factK5QMJCNTPSKH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factBCX65WPVHC4T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factKOVADRRIQH4D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGMRIWWRXW3R5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factNZTKQBXYBM45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factL2J4IW42U756)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factAYJVQ7Z3JTCZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factYXTYJRRJN25B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factCG7QWR7Y3H3V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factX6IOMY2LEDEY)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact6G7DLX7BO62I))
-- 000000100000000: sum(novak-space, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨factKSOBRNTBAG5U, factMKMTEY2YUFTT, factZ7Q2I24EY6B3, factWHQLOZZPT7NQ, fact3DZ5BM7MBEGV, factYLJYJK3TMBS6, fact5TXSHM6ZQMPP, fact2SQ7IMUX64SA, factPREVX5WG2QSA, factAYP2YLAKEYN7, factUYRBKUJY37TE, factCHZ36IVJZ7BZ, factXVPULY4DCVHU, factMWI6OSAPWSFM, factCOW2S325LKWM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (64 : Nat).testBit i.val) :=
  Core.mk_realises 64 (dec_false factKSOBRNTBAG5U) (dec_false factMKMTEY2YUFTT) (dec_false factZ7Q2I24EY6B3) (dec_false factWHQLOZZPT7NQ) (dec_false fact3DZ5BM7MBEGV) (dec_false factYLJYJK3TMBS6) (dec_true fact5TXSHM6ZQMPP) (dec_false fact2SQ7IMUX64SA) (dec_false factPREVX5WG2QSA) (dec_false factAYP2YLAKEYN7) (dec_false factUYRBKUJY37TE) (dec_false factCHZ36IVJZ7BZ) (dec_false factXVPULY4DCVHU) (dec_false factMWI6OSAPWSFM) (dec_false factCOW2S325LKWM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (64 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises23⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 64 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factKSOBRNTBAG5U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factMKMTEY2YUFTT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factZ7Q2I24EY6B3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factWHQLOZZPT7NQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact3DZ5BM7MBEGV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factYLJYJK3TMBS6)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact5TXSHM6ZQMPP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact2SQ7IMUX64SA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factPREVX5WG2QSA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factAYP2YLAKEYN7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factUYRBKUJY37TE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factCHZ36IVJZ7BZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factXVPULY4DCVHU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factMWI6OSAPWSFM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factCOW2S325LKWM))
-- 000000100100000: sum(either-or, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact3755QBX2EZ4H, fact42KD4WB7DYVW, factVD2WDGMIKP74, factO5ZWITYL3GQ5, factSRES6RPXQ7EY, factPNACTG5RGL56, factSODDROG2PJBQ, fact3NC2SNTRLDHZ, factUWTUY3X34BOQ, factMAOVNZZ5KPIL, factU3BKVMADUITV, factRJMJLIRHQSC6, factC7STW4WKVJNT, factMOW6FMW3FTPZ, factRBV5F7QG7JPT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (576 : Nat).testBit i.val) :=
  Core.mk_realises 576 (dec_false fact3755QBX2EZ4H) (dec_false fact42KD4WB7DYVW) (dec_false factVD2WDGMIKP74) (dec_false factO5ZWITYL3GQ5) (dec_false factSRES6RPXQ7EY) (dec_false factPNACTG5RGL56) (dec_true factSODDROG2PJBQ) (dec_false fact3NC2SNTRLDHZ) (dec_false factUWTUY3X34BOQ) (dec_true factMAOVNZZ5KPIL) (dec_false factU3BKVMADUITV) (dec_false factRJMJLIRHQSC6) (dec_false factC7STW4WKVJNT) (dec_false factMOW6FMW3FTPZ) (dec_false factRBV5F7QG7JPT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (576 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises28⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 576 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact3755QBX2EZ4H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact42KD4WB7DYVW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factVD2WDGMIKP74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factO5ZWITYL3GQ5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factSRES6RPXQ7EY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factPNACTG5RGL56)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factSODDROG2PJBQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact3NC2SNTRLDHZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factUWTUY3X34BOQ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factMAOVNZZ5KPIL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factU3BKVMADUITV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factRJMJLIRHQSC6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factC7STW4WKVJNT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factMOW6FMW3FTPZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factRBV5F7QG7JPT))
-- 000000101000000: sum(poset-two-zeros, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨factT7LKCJRWBFHF, factZE5RX3C2NRJD, factPSZUCEIPZ7BR, factF2SEDBGVL6GQ, factRF23B3SCM2S4, factGLIKYKHXYZU3, factK6GGZFCZD7SH, factKHXGVNWP4SBP, fact543L7C4R6VEB, factSBTKOTPDZEUE, fact4KLOIM5M3HL7, factAZJLPR4XOAKZ, fact4F44ULGRGDU4, factZOA2SRZRIA5B, factGTPFHXMGC4IK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (320 : Nat).testBit i.val) :=
  Core.mk_realises 320 (dec_false factT7LKCJRWBFHF) (dec_false factZE5RX3C2NRJD) (dec_false factPSZUCEIPZ7BR) (dec_false factF2SEDBGVL6GQ) (dec_false factRF23B3SCM2S4) (dec_false factGLIKYKHXYZU3) (dec_true factK6GGZFCZD7SH) (dec_false factKHXGVNWP4SBP) (dec_true fact543L7C4R6VEB) (dec_false factSBTKOTPDZEUE) (dec_false fact4KLOIM5M3HL7) (dec_false factAZJLPR4XOAKZ) (dec_false fact4F44ULGRGDU4) (dec_false factZOA2SRZRIA5B) (dec_false factGTPFHXMGC4IK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (320 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises33⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factT7LKCJRWBFHF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factZE5RX3C2NRJD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factPSZUCEIPZ7BR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factF2SEDBGVL6GQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factRF23B3SCM2S4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factGLIKYKHXYZU3)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factK6GGZFCZD7SH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factKHXGVNWP4SBP)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact543L7C4R6VEB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factSBTKOTPDZEUE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact4KLOIM5M3HL7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factAZJLPR4XOAKZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact4F44ULGRGDU4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factZOA2SRZRIA5B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factGTPFHXMGC4IK))
-- 000000101100000: sum(either-or, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨factLZ43E6DH3QRH, factE5HBWWTARFFE, factWZUAH3WJ5XQL, factVKNIY36LJZKB, factJVI4UT55FFYP, fact47USWXUBPCQB, factC7NIEFZ5TXAF, factXWOC4DWS45U3, factYUPR534QMEF3, factXBFB4EF6RGB2, factEPY2QYWX3TUT, factG2723YEFE27G, factOQGIF4WBEB6G, fact4CUORJKUFNYL, factZDZN63IZ4MUH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (832 : Nat).testBit i.val) :=
  Core.mk_realises 832 (dec_false factLZ43E6DH3QRH) (dec_false factE5HBWWTARFFE) (dec_false factWZUAH3WJ5XQL) (dec_false factVKNIY36LJZKB) (dec_false factJVI4UT55FFYP) (dec_false fact47USWXUBPCQB) (dec_true factC7NIEFZ5TXAF) (dec_false factXWOC4DWS45U3) (dec_true factYUPR534QMEF3) (dec_true factXBFB4EF6RGB2) (dec_false factEPY2QYWX3TUT) (dec_false factG2723YEFE27G) (dec_false factOQGIF4WBEB6G) (dec_false fact4CUORJKUFNYL) (dec_false factZDZN63IZ4MUH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (832 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises38⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 832 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factLZ43E6DH3QRH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factE5HBWWTARFFE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factWZUAH3WJ5XQL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factVKNIY36LJZKB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factJVI4UT55FFYP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact47USWXUBPCQB)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factC7NIEFZ5TXAF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXWOC4DWS45U3)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factYUPR534QMEF3)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factXBFB4EF6RGB2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factEPY2QYWX3TUT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factG2723YEFE27G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factOQGIF4WBEB6G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact4CUORJKUFNYL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factZDZN63IZ4MUH))
-- 000001100011001: sum(poset-two-zeros, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact72ID4WPPAJRT, factZBVPQERJOJ4W, factYH2SKQ6RTZTW, factQ4XGV2I3BOS2, factLDP6YQQBHD57, factDZPUIXOK3ZDS, factURDWIYLSVJLR, factNGVDOAU7GKWH, factH65ARJERMULU, factGLCD4LYXPPMG, factZBJ3WHULG4WU, factUBXC6K74A57A, factQQSETXNNTGBR, factFTP3JRDN4SEL, factRS3UR4SGQQUF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (19552 : Nat).testBit i.val) :=
  Core.mk_realises 19552 (dec_false fact72ID4WPPAJRT) (dec_false factZBVPQERJOJ4W) (dec_false factYH2SKQ6RTZTW) (dec_false factQ4XGV2I3BOS2) (dec_false factLDP6YQQBHD57) (dec_true factDZPUIXOK3ZDS) (dec_true factURDWIYLSVJLR) (dec_false factNGVDOAU7GKWH) (dec_false factH65ARJERMULU) (dec_false factGLCD4LYXPPMG) (dec_true factZBJ3WHULG4WU) (dec_true factUBXC6K74A57A) (dec_false factQQSETXNNTGBR) (dec_false factFTP3JRDN4SEL) (dec_true factRS3UR4SGQQUF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19552 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises48⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 19552 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact72ID4WPPAJRT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factZBVPQERJOJ4W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factYH2SKQ6RTZTW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factQ4XGV2I3BOS2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factLDP6YQQBHD57)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factDZPUIXOK3ZDS)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factURDWIYLSVJLR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factNGVDOAU7GKWH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factH65ARJERMULU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factGLCD4LYXPPMG)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factZBJ3WHULG4WU)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factUBXC6K74A57A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQQSETXNNTGBR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factFTP3JRDN4SEL)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factRS3UR4SGQQUF))
-- 110000100100000: sum(novak-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨factLFHL7EHJUBFB, factHDDKZEUZT4KT, factW2QXSK6N5HXU, factHUHRPPTXP74T, factXYHL277PBVEF, fact4RSHXX4YFKEM, factSJO36ZTXGHWL, factY2MHBIUIZVF3, factIP47D326NSMU, factGHU7QZMBMHPV, fact3WAFMBVNO4G3, fact26DEJQB7GKYU, fact2KBRDHCEOMNW, factTMGON7BWUPXL, fact32LWA2LKRXK7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (579 : Nat).testBit i.val) :=
  Core.mk_realises 579 (dec_true factLFHL7EHJUBFB) (dec_true factHDDKZEUZT4KT) (dec_false factW2QXSK6N5HXU) (dec_false factHUHRPPTXP74T) (dec_false factXYHL277PBVEF) (dec_false fact4RSHXX4YFKEM) (dec_true factSJO36ZTXGHWL) (dec_false factY2MHBIUIZVF3) (dec_false factIP47D326NSMU) (dec_true factGHU7QZMBMHPV) (dec_false fact3WAFMBVNO4G3) (dec_false fact26DEJQB7GKYU) (dec_false fact2KBRDHCEOMNW) (dec_false factTMGON7BWUPXL) (dec_false fact32LWA2LKRXK7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (579 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises139⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 579 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factLFHL7EHJUBFB)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHDDKZEUZT4KT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factW2QXSK6N5HXU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factHUHRPPTXP74T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factXYHL277PBVEF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact4RSHXX4YFKEM)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factSJO36ZTXGHWL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factY2MHBIUIZVF3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factIP47D326NSMU)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factGHU7QZMBMHPV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact3WAFMBVNO4G3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact26DEJQB7GKYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact2KBRDHCEOMNW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factTMGON7BWUPXL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact32LWA2LKRXK7))
-- 110000100100001: sum(long-ray, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (T1Space ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact7VRFFLOVIOTH, factOLS2FCSVS2JT, factWOU27ZCMYCBN, factENVCXN6M7G6O, factEUQLLMVVFHK4, factXA4WANWGW7IX, factXTLY6ELKMSFY, factXMET2X2PURX3, factQH3MBVRHZXXZ, factIS4XIJNW3DSY, factBHI6E4N35XBD, fact2HCMSU2UPRAW, fact5QZVH3ML63V2, factK6IWZXPZVEZX, factK52QPTC5R7HZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16963 : Nat).testBit i.val) :=
  Core.mk_realises 16963 (dec_true fact7VRFFLOVIOTH) (dec_true factOLS2FCSVS2JT) (dec_false factWOU27ZCMYCBN) (dec_false factENVCXN6M7G6O) (dec_false factEUQLLMVVFHK4) (dec_false factXA4WANWGW7IX) (dec_true factXTLY6ELKMSFY) (dec_false factXMET2X2PURX3) (dec_false factQH3MBVRHZXXZ) (dec_true factIS4XIJNW3DSY) (dec_false factBHI6E4N35XBD) (dec_false fact2HCMSU2UPRAW) (dec_false fact5QZVH3ML63V2) (dec_false factK6IWZXPZVEZX) (dec_true factK52QPTC5R7HZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16963 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises140⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16963 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact7VRFFLOVIOTH)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factOLS2FCSVS2JT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factWOU27ZCMYCBN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factENVCXN6M7G6O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factEUQLLMVVFHK4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factXA4WANWGW7IX)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factXTLY6ELKMSFY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXMET2X2PURX3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factQH3MBVRHZXXZ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factIS4XIJNW3DSY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factBHI6E4N35XBD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact2HCMSU2UPRAW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact5QZVH3ML63V2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factK6IWZXPZVEZX)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factK52QPTC5R7HZ))
-- 110000101000000: sum(long-ray, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factA32ZE4A4EAQ6, factIE5RTD74KZ3Z, factGVAA3VEUYCVZ, factEDXHKHZFE6TS, factP6AWQRYSL2PL, fact42GDWL43QGFQ, factDQOGHDLABDMF, factN4SEPKOACKEX, fact3Y4BAF4BSLW5, factGPPYGRNB26QK, fact5HQEH66FVLKC, factDN75UKMVICNK, factLWICZUL2VEKO, factRNLEPHCNOF4A, factIN6L4GKTWYSE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (323 : Nat).testBit i.val) :=
  Core.mk_realises 323 (dec_true factA32ZE4A4EAQ6) (dec_true factIE5RTD74KZ3Z) (dec_false factGVAA3VEUYCVZ) (dec_false factEDXHKHZFE6TS) (dec_false factP6AWQRYSL2PL) (dec_false fact42GDWL43QGFQ) (dec_true factDQOGHDLABDMF) (dec_false factN4SEPKOACKEX) (dec_true fact3Y4BAF4BSLW5) (dec_false factGPPYGRNB26QK) (dec_false fact5HQEH66FVLKC) (dec_false factDN75UKMVICNK) (dec_false factLWICZUL2VEKO) (dec_false factRNLEPHCNOF4A) (dec_false factIN6L4GKTWYSE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (323 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises142⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 323 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factA32ZE4A4EAQ6)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factIE5RTD74KZ3Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factGVAA3VEUYCVZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factEDXHKHZFE6TS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factP6AWQRYSL2PL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact42GDWL43QGFQ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factDQOGHDLABDMF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factN4SEPKOACKEX)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact3Y4BAF4BSLW5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factGPPYGRNB26QK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact5HQEH66FVLKC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factDN75UKMVICNK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factLWICZUL2VEKO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factRNLEPHCNOF4A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factIN6L4GKTWYSE))
-- 110001100100001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (CountablyCompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared00.factT27H2U5S2QYM, Shared00.factFQLI3P7SOETA, Shared00.factZZA6VJ7TL4ID, Shared00.factUTW3XGP3ZZDZ, Shared00.fact7JDXZC3OIBBZ, Shared00.factJK3OWAST366I, Shared00.fact5AA23YSIM3WA, Shared00.factO2I25OERMAPY, Shared00.factHWRK3F4QSMKT, Shared00.factDRYAHW3W2IH7, Shared00.factUFNCET4A3VTI, Shared00.factDGELAEDQBNEJ, Shared00.factYODMIJ62T6OV, Shared00.factWK2FGM4PTPYF, Shared00.factQ5HQWZMTMN4I⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (16995 : Nat).testBit i.val) :=
  Core.mk_realises 16995 (dec_true Shared00.factT27H2U5S2QYM) (dec_true Shared00.factFQLI3P7SOETA) (dec_false Shared00.factZZA6VJ7TL4ID) (dec_false Shared00.factUTW3XGP3ZZDZ) (dec_false Shared00.fact7JDXZC3OIBBZ) (dec_true Shared00.factJK3OWAST366I) (dec_true Shared00.fact5AA23YSIM3WA) (dec_false Shared00.factO2I25OERMAPY) (dec_false Shared00.factHWRK3F4QSMKT) (dec_true Shared00.factDRYAHW3W2IH7) (dec_false Shared00.factUFNCET4A3VTI) (dec_false Shared00.factDGELAEDQBNEJ) (dec_false Shared00.factYODMIJ62T6OV) (dec_false Shared00.factWK2FGM4PTPYF) (dec_true Shared00.factQ5HQWZMTMN4I)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16995 : Nat).testBit i.val) := by
  first
  | exact ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, realises150⟩
  | let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.ArensFort)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (OnePoint TopologyByExample.ArensFort), inferInstance, ?_⟩
    exact Core.mk_realises 16995 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factT27H2U5S2QYM)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factFQLI3P7SOETA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.factZZA6VJ7TL4ID)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.factUTW3XGP3ZZDZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.fact7JDXZC3OIBBZ)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factJK3OWAST366I)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact5AA23YSIM3WA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factO2I25OERMAPY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factHWRK3F4QSMKT)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.factDRYAHW3W2IH7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.factUFNCET4A3VTI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.factDGELAEDQBNEJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.factYODMIJ62T6OV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.factWK2FGM4PTPYF)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.factQ5HQWZMTMN4I))
-- 111000000110001: sum(arens-space, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨factS6CJG5MB5ZAZ, factNBEXOBASZS7G, factN7OVN6QQGL4H, factIWK3Y4OS3O2T, factNBTPSU36MZAF, factYNU26LBFZYQM, factPZU76NOP4DD6, factBFBLMEM4GX42, factYF53WA2MCIRL, factAPONYXV5LUU3, factGECKGN2LD37H, factEPC36D3V7SCS, factT6XIEEPMBDEX, factEN2QW2MZZJD2, factU3VL7VAH4VE3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (17927 : Nat).testBit i.val) :=
  Core.mk_realises 17927 (dec_true factS6CJG5MB5ZAZ) (dec_true factNBEXOBASZS7G) (dec_true factN7OVN6QQGL4H) (dec_false factIWK3Y4OS3O2T) (dec_false factNBTPSU36MZAF) (dec_false factYNU26LBFZYQM) (dec_false factPZU76NOP4DD6) (dec_false factBFBLMEM4GX42) (dec_false factYF53WA2MCIRL) (dec_true factAPONYXV5LUU3) (dec_true factGECKGN2LD37H) (dec_false factEPC36D3V7SCS) (dec_false factT6XIEEPMBDEX) (dec_false factEN2QW2MZZJD2) (dec_true factU3VL7VAH4VE3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17927 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises159⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 17927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factS6CJG5MB5ZAZ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factNBEXOBASZS7G)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factN7OVN6QQGL4H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factIWK3Y4OS3O2T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factNBTPSU36MZAF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factYNU26LBFZYQM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factPZU76NOP4DD6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factBFBLMEM4GX42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factYF53WA2MCIRL)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factAPONYXV5LUU3)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factGECKGN2LD37H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factEPC36D3V7SCS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factT6XIEEPMBDEX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factEN2QW2MZZJD2)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factU3VL7VAH4VE3))
-- 111000100110001: sum(franklin-compact, sum(long-ray, van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨factI7DCTD6TQ3R3, factWF73TVMKQRYP, factGADQGHZ2AZDU, factDLYE6KTYLANX, factEOT2UMGLVJCP, factVACSTF7ICAHQ, factNC4DIH6RRTBL, factWSLICU7JOSLY, factJTYYCQSP5RDJ, factMKYAGGZVEUN5, factOQDKD2L6LF5W, factWDPJHQCZZN5O, factFVHZO7NVOMW7, factHQOHKUUPHKKV, factKXKKHLT7IYYW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (17991 : Nat).testBit i.val) :=
  Core.mk_realises 17991 (dec_true factI7DCTD6TQ3R3) (dec_true factWF73TVMKQRYP) (dec_true factGADQGHZ2AZDU) (dec_false factDLYE6KTYLANX) (dec_false factEOT2UMGLVJCP) (dec_false factVACSTF7ICAHQ) (dec_true factNC4DIH6RRTBL) (dec_false factWSLICU7JOSLY) (dec_false factJTYYCQSP5RDJ) (dec_true factMKYAGGZVEUN5) (dec_true factOQDKD2L6LF5W) (dec_false factWDPJHQCZZN5O) (dec_false factFVHZO7NVOMW7) (dec_false factHQOHKUUPHKKV) (dec_true factKXKKHLT7IYYW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17991 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, realises164⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, ?_⟩
    exact Core.mk_realises 17991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factI7DCTD6TQ3R3)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factWF73TVMKQRYP)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factGADQGHZ2AZDU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factDLYE6KTYLANX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factEOT2UMGLVJCP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factVACSTF7ICAHQ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factNC4DIH6RRTBL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factWSLICU7JOSLY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factJTYYCQSP5RDJ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factMKYAGGZVEUN5)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factOQDKD2L6LF5W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factWDPJHQCZZN5O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factFVHZO7NVOMW7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factHQOHKUUPHKKV)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factKXKKHLT7IYYW))
-- 111000100111001: sum(long-ray, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨factMTFHF2PI4HIE, factHBLSQVZOSS5H, factK4YEM5MYHLAO, factLJ3ZGJBP43BT, factYU3ANTI6OBXY, factJSNPIBDKXTK4, factUSGJCIZF7MUA, factWDICEXO75GJF, factBP4BD2Z7RFSP, factBVJ4DER2TMHT, fact4TQTHPU73NOK, factRBYJGQC2YZJY, factZNXO7A4W4RRT, factLKQEZJ4OQPOQ, factOA5VHYZ2VUDY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (20039 : Nat).testBit i.val) :=
  Core.mk_realises 20039 (dec_true factMTFHF2PI4HIE) (dec_true factHBLSQVZOSS5H) (dec_true factK4YEM5MYHLAO) (dec_false factLJ3ZGJBP43BT) (dec_false factYU3ANTI6OBXY) (dec_false factJSNPIBDKXTK4) (dec_true factUSGJCIZF7MUA) (dec_false factWDICEXO75GJF) (dec_false factBP4BD2Z7RFSP) (dec_true factBVJ4DER2TMHT) (dec_true fact4TQTHPU73NOK) (dec_true factRBYJGQC2YZJY) (dec_false factZNXO7A4W4RRT) (dec_false factLKQEZJ4OQPOQ) (dec_true factOA5VHYZ2VUDY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20039 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises165⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 20039 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factMTFHF2PI4HIE)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHBLSQVZOSS5H)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factK4YEM5MYHLAO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factLJ3ZGJBP43BT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factYU3ANTI6OBXY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factJSNPIBDKXTK4)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factUSGJCIZF7MUA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factWDICEXO75GJF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factBP4BD2Z7RFSP)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factBVJ4DER2TMHT)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact4TQTHPU73NOK)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factRBYJGQC2YZJY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factZNXO7A4W4RRT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factLKQEZJ4OQPOQ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factOA5VHYZ2VUDY))
-- 111110000110001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSquare TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (SequentialSpace TopologyByExample.ArensSpace) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ArensSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) := ⟨Shared00.fact5UDOMEBJFFOX, Shared00.factGTVV37GQAMCQ, Shared00.factNYC6LDMMTHTG, Shared00.factGLNSDCBCZMHO, Shared00.factWZPT7ABBVRFB, Shared00.factC54DPOPSIUFB, Shared00.factR3YLJKEACUF4, Shared00.fact7GCEYIN6USUV, Shared00.factPN2JQP4X3SSG, Shared00.factUB7UDRTKQ56F, Shared00.factA43L2DEH6S6S, Shared00.factPPQV5AFJG2FN, Shared00.factHAJ6EUHASKRY, Shared00.factC2OUB45TNQ5G, Shared00.fact2ZWANFCUBX4H⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (17951 : Nat).testBit i.val) :=
  Core.mk_realises 17951 (dec_true Shared00.fact5UDOMEBJFFOX) (dec_true Shared00.factGTVV37GQAMCQ) (dec_true Shared00.factNYC6LDMMTHTG) (dec_true Shared00.factGLNSDCBCZMHO) (dec_true Shared00.factWZPT7ABBVRFB) (dec_false Shared00.factC54DPOPSIUFB) (dec_false Shared00.factR3YLJKEACUF4) (dec_false Shared00.fact7GCEYIN6USUV) (dec_false Shared00.factPN2JQP4X3SSG) (dec_true Shared00.factUB7UDRTKQ56F) (dec_true Shared00.factA43L2DEH6S6S) (dec_false Shared00.factPPQV5AFJG2FN) (dec_false Shared00.factHAJ6EUHASKRY) (dec_false Shared00.factC2OUB45TNQ5G) (dec_true Shared00.fact2ZWANFCUBX4H)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17951 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ArensSpace), inferInstance, realises188⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ArensSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ArensSpace), inferInstance, ?_⟩
    exact Core.mk_realises 17951 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact5UDOMEBJFFOX)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factGTVV37GQAMCQ)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.factNYC6LDMMTHTG)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.factGLNSDCBCZMHO)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.factWZPT7ABBVRFB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factC54DPOPSIUFB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factR3YLJKEACUF4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact7GCEYIN6USUV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factPN2JQP4X3SSG)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.factUB7UDRTKQ56F)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.factA43L2DEH6S6S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.factPPQV5AFJG2FN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.factHAJ6EUHASKRY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.factC2OUB45TNQ5G)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact2ZWANFCUBX4H))
end TopologyByExample.Slices.WeakSeparation.Witnesses
