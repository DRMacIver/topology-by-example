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
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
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
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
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
import TopologyByExample.Theorems.LocalProperties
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp3MRM45MBCKEU := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp34CMEGYFBKWX := (TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev spCJWCYDEJTO4K := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spED6TMJPBTOBV := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev spV7FY3BQOA7QS := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev sp64N3EVKNI6FJ := (ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev sp4RXA4TCX2DP4 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)
private noncomputable abbrev spFRJOFHCAWYQQ := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev spAQD6U2H74FYQ := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)
private noncomputable abbrev spBHGPVPQYWVZZ := (ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev sp7XPBVU3HSGMZ := (ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev spREMWBEOCXZTI := (ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)
private theorem factPTXNFXG5YAPR : ¬(T1Space (spAQD6U2H74FYQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factQFZCUNBRLQCN : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factC7UEAXBB5RCE : ¬(TopologyByExample.KCSpace (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factBA7GLANZDPRZ : ¬(TopologyByExample.KCSquare (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factLHWAMU5I7H5Q : ¬(T2Space (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factDWLURMHORCQE : ¬(CompactSpace (spAQD6U2H74FYQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factKDYJXOCIRHAP : ¬(CountablyCompactSpace (spAQD6U2H74FYQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factZMTDV2TDB5BI : ¬(TopologyByExample.AnticompactSpace (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factO4OP6NMVDCEI : ¬(LocallyCompactSpace (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem fact5CPCXJHF7WUS : ¬(TopologyByExample.CoherentSpace (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factPK7AFIRDGBOY : SequentialSpace (spAQD6U2H74FYQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRZ6D2UPSSEI6 Shared00.fact3YFKN7UNXUZF («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factBT6N3LDMDCVD : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem factQKYQHGSQS6WJ : SecondCountableTopology ℕ :=
  propLogic2ONNXVYZFURY _ _ factBT6N3LDMDCVD (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem factFIEZQVDKPCEK : FirstCountableTopology ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factQKYQHGSQS6WJ (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
private theorem factUWBGGNRMGTLZ : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
private theorem factQP4B2MYYVVIQ : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factUWBGGNRMGTLZ (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
private theorem factPQSDEJCIF27N : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factFIEZQVDKPCEK factQP4B2MYYVVIQ (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
private theorem factOIIZ77WWAGSE : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPQSDEJCIF27N (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
private theorem factAGY5IYRJNHBB : FrechetUrysohnSpace (spAQD6U2H74FYQ) :=
  propLogicWZFWVUAVDWQS _ _ _ factOIIZ77WWAGSE Shared00.factQHV3JTA7YOXH («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factHAOGH7SJMHCK : FirstCountableTopology (spAQD6U2H74FYQ) :=
  propLogicWZFWVUAVDWQS _ _ _ factPQSDEJCIF27N Shared00.factI4E6IIJ7ZKE5 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factBQXQHS6J6SB6 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spAQD6U2H74FYQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factVEKVEWVQCNBI : TopologyByExample.CountablyTightSpace (spAQD6U2H74FYQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factS74JABCRE3RR Shared00.factYOASZGDLHPCT («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.MultiFan)))
private theorem factGJ5MD4BI2QBN : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
private theorem factKBQCP56AQVRM : ¬(T1Space (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factGJ5MD4BI2QBN («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factBIGEAK4QRXVN : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LeftRay) :=
  propLogicBTI3WTX5LYSO _ _ factGJ5MD4BI2QBN (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem fact57F27FHFTRKF : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factBIGEAK4QRXVN («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factJ5OBWX7UXVBU : ¬(TopologyByExample.KCSpace TopologyByExample.LeftRay) :=
  propLogicHSOW4744KAQM _ _ factBIGEAK4QRXVN (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LeftRay)))
private theorem fact5GAR4EZJFTEI : ¬(TopologyByExample.KCSpace (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factJ5OBWX7UXVBU («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factOP4QDHFSLERG : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
private theorem factIECNEGSEAZFF : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogicBTI3WTX5LYSO _ _ factGJ5MD4BI2QBN (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem factSJ5USQ2PO6LZ : ¬(TopologyByExample.KCSquare TopologyByExample.LeftRay) :=
  propLogicNDFIW4KYMVYV _ _ _ factOP4QDHFSLERG factIECNEGSEAZFF (fun _ _ ↦ «conditional_rule.weakly-locally-compact-kc-square-implies-t2» (X := (TopologyByExample.LeftRay)))
private theorem factOJFY4X4C2CQI : ¬(TopologyByExample.KCSquare (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factSJ5USQ2PO6LZ («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factTZYODDSKYA4I : ¬(T2Space (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factIECNEGSEAZFF («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact64MQWRSFSWGQ : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
private theorem factLATOW7ZTF24L : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogicBTI3WTX5LYSO _ _ fact64MQWRSFSWGQ (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
private theorem factLZ7VQIUHRS3Y : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogicHSOW4744KAQM _ _ factLATOW7ZTF24L (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
private theorem factB2EJDMN3XPWS : ¬(CompactSpace (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factLZ7VQIUHRS3Y («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factOWYSFIRM4LL2 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
private theorem factH6ZNC4VBGGY5 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogicOVQ5B3QYRHE2 _ _ factOWYSFIRM4LL2 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
private theorem factT2N3RNKFKSCV : CountablyCompactSpace (sp4RXA4TCX2DP4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRL2Z4GLIPFLY factH6ZNC4VBGGY5 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factEL6U75YJN6HZ : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.LeftRay) :=
  propLogicBTI3WTX5LYSO _ _ fact64MQWRSFSWGQ (fun h1 ↦ «conditional_rule.omega-lindelof-implies-lindelof» (X := (TopologyByExample.LeftRay)) (h1 := h1))
private theorem factMKQMJF3S5GA7 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LeftRay :=
  propLogicJUQLCPGMEUV3 _ _ _ factOWYSFIRM4LL2 factEL6U75YJN6HZ (fun h1 _ ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-sequentially-compact-implies-omega-lindelof» (X := (TopologyByExample.LeftRay)) (h1 := h1))
private theorem factBUPY3TZE5AD4 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LeftRay) :=
  propLogic2LID34P6SCUI _ _ factMKQMJF3S5GA7 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.LeftRay)))
private theorem factDY4QXO5IQN6H : ¬(TopologyByExample.AnticompactSpace (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factBUPY3TZE5AD4 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factJDPVFRKDNQHF : ¬(LocallyCompactSpace (sp4RXA4TCX2DP4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factWBSJ746DXXGA : ¬(TopologyByExample.CoherentSpace (sp4RXA4TCX2DP4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factAEV54GOWCKX6 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
private theorem factK7GAQVN32UXF : FrechetUrysohnSpace TopologyByExample.LeftRay :=
  propLogic2ONNXVYZFURY _ _ factAEV54GOWCKX6 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LeftRay)))
private theorem factFSJZ63YF757Q : SequentialSpace TopologyByExample.LeftRay :=
  propLogic2ONNXVYZFURY _ _ factK7GAQVN32UXF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LeftRay)))
private theorem factEYSYIIM3EDD6 : SequentialSpace (sp4RXA4TCX2DP4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3YFKN7UNXUZF factFSJZ63YF757Q («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factXVYVWDPNAF56 : FrechetUrysohnSpace (sp4RXA4TCX2DP4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQHV3JTA7YOXH factK7GAQVN32UXF («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factFHNUPX6BO2PS : FirstCountableTopology (sp4RXA4TCX2DP4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factI4E6IIJ7ZKE5 factAEV54GOWCKX6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factKNHQOW2L7XSK : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogicBTI3WTX5LYSO _ _ factGJ5MD4BI2QBN (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
private theorem factATBF3R6UFPWY : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LeftRay) :=
  propLogicHSOW4744KAQM _ _ factKNHQOW2L7XSK (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LeftRay)))
private theorem factHZ32Q7FJEEFT : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4RXA4TCX2DP4)) :=
  propLogicEORSNBC7IGRK _ _ _ factATBF3R6UFPWY («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem factZD4WRAWX24DL : TopologyByExample.LocallyCountableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.locallyCountable
private theorem fact4LU3ZPAU6JSK : TopologyByExample.CountablyTightSpace TopologyByExample.LeftRay :=
  propLogicOVQ5B3QYRHE2 _ _ factZD4WRAWX24DL (fun _ ↦ «conditional_rule.locally-countable-implies-countable-tightness» (X := (TopologyByExample.LeftRay)))
private theorem factXRIXGDTSN3R7 : TopologyByExample.CountablyTightSpace (sp4RXA4TCX2DP4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYOASZGDLHPCT fact4LU3ZPAU6JSK («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.LeftRay)))
private theorem fact6DFCYDJMMIQN : T1Space (spFRJOFHCAWYQQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYXJTH4IA6D4 Shared00.fact3XCEXMARS2QN («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factD6RKHPSLUVHJ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spFRJOFHCAWYQQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factBPGNI33N4K57 : ¬(TopologyByExample.KCSpace (spFRJOFHCAWYQQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factMPBORTP4BFRP : ¬(TopologyByExample.KCSquare (spFRJOFHCAWYQQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factJRSXPW4NACDF : ¬(T2Space (spFRJOFHCAWYQQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact2QYLZYBGOHTX : ¬(CompactSpace (spFRJOFHCAWYQQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factA5NKPII42E35 : ¬(CountablyCompactSpace (spFRJOFHCAWYQQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factO4AMU7YUZVWS («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact7BUL2EULYQE6 : ¬(TopologyByExample.AnticompactSpace (spFRJOFHCAWYQQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factFOZATXEILCJ4 : ¬(LocallyCompactSpace (spFRJOFHCAWYQQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5QYJZ75K2N2W («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factOTOPJOEBRSTC : ¬(TopologyByExample.CoherentSpace (spFRJOFHCAWYQQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factGKM6UK5FZ2A6 : ¬(SequentialSpace (spFRJOFHCAWYQQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNCZFTD7IN7GN («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factPNAMFM4KKRHP : ¬(FrechetUrysohnSpace (spFRJOFHCAWYQQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOPCPJD5PXXDK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factLKRTCUXDE6CK : ¬(FirstCountableTopology (spFRJOFHCAWYQQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDPHU4IORFAVP («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factG3CRR5T7GTDX : ¬(TopologyByExample.SequentiallyDiscreteSpace (spFRJOFHCAWYQQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factPECP7Q6Z2MSE : TopologyByExample.CountablyTightSpace (spFRJOFHCAWYQQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYOASZGDLHPCT Shared00.factXNSCWGK4IAEH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem factKLLU7JQJBD5R : T1Space (spREMWBEOCXZTI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factAYXJTH4IA6D4 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factNGENRFK3JRBI : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factOMGOSG5SHO2J : ¬(TopologyByExample.KCSpace (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factNUAINEHJMG4R : ¬(TopologyByExample.KCSquare (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factLLBBZBJ2WDFT : ¬(T2Space (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factTSXXVVQKKKXJ : ¬(CompactSpace (spREMWBEOCXZTI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factPLW4JNKVHKJF : ¬(CountablyCompactSpace (spREMWBEOCXZTI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem fact65IIPY2JXW4X : ¬(TopologyByExample.AnticompactSpace (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem fact54PFQVVWP2PB : ¬(LocallyCompactSpace (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factCWSNVUPI4AO2 : ¬(TopologyByExample.CoherentSpace (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem fact7QGYD2663JTU : SequentialSpace (spREMWBEOCXZTI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPSKDHTQJSOP2 Shared00.fact3YFKN7UNXUZF («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factY6BDZHICSPBL : FrechetUrysohnSpace (spREMWBEOCXZTI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJE4TLVUAISST Shared00.factQHV3JTA7YOXH («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factMB47LAGEUTJX : FirstCountableTopology (spREMWBEOCXZTI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact52SMZN62O4WC Shared00.factI4E6IIJ7ZKE5 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factUQUWIDDSOO3N : ¬(TopologyByExample.SequentiallyDiscreteSpace (spREMWBEOCXZTI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factKAPUABJXDJTU : TopologyByExample.CountablyTightSpace (spREMWBEOCXZTI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF Shared00.factYOASZGDLHPCT («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MultiFan)))
private theorem factBR6HIZYVS42E : T1Space (spED6TMJPBTOBV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAYXJTH4IA6D4 Shared00.factQSXSVQL6BMAJ («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factOHJEJU3FN3E2 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact35KZ2EVGWQRS : ¬(TopologyByExample.KCSpace (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factT3S7NEWWNJC6 : ¬(TopologyByExample.KCSquare (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factOFM66WXAK3XW : ¬(T2Space (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factAESN6XIO7SPT : ¬(CompactSpace (spED6TMJPBTOBV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact2ZZCUARE4TH6 : CountablyCompactSpace (spED6TMJPBTOBV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRL2Z4GLIPFLY Shared00.factXUETBPPR5ZK4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factBP6P2E43Q6SO : ¬(TopologyByExample.AnticompactSpace (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact2DIJDGV3HYNU : ¬(LocallyCompactSpace (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factQMGGADKID73U : ¬(TopologyByExample.CoherentSpace (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factZGYPJKIVGVFX : ¬(SequentialSpace (spED6TMJPBTOBV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact2HTODJ5PGCWX : ¬(FrechetUrysohnSpace (spED6TMJPBTOBV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact234COR237HV7 : ¬(FirstCountableTopology (spED6TMJPBTOBV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factJTIFOBOX3VMQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spED6TMJPBTOBV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factWN2DCJSO5IBY : ¬(TopologyByExample.CountablyTightSpace (spED6TMJPBTOBV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact2CPMUYMPCHLH : T1Space (spCJWCYDEJTO4K) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQSXSVQL6BMAJ Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factA7GVEUN7D7DK : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spCJWCYDEJTO4K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factZ3MRIJQNTMZP : ¬(TopologyByExample.KCSpace (spCJWCYDEJTO4K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factRODWW7JNJTZX : ¬(TopologyByExample.KCSquare (spCJWCYDEJTO4K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factL2YDWDDKCSLX : ¬(T2Space (spCJWCYDEJTO4K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factNWBFCV32DGDI : ¬(CompactSpace (spCJWCYDEJTO4K)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4KMZ3D6OMBLP : CountablyCompactSpace (spCJWCYDEJTO4K) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXUETBPPR5ZK4 Shared00.factMBCZSGOIIIFH («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factIZGITJ5ZCJQ4 : ¬(TopologyByExample.AnticompactSpace (spCJWCYDEJTO4K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factJNGBT6FXT3Q7 : ¬(LocallyCompactSpace (spCJWCYDEJTO4K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factTQWTAALMVVOC : TopologyByExample.CoherentSpace (spCJWCYDEJTO4K) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4XLDXFVAOWJZ Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factYKWKCYBM5YSL : ¬(SequentialSpace (spCJWCYDEJTO4K)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factO733G7QZ7RQF : ¬(FrechetUrysohnSpace (spCJWCYDEJTO4K)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factNWVFQREUX3DL : ¬(FirstCountableTopology (spCJWCYDEJTO4K)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factBSUR6UEFHJYE : ¬(TopologyByExample.SequentiallyDiscreteSpace (spCJWCYDEJTO4K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factUSHSY52GKQSV : ¬(TopologyByExample.CountablyTightSpace (spCJWCYDEJTO4K)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoherentFan)))
private theorem factUOL56SKXRVJN : T1Space (sp7XPBVU3HSGMZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factGKKB7IZNHC63 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact6ZP5FEA6Y2DE : TopologyByExample.UniqueSequentialLimitsSpace (sp7XPBVU3HSGMZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.factY4AH5QMH26XT («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factFLWW2TGGY5OD : ¬(TopologyByExample.KCSpace (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOIOKDK7S2UMK («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factDGLMS7G3KYBK : ¬(TopologyByExample.KCSquare (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factARAHUUTEPS75 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact2BTTL4WPFVXP : ¬(T2Space (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact72I6XCD3U66P («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factOZS4BVKSDOAF : ¬(CompactSpace (sp7XPBVU3HSGMZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factCICKHEPWQXDQ : ¬(CountablyCompactSpace (sp7XPBVU3HSGMZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factB3RTZPAOE5UH : ¬(TopologyByExample.AnticompactSpace (sp7XPBVU3HSGMZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2N7TAQLFBC2R («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact5LISPU6VNNZP : ¬(LocallyCompactSpace (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact6SNY6ZMRZGXM («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factKS2BYIDQIOUA : ¬(TopologyByExample.CoherentSpace (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJOTHK6TGEHJS («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factLMXHUNABUJAA : ¬(SequentialSpace (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4A4SX76YGZJZ («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact5KFNOEOU3SAB : ¬(FrechetUrysohnSpace (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXJ6FJIUZMYUT («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factEYVWKJ6H5CWV : ¬(FirstCountableTopology (sp7XPBVU3HSGMZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ7YULJQPGXNI («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factFACUXIJJWN5G : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7XPBVU3HSGMZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact4T7F3GDATQSN : TopologyByExample.CountablyTightSpace (sp7XPBVU3HSGMZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF Shared00.factB5VDESQLSQKZ («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem factIHORZLKKQW6H : T1Space (spV7FY3BQOA7QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factU54EA26I3X4O Shared00.factGKKB7IZNHC63 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem fact7FG2R6552USN : TopologyByExample.UniqueSequentialLimitsSpace (spV7FY3BQOA7QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSPENSDOJV2B5 Shared00.factY4AH5QMH26XT («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factVRAPENAYZ3CD : ¬(TopologyByExample.KCSpace (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOIOKDK7S2UMK («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factDKGOTGWB5D32 : ¬(TopologyByExample.KCSquare (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factARAHUUTEPS75 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factDNS2BMACMAAX : ¬(T2Space (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact72I6XCD3U66P («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factR3Q37EDX6WK7 : ¬(CompactSpace (spV7FY3BQOA7QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factVABWOVVT6S5Q : CountablyCompactSpace (spV7FY3BQOA7QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factV57I7D3BVCGR Shared00.factABS7NT6WJMW5 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factLRVPT64BNCOL : ¬(TopologyByExample.AnticompactSpace (spV7FY3BQOA7QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAIFIQNAC3BXP («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factH77BELGFBITQ : ¬(LocallyCompactSpace (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6SNY6ZMRZGXM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factDLANMSSNPH26 : ¬(TopologyByExample.CoherentSpace (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJOTHK6TGEHJS («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factCFLPM5GEU44H : ¬(SequentialSpace (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4A4SX76YGZJZ («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factV5ELR56RJRIM : ¬(FrechetUrysohnSpace (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXJ6FJIUZMYUT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem fact3EYE6DTMYTKD : ¬(FirstCountableTopology (spV7FY3BQOA7QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ7YULJQPGXNI («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factNAIVHJKB6NGL : ¬(TopologyByExample.SequentiallyDiscreteSpace (spV7FY3BQOA7QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factVSTPARS2Y4FL : TopologyByExample.CountablyTightSpace (spV7FY3BQOA7QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFUCKOBNC3I65 Shared00.factB5VDESQLSQKZ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RankExtension)))
private theorem factP65VWPUS7JGY : T1Space (sp64N3EVKNI6FJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factOZEB4ZALXPJN («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factLDD4TTPIK7YX : TopologyByExample.UniqueSequentialLimitsSpace (sp64N3EVKNI6FJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.factPKGZP4EKUJ3T («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factYBKTHMR4ORBE : TopologyByExample.KCSpace (sp64N3EVKNI6FJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRBBM5AYHLFVW Shared00.factYQ7EF2LPRHJW («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factB55UITWO3NLU : ¬(TopologyByExample.KCSquare (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factVZRYJII6PUIJ : ¬(T2Space (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factIKHXBRADZRI6 : ¬(CompactSpace (sp64N3EVKNI6FJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact75J6PZFCRRL7 : ¬(CountablyCompactSpace (sp64N3EVKNI6FJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factTT52SH6V4EPT : ¬(TopologyByExample.AnticompactSpace (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factMZYQNCSNX65D : ¬(LocallyCompactSpace (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factFBU7FW6O6DPO : TopologyByExample.CoherentSpace (sp64N3EVKNI6FJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.factD2ODU3XFKLRT («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact54NBXNY7Z646 : ¬(SequentialSpace (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factMKJYLQ3LMJOU : ¬(FrechetUrysohnSpace (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factG6S5UUK7WWE6 : ¬(FirstCountableTopology (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factYHLSCGZSIFO4 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp64N3EVKNI6FJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factAZUL5PU4D7RS : ¬(TopologyByExample.CountablyTightSpace (sp64N3EVKNI6FJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact3IVIHN3BXXGG : T1Space (sp34CMEGYFBKWX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factU54EA26I3X4O Shared00.factOZEB4ZALXPJN («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factM7YI222OBAVN : TopologyByExample.UniqueSequentialLimitsSpace (sp34CMEGYFBKWX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSPENSDOJV2B5 Shared00.factPKGZP4EKUJ3T («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factATWGST4KQ2BJ : TopologyByExample.KCSpace (sp34CMEGYFBKWX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6L4W33OSCQNR Shared00.factYQ7EF2LPRHJW («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factY6Z6IHY2JHEO : ¬(TopologyByExample.KCSquare (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factKJEJLSZHOL2H : ¬(T2Space (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factR4HMYPRYAO2N : ¬(CompactSpace (sp34CMEGYFBKWX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factNFNYA4OADT6A : CountablyCompactSpace (sp34CMEGYFBKWX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factV57I7D3BVCGR Shared00.factNJVATIHYWGES («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factUWAE2OEDMCIN : ¬(TopologyByExample.AnticompactSpace (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factQXDCL5UCQMD7 : ¬(LocallyCompactSpace (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factQ4E6IB6JUAF3 : TopologyByExample.CoherentSpace (sp34CMEGYFBKWX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYEZA6BJT2KIO Shared00.factD2ODU3XFKLRT («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact557LHGXH5PTP : ¬(SequentialSpace (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact34QO44IDLWGE : ¬(FrechetUrysohnSpace (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factRS6LTXAZ2EPH : ¬(FirstCountableTopology (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factZ4CK5H5YK6GQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp34CMEGYFBKWX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factTSBV2TN6ICES : ¬(TopologyByExample.CountablyTightSpace (sp34CMEGYFBKWX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factCPZRPZP5MAXZ : T1Space (sp3MRM45MBCKEU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQSXSVQL6BMAJ Shared00.factOZEB4ZALXPJN («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact262IV3DSWCBC : TopologyByExample.UniqueSequentialLimitsSpace (sp3MRM45MBCKEU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPRB4KIMGKBWB Shared00.factPKGZP4EKUJ3T («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factM3BONXGOEV65 : TopologyByExample.KCSpace (sp3MRM45MBCKEU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNDFQR2IQAQEK Shared00.factYQ7EF2LPRHJW («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factPYKSI2BSSOQP : ¬(TopologyByExample.KCSquare (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact6UJZTIDAOTVA : ¬(T2Space (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factWQU5KGYMVT5X : ¬(CompactSpace (sp3MRM45MBCKEU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factKBAJ4U4YCFI6 : CountablyCompactSpace (sp3MRM45MBCKEU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXUETBPPR5ZK4 Shared00.factNJVATIHYWGES («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factWFMDUOUPJRLW : ¬(TopologyByExample.AnticompactSpace (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact7VNLPHK55RCC : ¬(LocallyCompactSpace (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factJK6BGIWGSOGU : TopologyByExample.CoherentSpace (sp3MRM45MBCKEU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4XLDXFVAOWJZ Shared00.factD2ODU3XFKLRT («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factDFZN3V4FE6O5 : ¬(SequentialSpace (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factMOR7OJE6VJT6 : ¬(FrechetUrysohnSpace (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factV72JATRNG3G4 : ¬(FirstCountableTopology (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factDUXGZCV4GF4Y : TopologyByExample.SequentiallyDiscreteSpace (sp3MRM45MBCKEU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6JIB6S4MMBAL Shared00.factM5UFPETHNGH5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact5TTX6ACXXTMT : ¬(TopologyByExample.CountablyTightSpace (sp3MRM45MBCKEU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact2MSOB2WP23CJ : T1Space (spBHGPVPQYWVZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factQSXSVQL6BMAJ («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factLOOWVHAOBRMG : TopologyByExample.UniqueSequentialLimitsSpace (spBHGPVPQYWVZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.factPRB4KIMGKBWB («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factFYV5K2QK6POZ : TopologyByExample.KCSpace (spBHGPVPQYWVZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRBBM5AYHLFVW Shared00.factNDFQR2IQAQEK («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factQC7N3SZLECEZ : TopologyByExample.KCSquare (spBHGPVPQYWVZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7TK52FT7RFS5 Shared00.factM6EHMKDC7VNU («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factXOLOFRPP6WSJ : T2Space (spBHGPVPQYWVZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJGEEAFF23WMM Shared00.factMCJOADYL7PFF («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact73Z7VCHXJIYQ : ¬(CompactSpace (spBHGPVPQYWVZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factNXKGMUPZLN2K : ¬(CountablyCompactSpace (spBHGPVPQYWVZZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factOWSQRAHELV5Q : ¬(TopologyByExample.AnticompactSpace (spBHGPVPQYWVZZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2N7TAQLFBC2R («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factYH57CTSFL4HB : ¬(LocallyCompactSpace (spBHGPVPQYWVZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factUINOINJCT4ZB : TopologyByExample.CoherentSpace (spBHGPVPQYWVZZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.fact4XLDXFVAOWJZ («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factEXJU2BOKCTNG : ¬(SequentialSpace (spBHGPVPQYWVZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact4Z3XEKTAZ4QA : ¬(FrechetUrysohnSpace (spBHGPVPQYWVZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factDBQSQCK2LU7S : ¬(FirstCountableTopology (spBHGPVPQYWVZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factJWDOK6IDMZT3 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spBHGPVPQYWVZZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem factJM3ARJYWGLWJ : ¬(TopologyByExample.CountablyTightSpace (spBHGPVPQYWVZZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NovakSpace.Carrier)))
-- 000000000011101: sum(odd-even, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) ∧ (FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))) := ⟨factPTXNFXG5YAPR, factQFZCUNBRLQCN, factC7UEAXBB5RCE, factBA7GLANZDPRZ, factLHWAMU5I7H5Q, factDWLURMHORCQE, factKDYJXOCIRHAP, factZMTDV2TDB5BI, factO4OP6NMVDCEI, fact5CPCXJHF7WUS, factPK7AFIRDGBOY, factAGY5IYRJNHBB, factHAOGH7SJMHCK, factBQXQHS6J6SB6, factVEKVEWVQCNBI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (23552 : Nat).testBit i.val) :=
  Core.mk_realises 23552 (dec_false factPTXNFXG5YAPR) (dec_false factQFZCUNBRLQCN) (dec_false factC7UEAXBB5RCE) (dec_false factBA7GLANZDPRZ) (dec_false factLHWAMU5I7H5Q) (dec_false factDWLURMHORCQE) (dec_false factKDYJXOCIRHAP) (dec_false factZMTDV2TDB5BI) (dec_false factO4OP6NMVDCEI) (dec_false fact5CPCXJHF7WUS) (dec_true factPK7AFIRDGBOY) (dec_true factAGY5IYRJNHBB) (dec_true factHAOGH7SJMHCK) (dec_false factBQXQHS6J6SB6) (dec_true factVEKVEWVQCNBI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23552 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises4⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 23552 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factPTXNFXG5YAPR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factQFZCUNBRLQCN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factC7UEAXBB5RCE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factBA7GLANZDPRZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factLHWAMU5I7H5Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factDWLURMHORCQE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factKDYJXOCIRHAP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factZMTDV2TDB5BI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factO4OP6NMVDCEI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact5CPCXJHF7WUS)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factPK7AFIRDGBOY)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factAGY5IYRJNHBB)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factHAOGH7SJMHCK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factBQXQHS6J6SB6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factVEKVEWVQCNBI))
-- 000000100011101: sum(multi-fan, left-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))) := ⟨factKBQCP56AQVRM, fact57F27FHFTRKF, fact5GAR4EZJFTEI, factOJFY4X4C2CQI, factTZYODDSKYA4I, factB2EJDMN3XPWS, factT2N3RNKFKSCV, factDY4QXO5IQN6H, factJDPVFRKDNQHF, factWBSJ746DXXGA, factEYSYIIM3EDD6, factXVYVWDPNAF56, factFHNUPX6BO2PS, factHZ32Q7FJEEFT, factXRIXGDTSN3R7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)) = (fun i ↦ (23616 : Nat).testBit i.val) :=
  Core.mk_realises 23616 (dec_false factKBQCP56AQVRM) (dec_false fact57F27FHFTRKF) (dec_false fact5GAR4EZJFTEI) (dec_false factOJFY4X4C2CQI) (dec_false factTZYODDSKYA4I) (dec_false factB2EJDMN3XPWS) (dec_true factT2N3RNKFKSCV) (dec_false factDY4QXO5IQN6H) (dec_false factJDPVFRKDNQHF) (dec_false factWBSJ746DXXGA) (dec_true factEYSYIIM3EDD6) (dec_true factXVYVWDPNAF56) (dec_true factFHNUPX6BO2PS) (dec_false factHZ32Q7FJEEFT) (dec_true factXRIXGDTSN3R7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23616 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)), inferInstance, realises27⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.LeftRay)), inferInstance, ?_⟩
    exact Core.mk_realises 23616 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factKBQCP56AQVRM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact57F27FHFTRKF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5GAR4EZJFTEI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factOJFY4X4C2CQI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factTZYODDSKYA4I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factB2EJDMN3XPWS)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factT2N3RNKFKSCV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factDY4QXO5IQN6H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factJDPVFRKDNQHF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factWBSJ746DXXGA)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factEYSYIIM3EDD6)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factXVYVWDPNAF56)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factFHNUPX6BO2PS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factHZ32Q7FJEEFT)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factXRIXGDTSN3R7))
-- 100000000000001: sum(multi-fan, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert))) := ⟨fact6DFCYDJMMIQN, factD6RKHPSLUVHJ, factBPGNI33N4K57, factMPBORTP4BFRP, factJRSXPW4NACDF, fact2QYLZYBGOHTX, factA5NKPII42E35, fact7BUL2EULYQE6, factFOZATXEILCJ4, factOTOPJOEBRSTC, factGKM6UK5FZ2A6, factPNAMFM4KKRHP, factLKRTCUXDE6CK, factG3CRR5T7GTDX, factPECP7Q6Z2MSE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (16385 : Nat).testBit i.val) :=
  Core.mk_realises 16385 (dec_true fact6DFCYDJMMIQN) (dec_false factD6RKHPSLUVHJ) (dec_false factBPGNI33N4K57) (dec_false factMPBORTP4BFRP) (dec_false factJRSXPW4NACDF) (dec_false fact2QYLZYBGOHTX) (dec_false factA5NKPII42E35) (dec_false fact7BUL2EULYQE6) (dec_false factFOZATXEILCJ4) (dec_false factOTOPJOEBRSTC) (dec_false factGKM6UK5FZ2A6) (dec_false factPNAMFM4KKRHP) (dec_false factLKRTCUXDE6CK) (dec_false factG3CRR5T7GTDX) (dec_true factPECP7Q6Z2MSE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16385 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)), inferInstance, realises67⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)), inferInstance, ?_⟩
    exact Core.mk_realises 16385 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact6DFCYDJMMIQN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factD6RKHPSLUVHJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factBPGNI33N4K57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factMPBORTP4BFRP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factJRSXPW4NACDF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact2QYLZYBGOHTX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factA5NKPII42E35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7BUL2EULYQE6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factFOZATXEILCJ4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factOTOPJOEBRSTC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factGKM6UK5FZ2A6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factPNAMFM4KKRHP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factLKRTCUXDE6CK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factG3CRR5T7GTDX)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factPECP7Q6Z2MSE))
-- 100000000011101: sum(plane, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan))) := ⟨factKLLU7JQJBD5R, factNGENRFK3JRBI, factOMGOSG5SHO2J, factNUAINEHJMG4R, factLLBBZBJ2WDFT, factTSXXVVQKKKXJ, factPLW4JNKVHKJF, fact65IIPY2JXW4X, fact54PFQVVWP2PB, factCWSNVUPI4AO2, fact7QGYD2663JTU, factY6BDZHICSPBL, factMB47LAGEUTJX, factUQUWIDDSOO3N, factKAPUABJXDJTU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (23553 : Nat).testBit i.val) :=
  Core.mk_realises 23553 (dec_true factKLLU7JQJBD5R) (dec_false factNGENRFK3JRBI) (dec_false factOMGOSG5SHO2J) (dec_false factNUAINEHJMG4R) (dec_false factLLBBZBJ2WDFT) (dec_false factTSXXVVQKKKXJ) (dec_false factPLW4JNKVHKJF) (dec_false fact65IIPY2JXW4X) (dec_false fact54PFQVVWP2PB) (dec_false factCWSNVUPI4AO2) (dec_true fact7QGYD2663JTU) (dec_true factY6BDZHICSPBL) (dec_true factMB47LAGEUTJX) (dec_false factUQUWIDDSOO3N) (dec_true factKAPUABJXDJTU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23553 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises70⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 23553 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factKLLU7JQJBD5R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factNGENRFK3JRBI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factOMGOSG5SHO2J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factNUAINEHJMG4R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factLLBBZBJ2WDFT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factTSXXVVQKKKXJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factPLW4JNKVHKJF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact65IIPY2JXW4X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact54PFQVVWP2PB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factCWSNVUPI4AO2)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact7QGYD2663JTU)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factY6BDZHICSPBL)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factMB47LAGEUTJX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factUQUWIDDSOO3N)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factKAPUABJXDJTU))
-- 100000100000000: sum(multi-fan, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨factBR6HIZYVS42E, factOHJEJU3FN3E2, fact35KZ2EVGWQRS, factT3S7NEWWNJC6, factOFM66WXAK3XW, factAESN6XIO7SPT, fact2ZZCUARE4TH6, factBP6P2E43Q6SO, fact2DIJDGV3HYNU, factQMGGADKID73U, factZGYPJKIVGVFX, fact2HTODJ5PGCWX, fact234COR237HV7, factJTIFOBOX3VMQ, factWN2DCJSO5IBY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (65 : Nat).testBit i.val) :=
  Core.mk_realises 65 (dec_true factBR6HIZYVS42E) (dec_false factOHJEJU3FN3E2) (dec_false fact35KZ2EVGWQRS) (dec_false factT3S7NEWWNJC6) (dec_false factOFM66WXAK3XW) (dec_false factAESN6XIO7SPT) (dec_true fact2ZZCUARE4TH6) (dec_false factBP6P2E43Q6SO) (dec_false fact2DIJDGV3HYNU) (dec_false factQMGGADKID73U) (dec_false factZGYPJKIVGVFX) (dec_false fact2HTODJ5PGCWX) (dec_false fact234COR237HV7) (dec_false factJTIFOBOX3VMQ) (dec_false factWN2DCJSO5IBY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (65 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises86⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 65 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factBR6HIZYVS42E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factOHJEJU3FN3E2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact35KZ2EVGWQRS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factT3S7NEWWNJC6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factOFM66WXAK3XW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factAESN6XIO7SPT)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact2ZZCUARE4TH6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factBP6P2E43Q6SO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact2DIJDGV3HYNU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factQMGGADKID73U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factZGYPJKIVGVFX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact2HTODJ5PGCWX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact234COR237HV7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJTIFOBOX3VMQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factWN2DCJSO5IBY))
-- 100000100100000: sum(novak-space, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)))) := ⟨fact2CPMUYMPCHLH, factA7GVEUN7D7DK, factZ3MRIJQNTMZP, factRODWW7JNJTZX, factL2YDWDDKCSLX, factNWBFCV32DGDI, fact4KMZ3D6OMBLP, factIZGITJ5ZCJQ4, factJNGBT6FXT3Q7, factTQWTAALMVVOC, factYKWKCYBM5YSL, factO733G7QZ7RQF, factNWVFQREUX3DL, factBSUR6UEFHJYE, factUSHSY52GKQSV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (577 : Nat).testBit i.val) :=
  Core.mk_realises 577 (dec_true fact2CPMUYMPCHLH) (dec_false factA7GVEUN7D7DK) (dec_false factZ3MRIJQNTMZP) (dec_false factRODWW7JNJTZX) (dec_false factL2YDWDDKCSLX) (dec_false factNWBFCV32DGDI) (dec_true fact4KMZ3D6OMBLP) (dec_false factIZGITJ5ZCJQ4) (dec_false factJNGBT6FXT3Q7) (dec_true factTQWTAALMVVOC) (dec_false factYKWKCYBM5YSL) (dec_false factO733G7QZ7RQF) (dec_false factNWVFQREUX3DL) (dec_false factBSUR6UEFHJYE) (dec_false factUSHSY52GKQSV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (577 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises91⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 577 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2CPMUYMPCHLH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factA7GVEUN7D7DK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factZ3MRIJQNTMZP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factRODWW7JNJTZX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factL2YDWDDKCSLX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factNWBFCV32DGDI)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact4KMZ3D6OMBLP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factIZGITJ5ZCJQ4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factJNGBT6FXT3Q7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factTQWTAALMVVOC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factYKWKCYBM5YSL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factO733G7QZ7RQF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factNWVFQREUX3DL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factBSUR6UEFHJYE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factUSHSY52GKQSV))
-- 100001100011101: multi-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (T1Space TopologyByExample.MultiFan) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.MultiFan)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.MultiFan)) ∧ (¬(T2Space TopologyByExample.MultiFan)) ∧ (CompactSpace TopologyByExample.MultiFan) ∧ (CountablyCompactSpace TopologyByExample.MultiFan) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.MultiFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MultiFan)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan)) ∧ (SequentialSpace TopologyByExample.MultiFan) ∧ (FrechetUrysohnSpace TopologyByExample.MultiFan) ∧ (FirstCountableTopology TopologyByExample.MultiFan) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MultiFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.MultiFan) := ⟨Shared00.factAYXJTH4IA6D4, Shared00.factUO5JGNIRVP74, Shared00.factGXM6VI47M3TB, Shared00.factHCRUBPPGOAH5, Shared00.factZJBGAOZGXVTN, Shared00.factF2BCYRGBHY5T, Shared00.factRL2Z4GLIPFLY, Shared00.factOWOE3XQ2IAJK, Shared00.factQZVQ47GSFBXK, Shared00.factXAM3DCKAGOBR, Shared00.fact3YFKN7UNXUZF, Shared00.factQHV3JTA7YOXH, Shared00.factI4E6IIJ7ZKE5, Shared00.factHFP3JZQ3GJ4B, Shared00.factYOASZGDLHPCT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.MultiFan) = (fun i ↦ (23649 : Nat).testBit i.val) :=
  Core.mk_realises 23649 (dec_true Shared00.factAYXJTH4IA6D4) (dec_false Shared00.factUO5JGNIRVP74) (dec_false Shared00.factGXM6VI47M3TB) (dec_false Shared00.factHCRUBPPGOAH5) (dec_false Shared00.factZJBGAOZGXVTN) (dec_true Shared00.factF2BCYRGBHY5T) (dec_true Shared00.factRL2Z4GLIPFLY) (dec_false Shared00.factOWOE3XQ2IAJK) (dec_false Shared00.factQZVQ47GSFBXK) (dec_false Shared00.factXAM3DCKAGOBR) (dec_true Shared00.fact3YFKN7UNXUZF) (dec_true Shared00.factQHV3JTA7YOXH) (dec_true Shared00.factI4E6IIJ7ZKE5) (dec_false Shared00.factHFP3JZQ3GJ4B) (dec_true Shared00.factYOASZGDLHPCT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23649 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.MultiFan), inferInstance, realises110⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.MultiFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.MultiFan), inferInstance, ?_⟩
    exact Core.mk_realises 23649 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factAYXJTH4IA6D4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared00.factUO5JGNIRVP74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.factGXM6VI47M3TB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.factHCRUBPPGOAH5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.factZJBGAOZGXVTN)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factF2BCYRGBHY5T)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factRL2Z4GLIPFLY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factOWOE3XQ2IAJK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factQZVQ47GSFBXK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared00.factXAM3DCKAGOBR)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.fact3YFKN7UNXUZF)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.factQHV3JTA7YOXH)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared00.factI4E6IIJ7ZKE5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.factHFP3JZQ3GJ4B)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.factYOASZGDLHPCT))
-- 110000000000001: sum(plane, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))) := ⟨factUOL56SKXRVJN, fact6ZP5FEA6Y2DE, factFLWW2TGGY5OD, factDGLMS7G3KYBK, fact2BTTL4WPFVXP, factOZS4BVKSDOAF, factCICKHEPWQXDQ, factB3RTZPAOE5UH, fact5LISPU6VNNZP, factKS2BYIDQIOUA, factLMXHUNABUJAA, fact5KFNOEOU3SAB, factEYVWKJ6H5CWV, factFACUXIJJWN5G, fact4T7F3GDATQSN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16387 : Nat).testBit i.val) :=
  Core.mk_realises 16387 (dec_true factUOL56SKXRVJN) (dec_true fact6ZP5FEA6Y2DE) (dec_false factFLWW2TGGY5OD) (dec_false factDGLMS7G3KYBK) (dec_false fact2BTTL4WPFVXP) (dec_false factOZS4BVKSDOAF) (dec_false factCICKHEPWQXDQ) (dec_false factB3RTZPAOE5UH) (dec_false fact5LISPU6VNNZP) (dec_false factKS2BYIDQIOUA) (dec_false factLMXHUNABUJAA) (dec_false fact5KFNOEOU3SAB) (dec_false factEYVWKJ6H5CWV) (dec_false factFACUXIJJWN5G) (dec_true fact4T7F3GDATQSN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16387 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises127⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16387 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factUOL56SKXRVJN)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact6ZP5FEA6Y2DE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factFLWW2TGGY5OD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factDGLMS7G3KYBK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact2BTTL4WPFVXP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factOZS4BVKSDOAF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factCICKHEPWQXDQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factB3RTZPAOE5UH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact5LISPU6VNNZP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factKS2BYIDQIOUA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factLMXHUNABUJAA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact5KFNOEOU3SAB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factEYVWKJ6H5CWV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factFACUXIJJWN5G)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact4T7F3GDATQSN))
-- 110000100000001: sum(long-ray, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension))) := ⟨factIHORZLKKQW6H, fact7FG2R6552USN, factVRAPENAYZ3CD, factDKGOTGWB5D32, factDNS2BMACMAAX, factR3Q37EDX6WK7, factVABWOVVT6S5Q, factLRVPT64BNCOL, factH77BELGFBITQ, factDLANMSSNPH26, factCFLPM5GEU44H, factV5ELR56RJRIM, fact3EYE6DTMYTKD, factNAIVHJKB6NGL, factVSTPARS2Y4FL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16451 : Nat).testBit i.val) :=
  Core.mk_realises 16451 (dec_true factIHORZLKKQW6H) (dec_true fact7FG2R6552USN) (dec_false factVRAPENAYZ3CD) (dec_false factDKGOTGWB5D32) (dec_false factDNS2BMACMAAX) (dec_false factR3Q37EDX6WK7) (dec_true factVABWOVVT6S5Q) (dec_false factLRVPT64BNCOL) (dec_false factH77BELGFBITQ) (dec_false factDLANMSSNPH26) (dec_false factCFLPM5GEU44H) (dec_false factV5ELR56RJRIM) (dec_false fact3EYE6DTMYTKD) (dec_false factNAIVHJKB6NGL) (dec_true factVSTPARS2Y4FL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16451 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises137⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16451 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factIHORZLKKQW6H)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact7FG2R6552USN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factVRAPENAYZ3CD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factDKGOTGWB5D32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factDNS2BMACMAAX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factR3Q37EDX6WK7)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factVABWOVVT6S5Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factLRVPT64BNCOL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factH77BELGFBITQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factDLANMSSNPH26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factCFLPM5GEU44H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factV5ELR56RJRIM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact3EYE6DTMYTKD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factNAIVHJKB6NGL)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factVSTPARS2Y4FL))
-- 111000000100000: sum(plane, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨factP65VWPUS7JGY, factLDD4TTPIK7YX, factYBKTHMR4ORBE, factB55UITWO3NLU, factVZRYJII6PUIJ, factIKHXBRADZRI6, fact75J6PZFCRRL7, factTT52SH6V4EPT, factMZYQNCSNX65D, factFBU7FW6O6DPO, fact54NBXNY7Z646, factMKJYLQ3LMJOU, factG6S5UUK7WWE6, factYHLSCGZSIFO4, factAZUL5PU4D7RS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (519 : Nat).testBit i.val) :=
  Core.mk_realises 519 (dec_true factP65VWPUS7JGY) (dec_true factLDD4TTPIK7YX) (dec_true factYBKTHMR4ORBE) (dec_false factB55UITWO3NLU) (dec_false factVZRYJII6PUIJ) (dec_false factIKHXBRADZRI6) (dec_false fact75J6PZFCRRL7) (dec_false factTT52SH6V4EPT) (dec_false factMZYQNCSNX65D) (dec_true factFBU7FW6O6DPO) (dec_false fact54NBXNY7Z646) (dec_false factMKJYLQ3LMJOU) (dec_false factG6S5UUK7WWE6) (dec_false factYHLSCGZSIFO4) (dec_false factAZUL5PU4D7RS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (519 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises156⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 519 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factP65VWPUS7JGY)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factLDD4TTPIK7YX)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factYBKTHMR4ORBE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factB55UITWO3NLU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factVZRYJII6PUIJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factIKHXBRADZRI6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact75J6PZFCRRL7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factTT52SH6V4EPT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factMZYQNCSNX65D)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factFBU7FW6O6DPO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact54NBXNY7Z646)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factMKJYLQ3LMJOU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factG6S5UUK7WWE6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factYHLSCGZSIFO4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factAZUL5PU4D7RS))
-- 111000100100000: sum(long-ray, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact3IVIHN3BXXGG, factM7YI222OBAVN, factATWGST4KQ2BJ, factY6Z6IHY2JHEO, factKJEJLSZHOL2H, factR4HMYPRYAO2N, factNFNYA4OADT6A, factUWAE2OEDMCIN, factQXDCL5UCQMD7, factQ4E6IB6JUAF3, fact557LHGXH5PTP, fact34QO44IDLWGE, factRS6LTXAZ2EPH, factZ4CK5H5YK6GQ, factTSBV2TN6ICES⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (583 : Nat).testBit i.val) :=
  Core.mk_realises 583 (dec_true fact3IVIHN3BXXGG) (dec_true factM7YI222OBAVN) (dec_true factATWGST4KQ2BJ) (dec_false factY6Z6IHY2JHEO) (dec_false factKJEJLSZHOL2H) (dec_false factR4HMYPRYAO2N) (dec_true factNFNYA4OADT6A) (dec_false factUWAE2OEDMCIN) (dec_false factQXDCL5UCQMD7) (dec_true factQ4E6IB6JUAF3) (dec_false fact557LHGXH5PTP) (dec_false fact34QO44IDLWGE) (dec_false factRS6LTXAZ2EPH) (dec_false factZ4CK5H5YK6GQ) (dec_false factTSBV2TN6ICES)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (583 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises161⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 583 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact3IVIHN3BXXGG)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factM7YI222OBAVN)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factATWGST4KQ2BJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factY6Z6IHY2JHEO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factKJEJLSZHOL2H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factR4HMYPRYAO2N)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factNFNYA4OADT6A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUWAE2OEDMCIN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factQXDCL5UCQMD7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factQ4E6IB6JUAF3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact557LHGXH5PTP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact34QO44IDLWGE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factRS6LTXAZ2EPH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factZ4CK5H5YK6GQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factTSBV2TN6ICES))
-- 111000100100010: sum(novak-space, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨factCPZRPZP5MAXZ, fact262IV3DSWCBC, factM3BONXGOEV65, factPYKSI2BSSOQP, fact6UJZTIDAOTVA, factWQU5KGYMVT5X, factKBAJ4U4YCFI6, factWFMDUOUPJRLW, fact7VNLPHK55RCC, factJK6BGIWGSOGU, factDFZN3V4FE6O5, factMOR7OJE6VJT6, factV72JATRNG3G4, factDUXGZCV4GF4Y, fact5TTX6ACXXTMT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (8775 : Nat).testBit i.val) :=
  Core.mk_realises 8775 (dec_true factCPZRPZP5MAXZ) (dec_true fact262IV3DSWCBC) (dec_true factM3BONXGOEV65) (dec_false factPYKSI2BSSOQP) (dec_false fact6UJZTIDAOTVA) (dec_false factWQU5KGYMVT5X) (dec_true factKBAJ4U4YCFI6) (dec_false factWFMDUOUPJRLW) (dec_false fact7VNLPHK55RCC) (dec_true factJK6BGIWGSOGU) (dec_false factDFZN3V4FE6O5) (dec_false factMOR7OJE6VJT6) (dec_false factV72JATRNG3G4) (dec_true factDUXGZCV4GF4Y) (dec_false fact5TTX6ACXXTMT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8775 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises163⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 8775 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factCPZRPZP5MAXZ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact262IV3DSWCBC)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factM3BONXGOEV65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factPYKSI2BSSOQP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6UJZTIDAOTVA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factWQU5KGYMVT5X)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKBAJ4U4YCFI6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factWFMDUOUPJRLW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact7VNLPHK55RCC)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factJK6BGIWGSOGU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factDFZN3V4FE6O5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factMOR7OJE6VJT6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factV72JATRNG3G4)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factDUXGZCV4GF4Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact5TTX6ACXXTMT))
-- 111110000100000: sum(plane, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact2MSOB2WP23CJ, factLOOWVHAOBRMG, factFYV5K2QK6POZ, factQC7N3SZLECEZ, factXOLOFRPP6WSJ, fact73Z7VCHXJIYQ, factNXKGMUPZLN2K, factOWSQRAHELV5Q, factYH57CTSFL4HB, factUINOINJCT4ZB, factEXJU2BOKCTNG, fact4Z3XEKTAZ4QA, factDBQSQCK2LU7S, factJWDOK6IDMZT3, factJM3ARJYWGLWJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (543 : Nat).testBit i.val) :=
  Core.mk_realises 543 (dec_true fact2MSOB2WP23CJ) (dec_true factLOOWVHAOBRMG) (dec_true factFYV5K2QK6POZ) (dec_true factQC7N3SZLECEZ) (dec_true factXOLOFRPP6WSJ) (dec_false fact73Z7VCHXJIYQ) (dec_false factNXKGMUPZLN2K) (dec_false factOWSQRAHELV5Q) (dec_false factYH57CTSFL4HB) (dec_true factUINOINJCT4ZB) (dec_false factEXJU2BOKCTNG) (dec_false fact4Z3XEKTAZ4QA) (dec_false factDBQSQCK2LU7S) (dec_false factJWDOK6IDMZT3) (dec_false factJM3ARJYWGLWJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (543 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises185⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 543 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2MSOB2WP23CJ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factLOOWVHAOBRMG)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factFYV5K2QK6POZ)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factQC7N3SZLECEZ)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factXOLOFRPP6WSJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact73Z7VCHXJIYQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factNXKGMUPZLN2K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factOWSQRAHELV5Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factYH57CTSFL4HB)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factUINOINJCT4ZB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factEXJU2BOKCTNG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact4Z3XEKTAZ4QA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factDBQSQCK2LU7S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJWDOK6IDMZT3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factJM3ARJYWGLWJ))
-- 111110001111101: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (TopologyByExample.KCSquare (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (¬(CountablyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.AnticompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (SequentialSpace (ℝ × ℝ)) ∧ (FrechetUrysohnSpace (ℝ × ℝ)) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ))) ∧ (TopologyByExample.CountablyTightSpace (ℝ × ℝ)) := ⟨Shared00.factZYUIJW5DLJU4, Shared00.factKMJLFUCVGH3W, Shared00.factRBBM5AYHLFVW, Shared00.fact7TK52FT7RFS5, Shared00.factJGEEAFF23WMM, Shared00.factWNG4EI44ISMV, Shared00.fact55C6O5O5UOHE, Shared00.fact2N7TAQLFBC2R, Shared00.factKNL3O56T6ZYZ, Shared00.fact6VLD7ODSNID2, Shared00.factPSKDHTQJSOP2, Shared00.factJE4TLVUAISST, Shared00.fact52SMZN62O4WC, Shared00.factZDJFG2ITOUN5, Shared00.factDE35XP5L76FF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (24351 : Nat).testBit i.val) :=
  Core.mk_realises 24351 (dec_true Shared00.factZYUIJW5DLJU4) (dec_true Shared00.factKMJLFUCVGH3W) (dec_true Shared00.factRBBM5AYHLFVW) (dec_true Shared00.fact7TK52FT7RFS5) (dec_true Shared00.factJGEEAFF23WMM) (dec_false Shared00.factWNG4EI44ISMV) (dec_false Shared00.fact55C6O5O5UOHE) (dec_false Shared00.fact2N7TAQLFBC2R) (dec_true Shared00.factKNL3O56T6ZYZ) (dec_true Shared00.fact6VLD7ODSNID2) (dec_true Shared00.factPSKDHTQJSOP2) (dec_true Shared00.factJE4TLVUAISST) (dec_true Shared00.fact52SMZN62O4WC) (dec_false Shared00.factZDJFG2ITOUN5) (dec_true Shared00.factDE35XP5L76FF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24351 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℝ × ℝ), inferInstance, realises195⟩
  | let smallEquiv := (equivShrink.{0} (ℝ × ℝ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℝ × ℝ), inferInstance, ?_⟩
    exact Core.mk_realises 24351 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factZYUIJW5DLJU4)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factKMJLFUCVGH3W)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.factRBBM5AYHLFVW)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact7TK52FT7RFS5)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.factJGEEAFF23WMM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factWNG4EI44ISMV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact55C6O5O5UOHE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact2N7TAQLFBC2R)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factKNL3O56T6ZYZ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6VLD7ODSNID2)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.factPSKDHTQJSOP2)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.factJE4TLVUAISST)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared00.fact52SMZN62O4WC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.factZDJFG2ITOUN5)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.factDE35XP5L76FF))
end TopologyByExample.Slices.WeakSeparation.Witnesses
