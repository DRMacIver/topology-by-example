/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Slices.WeakSeparation.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardNovakDouble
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TsabanDSpace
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev spKOLO5D6MUQ7C := (TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp4GDBPYXUQXU3 := (ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spBKIZA3T4AVGA := (TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spTVX6WJC6STVO := (TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev spKAEUK6AMCXH2 := (TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp2TY5IFMWGHCV := (OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp56MDKWF3K2LL := (TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)
private noncomputable abbrev spSFESEXFBFE62 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)
private noncomputable abbrev sp3GLJ3YDESTIG := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)
private noncomputable abbrev spNDPRGNKKGJEF := ℕ → TopologyByExample.OmegaOne
private theorem factRSAACJ7HGU4U : ¬(T1Space (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factNQS7ACWUXC3I : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factO3JCICK24BWX : ¬(TopologyByExample.KCSpace (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5SYPHLUR7BIO («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factQS6VBN324FVI : ¬(TopologyByExample.KCSquare (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5KASPFVMCWP5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factR54RTYMNJWRS : ¬(T2Space (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLIX4SJUFHPHB («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factTYXRIH5XVKOB : ¬(CompactSpace (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factTLLGBS5H6LSB : ¬(CountablyCompactSpace (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factMFRIY6AAJOGG : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogicHSOW4744KAQM _ _ Shared01.factVQ5GIDJ6W5ZE (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
private theorem factOLM6O3NRZ7HH : ¬(TopologyByExample.AnticompactSpace (sp3GLJ3YDESTIG)) :=
  propLogicEORSNBC7IGRK _ _ _ factMFRIY6AAJOGG («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factYKR5R2NMYMJT : LocallyCompactSpace (sp3GLJ3YDESTIG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7Y4STOSGZM5 Shared01.factGHN4NQ6N4QCF («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factYWWXFALAQE5V : ¬(TopologyByExample.CoherentSpace (sp3GLJ3YDESTIG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factJ4VXOOKTU3NJ : SequentialSpace (sp3GLJ3YDESTIG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRZ6D2UPSSEI6 Shared01.fact3HTB7IGT3E5M («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factKAI4QFNK4PRY : FrechetUrysohnSpace (sp3GLJ3YDESTIG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOIIZ77WWAGSE Shared01.factPNHK3FYS57ZE («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact5ZGM6E4VDHCU : FirstCountableTopology (sp3GLJ3YDESTIG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPQSDEJCIF27N Shared01.factRUZVTXBWQGZR («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factVG5OBQC6IJG2 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3GLJ3YDESTIG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOMSP3MZ5Z6RI («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem factN6YEPAR6TWG6 : TopologyByExample.CountablyTightSpace (sp3GLJ3YDESTIG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS74JABCRE3RR Shared01.fact4S7L3SVLW4L3 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact62YIYZHIBFQL : T1Space (sp56MDKWF3K2LL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7Q57PEG23H5F Shared01.factPYHMC7DFFWMN («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factF2BHX3K55T2U : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp56MDKWF3K2LL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factRGU2OS62IKOO : ¬(TopologyByExample.KCSpace (sp56MDKWF3K2LL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factALK6BL3BWI6Y : ¬(TopologyByExample.KCSquare (sp56MDKWF3K2LL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact7JW4CUGZDIGJ : ¬(T2Space (sp56MDKWF3K2LL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factPJYDNVJ7NME2 : ¬(CompactSpace (sp56MDKWF3K2LL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOCXCUL4UMFUA («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factTIZE66GXDMLA : ¬(CountablyCompactSpace (sp56MDKWF3K2LL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFGHRWP7KGHAL («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factUL5LOA4JD75X : ¬(TopologyByExample.AnticompactSpace (sp56MDKWF3K2LL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMFRIY6AAJOGG («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factS4JSZY4VGEOD : LocallyCompactSpace (sp56MDKWF3K2LL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factRGADNQGNXAYJ («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factMPV27RKX7SVY : ¬(TopologyByExample.CoherentSpace (sp56MDKWF3K2LL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factEQC3PNABZAOM : SequentialSpace (sp56MDKWF3K2LL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3HTB7IGT3E5M Shared01.factD7AODYR7TJ6E («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factKZG6RSYDJHHS : FrechetUrysohnSpace (sp56MDKWF3K2LL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPNHK3FYS57ZE Shared01.factTOWZTXYV4FJK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factP2FWLGVEQZIH : ¬(FirstCountableTopology (sp56MDKWF3K2LL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6GGYV7OHGJFK («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factB44DH52LEUUU : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogicHSOW4744KAQM _ _ Shared01.factKC6URO7TTYPP (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.Telophase)))
private theorem factJ63KXSGMP3QQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp56MDKWF3K2LL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factB44DH52LEUUU («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factWIYE6FJRAFNJ : TopologyByExample.CountablyTightSpace (sp56MDKWF3K2LL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4S7L3SVLW4L3 Shared01.fact52IPF6EIVBW3 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factYOFJQXMZC3YI : T1Space (spKOLO5D6MUQ7C) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7Q57PEG23H5F Shared01.fact7CDBCKZSSRDB («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factOL2KJ3LRN2IC : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spKOLO5D6MUQ7C)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factRVD6CQ2LJ2TI : ¬(TopologyByExample.KCSpace (spKOLO5D6MUQ7C)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factQNSFMHPZCY3X : ¬(TopologyByExample.KCSquare (spKOLO5D6MUQ7C)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factCEEUSUT7KHAS : ¬(T2Space (spKOLO5D6MUQ7C)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact2EGEL3A3TF7N : ¬(CompactSpace (spKOLO5D6MUQ7C)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJ4J5KBNPIA3G («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factS7MAJZLH7FF5 : CountablyCompactSpace (spKOLO5D6MUQ7C) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWDB7CVTS5JNY Shared01.factFBRTJFUGWGVU («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factOCZDX3UBC4QZ : ¬(TopologyByExample.AnticompactSpace (spKOLO5D6MUQ7C)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVT2VOVEA4UHB («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factDTWG6CQDNAJQ : LocallyCompactSpace (spKOLO5D6MUQ7C) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factQYRRPR7UHC2P («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factZNWK6IPFTKPL : ¬(TopologyByExample.CoherentSpace (spKOLO5D6MUQ7C)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact65JNB2FJCSIT : ¬(SequentialSpace (spKOLO5D6MUQ7C)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHJMBS5KAF5LJ («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factQDLGVG7L4LYC : ¬(FrechetUrysohnSpace (spKOLO5D6MUQ7C)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact6LDPBQEH53CI («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factUVCVGYAF42YU : ¬(FirstCountableTopology (spKOLO5D6MUQ7C)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJYDIGXIAGAR4 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factKZ4SOWOMZSRJ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spKOLO5D6MUQ7C)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQLOCQ6I3WDA2 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact44ZO7OYO2QLJ : ¬(TopologyByExample.CountablyTightSpace (spKOLO5D6MUQ7C)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact33XHREVDMBLX («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem factP4DB2U3SDVTT : T1Space (spSFESEXFBFE62) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factU54EA26I3X4O Shared01.fact7Q57PEG23H5F («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact7BE5R4N6CCWC : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spSFESEXFBFE62)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factRXCBUV7EMSQD : ¬(TopologyByExample.KCSpace (spSFESEXFBFE62)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factY247AEMSNWLS : ¬(TopologyByExample.KCSquare (spSFESEXFBFE62)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factWX43W3DBZ2WZ : ¬(T2Space (spSFESEXFBFE62)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factPACZ5RWQVZKN : ¬(CompactSpace (spSFESEXFBFE62)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factHTKASCAXUAQW : CountablyCompactSpace (spSFESEXFBFE62) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factV57I7D3BVCGR Shared01.factWDB7CVTS5JNY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factCFCBN4H5UQQE : ¬(TopologyByExample.AnticompactSpace (spSFESEXFBFE62)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAIFIQNAC3BXP («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact3QKAEEJDYP5F : LocallyCompactSpace (spSFESEXFBFE62) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAMM3WOYIQXUO Shared01.factGHN4NQ6N4QCF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factBFYZE2PQGQL3 : ¬(TopologyByExample.CoherentSpace (spSFESEXFBFE62)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factX64WLDA3HEIB : SequentialSpace (spSFESEXFBFE62) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYFQYRULYNLNE Shared01.fact3HTB7IGT3E5M («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factGTTSALI5T7CP : FrechetUrysohnSpace (spSFESEXFBFE62) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOFX6BM46PN5P Shared01.factPNHK3FYS57ZE («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factWH62555CTK2Y : FirstCountableTopology (spSFESEXFBFE62) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2ML4HJ65INST Shared01.factRUZVTXBWQGZR («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factDFY46GOH2ESJ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spSFESEXFBFE62)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factQUMOWYZBB2KK : TopologyByExample.CountablyTightSpace (spSFESEXFBFE62) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFUCKOBNC3I65 Shared01.fact4S7L3SVLW4L3 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem factHNEPNUURWDXE : T1Space (spTVX6WJC6STVO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7Q57PEG23H5F Shared01.factD64NVSAAUUNU («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factWIEFBUVI36YW : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spTVX6WJC6STVO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factNPWHHGV2DGW4 : ¬(TopologyByExample.KCSpace (spTVX6WJC6STVO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factC36FQIV6SRZ6 : ¬(TopologyByExample.KCSquare (spTVX6WJC6STVO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factYAVATG7MAGW2 : ¬(T2Space (spTVX6WJC6STVO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact47KHGNWEODRI : CompactSpace (spTVX6WJC6STVO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUF4TNMEGZRYT Shared01.fact7YDBE7P2X2UL («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factPIKP66DBOJRR : CountablyCompactSpace (spTVX6WJC6STVO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWDB7CVTS5JNY Shared01.factNBFTPUHCT7ZT («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factRL2VLWHQYU6G : ¬(TopologyByExample.AnticompactSpace (spTVX6WJC6STVO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLOYU2WM7R5RR («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factDT6HAFT25FTC : LocallyCompactSpace (spTVX6WJC6STVO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factHLU6RL7CL7DB («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factZRJBHB4XOQWP : ¬(TopologyByExample.CoherentSpace (spTVX6WJC6STVO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factOPQOM3MAV7YT : ¬(SequentialSpace (spTVX6WJC6STVO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factJGBECMYJR75V : ¬(FrechetUrysohnSpace (spTVX6WJC6STVO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factJ5AURAZDKMDV : ¬(FirstCountableTopology (spTVX6WJC6STVO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact5BE2MT6A2XMI : ¬(TopologyByExample.SequentiallyDiscreteSpace (spTVX6WJC6STVO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQ7GP24CUQXQL («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factDURQDQ3ADTCQ : ¬(TopologyByExample.CountablyTightSpace (spTVX6WJC6STVO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factSZCIBEHWSJG7 : T1Space (spBKIZA3T4AVGA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7Q57PEG23H5F Shared01.fact7GPQMHMZ2FWU («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2GRL5WAZDQ47 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spBKIZA3T4AVGA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJZNT3S4W6ALK : ¬(TopologyByExample.KCSpace (spBKIZA3T4AVGA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXCJDD2E2RUAD : ¬(TopologyByExample.KCSquare (spBKIZA3T4AVGA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPNMMGERFRRG2 : ¬(T2Space (spBKIZA3T4AVGA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factN73G3Q6CP2SY : CompactSpace (spBKIZA3T4AVGA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUF4TNMEGZRYT Shared01.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSNNVDD7SVVHU : CountablyCompactSpace (spBKIZA3T4AVGA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWDB7CVTS5JNY Shared01.fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHKNVQGH4FZHX : ¬(TopologyByExample.AnticompactSpace (spBKIZA3T4AVGA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIP46XCHZWT6H : LocallyCompactSpace (spBKIZA3T4AVGA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factRMX5KNSY5QWS («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factACRM6VMGOWO4 : ¬(TopologyByExample.CoherentSpace (spBKIZA3T4AVGA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factODUGYT7WUEUG : SequentialSpace (spBKIZA3T4AVGA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3HTB7IGT3E5M Shared01.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factCF637OMRJSMO : ¬(FrechetUrysohnSpace (spBKIZA3T4AVGA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRYU5PO3EIZDS : ¬(FirstCountableTopology (spBKIZA3T4AVGA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMAQN6F3OQRME : ¬(TopologyByExample.SequentiallyDiscreteSpace (spBKIZA3T4AVGA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBENKKLSLR7HI : TopologyByExample.CountablyTightSpace (spBKIZA3T4AVGA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4S7L3SVLW4L3 Shared01.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZVS44TFI735R : T1Space (sp2TY5IFMWGHCV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD64NVSAAUUNU Shared01.fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factB6VL56GH4JH6 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2TY5IFMWGHCV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factQFACNUHU3FWI : ¬(TopologyByExample.KCSpace (sp2TY5IFMWGHCV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factMHAAKHETW6JT : ¬(TopologyByExample.KCSquare (sp2TY5IFMWGHCV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factWIRTR7K3EU55 : ¬(T2Space (sp2TY5IFMWGHCV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factI4G7PWRSASGK : CompactSpace (sp2TY5IFMWGHCV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7YDBE7P2X2UL Shared01.factVBONXKV6KFI6 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact4P74GCSOEGKK : CountablyCompactSpace (sp2TY5IFMWGHCV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factNBFTPUHCT7ZT Shared01.fact64ZP2CD6CAZY («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factF4ALPU7N7HYC : ¬(TopologyByExample.AnticompactSpace (sp2TY5IFMWGHCV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factU4NBDMFZRUV4 : LocallyCompactSpace (sp2TY5IFMWGHCV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHLU6RL7CL7DB Shared01.factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factDZTVMLQW6KPD : TopologyByExample.CoherentSpace (sp2TY5IFMWGHCV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIYMLB3YAZGSF Shared01.factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact24QYSCELYJ4D : ¬(SequentialSpace (sp2TY5IFMWGHCV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factL23JENYYHJNE : ¬(FrechetUrysohnSpace (sp2TY5IFMWGHCV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factUPDVGF3ZVDMJ : ¬(FirstCountableTopology (sp2TY5IFMWGHCV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factQJJCE6SQDOK6 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2TY5IFMWGHCV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factSZPTPR5B7OJZ : ¬(TopologyByExample.CountablyTightSpace (sp2TY5IFMWGHCV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factX54RNKXBMYSB : T1Space (spKAEUK6AMCXH2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7GPQMHMZ2FWU Shared01.fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact7A4HLFUO7DGA : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spKAEUK6AMCXH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factLQPLHHMYEM3O : ¬(TopologyByExample.KCSpace (spKAEUK6AMCXH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factLYWLGCU4IW5K : ¬(TopologyByExample.KCSquare (spKAEUK6AMCXH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factAN3EK3QEBVWF : ¬(T2Space (spKAEUK6AMCXH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factOELIWDMJUT7R : CompactSpace (spKAEUK6AMCXH2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRC3FUE2NFOHG Shared01.factVBONXKV6KFI6 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factFMHPJYCGLMCO : CountablyCompactSpace (spKAEUK6AMCXH2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7MVMRALPLNRM Shared01.fact64ZP2CD6CAZY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factXD4WH7O6FQPI : ¬(TopologyByExample.AnticompactSpace (spKAEUK6AMCXH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact4NTCSUGIFUGZ : LocallyCompactSpace (spKAEUK6AMCXH2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRMX5KNSY5QWS Shared01.factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factZRWCIU33QHAQ : TopologyByExample.CoherentSpace (spKAEUK6AMCXH2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQWKCPFDIPXQP Shared01.factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factZKKHS6WPSPRR : SequentialSpace (spKAEUK6AMCXH2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVLPGSHHQMWD3 Shared01.factXVL5B4YGOJWQ («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factGTYOT4754X26 : ¬(FrechetUrysohnSpace (spKAEUK6AMCXH2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factXEY3MPBPEFEJ : ¬(FirstCountableTopology (spKAEUK6AMCXH2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact5FC4TSELZHUY : ¬(TopologyByExample.SequentiallyDiscreteSpace (spKAEUK6AMCXH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact4U2KU3FTUV4J : TopologyByExample.CountablyTightSpace (spKAEUK6AMCXH2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTEJQOTZ3D6ZQ Shared01.factBJHHYKRQOXFP («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factW4EJ2HTA32L2 : T1Space TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.t1Space
private theorem fact62UYFLW5EIRF : TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.anticompactSpace
private theorem factSOXBUAH5V3FB : TopologyByExample.KCSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact62UYFLW5EIRF factW4EJ2HTA32L2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factSWYYZXIM7KFP : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factSOXBUAH5V3FB (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem fact5NG3JPQEKZLF : TopologyByExample.KCSquare TopologyByExample.DoubleTightNovak.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factW4EJ2HTA32L2 fact62UYFLW5EIRF (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factGHGTJ32SIDWY : ¬(T2Space TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_t2Space
private theorem factC3SPC2FC4TOM : ¬(Finite TopologyByExample.DoubleTightNovak.Space) := TopologyByExample.DoubleTightNovak.not_finite
private theorem factYYEU2F6Y2ODB : ¬(CompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ fact62UYFLW5EIRF factC3SPC2FC4TOM (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factOE55R4CNLIVB : CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyCompactSpace
private theorem factJ3SJN6TYILOR : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic2ONNXVYZFURY _ _ fact62UYFLW5EIRF (fun _ ↦ «conditional_rule.anticompact-implies-well-filtered» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factXIGRG3ZZH4R6 : TopologyByExample.CoherentSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogic2ONNXVYZFURY _ _ fact62UYFLW5EIRF (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factZAAS2RRZ6ZPZ : ¬(LocallyCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic6HZANLTP7APJ _ _ _ _ _ factW4EJ2HTA32L2 factJ3SJN6TYILOR factXIGRG3ZZH4R6 factGHGTJ32SIDWY (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factLTH2DEZVRE63 : ¬(SeqCompactSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact62UYFLW5EIRF factC3SPC2FC4TOM (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factZ4NEFJGMIHJO : ¬(SequentialSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factOE55R4CNLIVB factLTH2DEZVRE63 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factTAPI7KAYYBOF : ¬(FrechetUrysohnSpace TopologyByExample.DoubleTightNovak.Space) :=
  propLogicHSOW4744KAQM _ _ factZ4NEFJGMIHJO (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factUAQNLLKJGEQ2 : ¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space) := mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleTightNovak_character))
private theorem factJKDRAKEZWUS6 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleTightNovak.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact62UYFLW5EIRF factW4EJ2HTA32L2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleTightNovak.Space)))
private theorem factDENPRG2XSBDQ : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space := TopologyByExample.DoubleTightNovak.countablyTightSpace
private theorem factNUVAJIEFCZTK : T1Space (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXI34CAZQAFIG Shared01.fact7GPQMHMZ2FWU («conditional_rule.sum-t1» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNX35Q27XRPC6 : TopologyByExample.UniqueSequentialLimitsSpace (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4YKVIIKZKCVQ Shared01.fact2IYCFLSKQY3X («conditional_rule.sum-unique-sequential-limits» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factO52VZAOYAJAD : TopologyByExample.KCSpace (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7QRV72SBPSBS Shared01.factKUKCSCERBFJS («conditional_rule.sum-kc-space» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPRFONKJLHRLA : TopologyByExample.KCSquare (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factNNHJFA5T7V2T Shared01.factSTALECPAC5S5 («conditional_rule.sum-kc-square» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMJAJN5GPABQL : T2Space (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3CRXJBS6UE5D Shared01.factBXZE7NGBNAYX («conditional_rule.sum-t2» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFILYRCKHBK22 : ¬(CompactSpace (sp4GDBPYXUQXU3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWJ64T4VAYIWW («conditional_rule.sum-compact» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factL3MWIA6GWWHW : CountablyCompactSpace (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCETBAPTNVU2N Shared01.fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUMLAVJOBU37H : ¬(TopologyByExample.AnticompactSpace (sp4GDBPYXUQXU3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5KAWVVZFBUTG : ¬(LocallyCompactSpace (sp4GDBPYXUQXU3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTBLA5VKRCGBM («conditional_rule.sum-locally-compact» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2F2FYRMYOEMJ : TopologyByExample.CoherentSpace (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEPF6EVEXYCKX Shared01.factQWKCPFDIPXQP («conditional_rule.sum-coherent» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factR7V7QPJNCUM4 : SequentialSpace (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factN6UXOI5CCHBL Shared01.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6TGLM5QMG32F : ¬(FrechetUrysohnSpace (sp4GDBPYXUQXU3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZNXXWJIK6C7W : ¬(FirstCountableTopology (sp4GDBPYXUQXU3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHU44H4YDMXAO : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4GDBPYXUQXU3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factD23SGYUJM2WF : TopologyByExample.CountablyTightSpace (sp4GDBPYXUQXU3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYWXRQ3DTHEYC Shared01.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (spNDPRGNKKGJEF)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factOXOX6XRNRREL : ¬(TopologyByExample.SequentiallyDiscreteSpace (spNDPRGNKKGJEF)) :=
  propLogicMWKKQGY7A2YT _ _ Shared01.factGKTP4QDCOAAG (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (spNDPRGNKKGJEF)))
-- 000000001011101: sum(odd-even, telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) := ⟨factRSAACJ7HGU4U, factNQS7ACWUXC3I, factO3JCICK24BWX, factQS6VBN324FVI, factR54RTYMNJWRS, factTYXRIH5XVKOB, factTLLGBS5H6LSB, factOLM6O3NRZ7HH, factYKR5R2NMYMJT, factYWWXFALAQE5V, factJ4VXOOKTU3NJ, factKAI4QFNK4PRY, fact5ZGM6E4VDHCU, factVG5OBQC6IJG2, factN6YEPAR6TWG6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)) = (fun i ↦ (23808 : Nat).testBit i.val) :=
  Core.mk_realises 23808 (dec_false factRSAACJ7HGU4U) (dec_false factNQS7ACWUXC3I) (dec_false factO3JCICK24BWX) (dec_false factQS6VBN324FVI) (dec_false factR54RTYMNJWRS) (dec_false factTYXRIH5XVKOB) (dec_false factTLLGBS5H6LSB) (dec_false factOLM6O3NRZ7HH) (dec_true factYKR5R2NMYMJT) (dec_false factYWWXFALAQE5V) (dec_true factJ4VXOOKTU3NJ) (dec_true factKAI4QFNK4PRY) (dec_true fact5ZGM6E4VDHCU) (dec_false factVG5OBQC6IJG2) (dec_true factN6YEPAR6TWG6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23808 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)), inferInstance, realises14⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)), inferInstance, ?_⟩
    exact Core.mk_realises 23808 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factRSAACJ7HGU4U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factNQS7ACWUXC3I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factO3JCICK24BWX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factQS6VBN324FVI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factR54RTYMNJWRS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factTYXRIH5XVKOB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factTLLGBS5H6LSB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factOLM6O3NRZ7HH)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factYKR5R2NMYMJT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factYWWXFALAQE5V)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factJ4VXOOKTU3NJ)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factKAI4QFNK4PRY)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact5ZGM6E4VDHCU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factVG5OBQC6IJG2)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factN6YEPAR6TWG6))
-- 100000001011001: sum(telophase, thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) := ⟨fact62YIYZHIBFQL, factF2BHX3K55T2U, factRGU2OS62IKOO, factALK6BL3BWI6Y, fact7JW4CUGZDIGJ, factPJYDNVJ7NME2, factTIZE66GXDMLA, factUL5LOA4JD75X, factS4JSZY4VGEOD, factMPV27RKX7SVY, factEQC3PNABZAOM, factKZG6RSYDJHHS, factP2FWLGVEQZIH, factJ63KXSGMP3QQ, factWIYE6FJRAFNJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)) = (fun i ↦ (19713 : Nat).testBit i.val) :=
  Core.mk_realises 19713 (dec_true fact62YIYZHIBFQL) (dec_false factF2BHX3K55T2U) (dec_false factRGU2OS62IKOO) (dec_false factALK6BL3BWI6Y) (dec_false fact7JW4CUGZDIGJ) (dec_false factPJYDNVJ7NME2) (dec_false factTIZE66GXDMLA) (dec_false factUL5LOA4JD75X) (dec_true factS4JSZY4VGEOD) (dec_false factMPV27RKX7SVY) (dec_true factEQC3PNABZAOM) (dec_true factKZG6RSYDJHHS) (dec_false factP2FWLGVEQZIH) (dec_false factJ63KXSGMP3QQ) (dec_true factWIYE6FJRAFNJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19713 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, realises79⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 19713 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact62YIYZHIBFQL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factF2BHX3K55T2U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factRGU2OS62IKOO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factALK6BL3BWI6Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7JW4CUGZDIGJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factPJYDNVJ7NME2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factTIZE66GXDMLA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUL5LOA4JD75X)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factS4JSZY4VGEOD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factMPV27RKX7SVY)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factEQC3PNABZAOM)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factKZG6RSYDJHHS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factP2FWLGVEQZIH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJ63KXSGMP3QQ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factWIYE6FJRAFNJ))
-- 100000101000000: sum(telophase, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨factYOFJQXMZC3YI, factOL2KJ3LRN2IC, factRVD6CQ2LJ2TI, factQNSFMHPZCY3X, factCEEUSUT7KHAS, fact2EGEL3A3TF7N, factS7MAJZLH7FF5, factOCZDX3UBC4QZ, factDTWG6CQDNAJQ, factZNWK6IPFTKPL, fact65JNB2FJCSIT, factQDLGVG7L4LYC, factUVCVGYAF42YU, factKZ4SOWOMZSRJ, fact44ZO7OYO2QLJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (321 : Nat).testBit i.val) :=
  Core.mk_realises 321 (dec_true factYOFJQXMZC3YI) (dec_false factOL2KJ3LRN2IC) (dec_false factRVD6CQ2LJ2TI) (dec_false factQNSFMHPZCY3X) (dec_false factCEEUSUT7KHAS) (dec_false fact2EGEL3A3TF7N) (dec_true factS7MAJZLH7FF5) (dec_false factOCZDX3UBC4QZ) (dec_true factDTWG6CQDNAJQ) (dec_false factZNWK6IPFTKPL) (dec_false fact65JNB2FJCSIT) (dec_false factQDLGVG7L4LYC) (dec_false factUVCVGYAF42YU) (dec_false factKZ4SOWOMZSRJ) (dec_false fact44ZO7OYO2QLJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (321 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises96⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factYOFJQXMZC3YI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factOL2KJ3LRN2IC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factRVD6CQ2LJ2TI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factQNSFMHPZCY3X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factCEEUSUT7KHAS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact2EGEL3A3TF7N)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factS7MAJZLH7FF5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factOCZDX3UBC4QZ)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factDTWG6CQDNAJQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factZNWK6IPFTKPL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact65JNB2FJCSIT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factQDLGVG7L4LYC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factUVCVGYAF42YU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factKZ4SOWOMZSRJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact44ZO7OYO2QLJ))
-- 100000101011101: sum(long-ray, telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) := ⟨factP4DB2U3SDVTT, fact7BE5R4N6CCWC, factRXCBUV7EMSQD, factY247AEMSNWLS, factWX43W3DBZ2WZ, factPACZ5RWQVZKN, factHTKASCAXUAQW, factCFCBN4H5UQQE, fact3QKAEEJDYP5F, factBFYZE2PQGQL3, factX64WLDA3HEIB, factGTTSALI5T7CP, factWH62555CTK2Y, factDFY46GOH2ESJ, factQUMOWYZBB2KK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)) = (fun i ↦ (23873 : Nat).testBit i.val) :=
  Core.mk_realises 23873 (dec_true factP4DB2U3SDVTT) (dec_false fact7BE5R4N6CCWC) (dec_false factRXCBUV7EMSQD) (dec_false factY247AEMSNWLS) (dec_false factWX43W3DBZ2WZ) (dec_false factPACZ5RWQVZKN) (dec_true factHTKASCAXUAQW) (dec_false factCFCBN4H5UQQE) (dec_true fact3QKAEEJDYP5F) (dec_false factBFYZE2PQGQL3) (dec_true factX64WLDA3HEIB) (dec_true factGTTSALI5T7CP) (dec_true factWH62555CTK2Y) (dec_false factDFY46GOH2ESJ) (dec_true factQUMOWYZBB2KK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23873 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)), inferInstance, realises100⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)), inferInstance, ?_⟩
    exact Core.mk_realises 23873 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factP4DB2U3SDVTT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact7BE5R4N6CCWC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factRXCBUV7EMSQD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factY247AEMSNWLS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factWX43W3DBZ2WZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factPACZ5RWQVZKN)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factHTKASCAXUAQW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factCFCBN4H5UQQE)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact3QKAEEJDYP5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factBFYZE2PQGQL3)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factX64WLDA3HEIB)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factGTTSALI5T7CP)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factWH62555CTK2Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factDFY46GOH2ESJ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factQUMOWYZBB2KK))
-- 100001101000000: sum(telophase, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (T1Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factHNEPNUURWDXE, factWIEFBUVI36YW, factNPWHHGV2DGW4, factC36FQIV6SRZ6, factYAVATG7MAGW2, fact47KHGNWEODRI, factPIKP66DBOJRR, factRL2VLWHQYU6G, factDT6HAFT25FTC, factZRJBHB4XOQWP, factOPQOM3MAV7YT, factJGBECMYJR75V, factJ5AURAZDKMDV, fact5BE2MT6A2XMI, factDURQDQ3ADTCQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (353 : Nat).testBit i.val) :=
  Core.mk_realises 353 (dec_true factHNEPNUURWDXE) (dec_false factWIEFBUVI36YW) (dec_false factNPWHHGV2DGW4) (dec_false factC36FQIV6SRZ6) (dec_false factYAVATG7MAGW2) (dec_true fact47KHGNWEODRI) (dec_true factPIKP66DBOJRR) (dec_false factRL2VLWHQYU6G) (dec_true factDT6HAFT25FTC) (dec_false factZRJBHB4XOQWP) (dec_false factOPQOM3MAV7YT) (dec_false factJGBECMYJR75V) (dec_false factJ5AURAZDKMDV) (dec_false fact5BE2MT6A2XMI) (dec_false factDURQDQ3ADTCQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (353 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises116⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 353 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factHNEPNUURWDXE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factWIEFBUVI36YW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factNPWHHGV2DGW4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factC36FQIV6SRZ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factYAVATG7MAGW2)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact47KHGNWEODRI)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factPIKP66DBOJRR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factRL2VLWHQYU6G)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factDT6HAFT25FTC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factZRJBHB4XOQWP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factOPQOM3MAV7YT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factJGBECMYJR75V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJ5AURAZDKMDV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact5BE2MT6A2XMI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factDURQDQ3ADTCQ))
-- 100001101010001: sum(telophase, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨factSZCIBEHWSJG7, fact2GRL5WAZDQ47, factJZNT3S4W6ALK, factXCJDD2E2RUAD, factPNMMGERFRRG2, factN73G3Q6CP2SY, factSNNVDD7SVVHU, factHKNVQGH4FZHX, factIP46XCHZWT6H, factACRM6VMGOWO4, factODUGYT7WUEUG, factCF637OMRJSMO, factRYU5PO3EIZDS, factMAQN6F3OQRME, factBENKKLSLR7HI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17761 : Nat).testBit i.val) :=
  Core.mk_realises 17761 (dec_true factSZCIBEHWSJG7) (dec_false fact2GRL5WAZDQ47) (dec_false factJZNT3S4W6ALK) (dec_false factXCJDD2E2RUAD) (dec_false factPNMMGERFRRG2) (dec_true factN73G3Q6CP2SY) (dec_true factSNNVDD7SVVHU) (dec_false factHKNVQGH4FZHX) (dec_true factIP46XCHZWT6H) (dec_false factACRM6VMGOWO4) (dec_true factODUGYT7WUEUG) (dec_false factCF637OMRJSMO) (dec_false factRYU5PO3EIZDS) (dec_false factMAQN6F3OQRME) (dec_true factBENKKLSLR7HI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17761 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises118⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17761 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factSZCIBEHWSJG7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact2GRL5WAZDQ47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factJZNT3S4W6ALK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factXCJDD2E2RUAD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factPNMMGERFRRG2)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factN73G3Q6CP2SY)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factSNNVDD7SVVHU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factHKNVQGH4FZHX)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factIP46XCHZWT6H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factACRM6VMGOWO4)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factODUGYT7WUEUG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factCF637OMRJSMO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factRYU5PO3EIZDS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factMAQN6F3OQRME)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factBENKKLSLR7HI))
-- 100001101011101: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (CountablyCompactSpace TopologyByExample.Telophase) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase)) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (SequentialSpace TopologyByExample.Telophase) ∧ (FrechetUrysohnSpace TopologyByExample.Telophase) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Telophase) := ⟨Shared01.fact7Q57PEG23H5F, Shared01.factKC6URO7TTYPP, Shared01.factAEWOEGVFGEJU, Shared01.factAD2KJKMTTW7M, Shared01.fact6SWG2XJ63KZB, Shared01.factUF4TNMEGZRYT, Shared01.factWDB7CVTS5JNY, factMFRIY6AAJOGG, Shared01.factGHN4NQ6N4QCF, Shared01.factVQ5GIDJ6W5ZE, Shared01.fact3HTB7IGT3E5M, Shared01.factPNHK3FYS57ZE, Shared01.factRUZVTXBWQGZR, factB44DH52LEUUU, Shared01.fact4S7L3SVLW4L3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (23905 : Nat).testBit i.val) :=
  Core.mk_realises 23905 (dec_true Shared01.fact7Q57PEG23H5F) (dec_false Shared01.factKC6URO7TTYPP) (dec_false Shared01.factAEWOEGVFGEJU) (dec_false Shared01.factAD2KJKMTTW7M) (dec_false Shared01.fact6SWG2XJ63KZB) (dec_true Shared01.factUF4TNMEGZRYT) (dec_true Shared01.factWDB7CVTS5JNY) (dec_false factMFRIY6AAJOGG) (dec_true Shared01.factGHN4NQ6N4QCF) (dec_false Shared01.factVQ5GIDJ6W5ZE) (dec_true Shared01.fact3HTB7IGT3E5M) (dec_true Shared01.factPNHK3FYS57ZE) (dec_true Shared01.factRUZVTXBWQGZR) (dec_false factB44DH52LEUUU) (dec_true Shared01.fact4S7L3SVLW4L3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23905 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Telophase), inferInstance, realises120⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Telophase)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Telophase), inferInstance, ?_⟩
    exact Core.mk_realises 23905 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact7Q57PEG23H5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.factKC6URO7TTYPP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.factAEWOEGVFGEJU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factAD2KJKMTTW7M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact6SWG2XJ63KZB)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factUF4TNMEGZRYT)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factWDB7CVTS5JNY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factMFRIY6AAJOGG)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factGHN4NQ6N4QCF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared01.factVQ5GIDJ6W5ZE)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact3HTB7IGT3E5M)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factPNHK3FYS57ZE)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.factRUZVTXBWQGZR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factB44DH52LEUUU)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact4S7L3SVLW4L3))
-- 100001101100000: sum(long-circle, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨factZVS44TFI735R, factB6VL56GH4JH6, factQFACNUHU3FWI, factMHAAKHETW6JT, factWIRTR7K3EU55, factI4G7PWRSASGK, fact4P74GCSOEGKK, factF4ALPU7N7HYC, factU4NBDMFZRUV4, factDZTVMLQW6KPD, fact24QYSCELYJ4D, factL23JENYYHJNE, factUPDVGF3ZVDMJ, factQJJCE6SQDOK6, factSZPTPR5B7OJZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (865 : Nat).testBit i.val) :=
  Core.mk_realises 865 (dec_true factZVS44TFI735R) (dec_false factB6VL56GH4JH6) (dec_false factQFACNUHU3FWI) (dec_false factMHAAKHETW6JT) (dec_false factWIRTR7K3EU55) (dec_true factI4G7PWRSASGK) (dec_true fact4P74GCSOEGKK) (dec_false factF4ALPU7N7HYC) (dec_true factU4NBDMFZRUV4) (dec_true factDZTVMLQW6KPD) (dec_false fact24QYSCELYJ4D) (dec_false factL23JENYYHJNE) (dec_false factUPDVGF3ZVDMJ) (dec_false factQJJCE6SQDOK6) (dec_false factSZPTPR5B7OJZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (865 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises121⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 865 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factZVS44TFI735R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factB6VL56GH4JH6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factQFACNUHU3FWI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factMHAAKHETW6JT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factWIRTR7K3EU55)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factI4G7PWRSASGK)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact4P74GCSOEGKK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factF4ALPU7N7HYC)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factU4NBDMFZRUV4)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factDZTVMLQW6KPD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact24QYSCELYJ4D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factL23JENYYHJNE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factUPDVGF3ZVDMJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factQJJCE6SQDOK6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factSZPTPR5B7OJZ))
-- 100001101110001: sum(franklin-compact, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) := ⟨factX54RNKXBMYSB, fact7A4HLFUO7DGA, factLQPLHHMYEM3O, factLYWLGCU4IW5K, factAN3EK3QEBVWF, factOELIWDMJUT7R, factFMHPJYCGLMCO, factXD4WH7O6FQPI, fact4NTCSUGIFUGZ, factZRWCIU33QHAQ, factZKKHS6WPSPRR, factGTYOT4754X26, factXEY3MPBPEFEJ, fact5FC4TSELZHUY, fact4U2KU3FTUV4J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (18273 : Nat).testBit i.val) :=
  Core.mk_realises 18273 (dec_true factX54RNKXBMYSB) (dec_false fact7A4HLFUO7DGA) (dec_false factLQPLHHMYEM3O) (dec_false factLYWLGCU4IW5K) (dec_false factAN3EK3QEBVWF) (dec_true factOELIWDMJUT7R) (dec_true factFMHPJYCGLMCO) (dec_false factXD4WH7O6FQPI) (dec_true fact4NTCSUGIFUGZ) (dec_true factZRWCIU33QHAQ) (dec_true factZKKHS6WPSPRR) (dec_false factGTYOT4754X26) (dec_false factXEY3MPBPEFEJ) (dec_false fact5FC4TSELZHUY) (dec_true fact4U2KU3FTUV4J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18273 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises123⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 18273 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factX54RNKXBMYSB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact7A4HLFUO7DGA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factLQPLHHMYEM3O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factLYWLGCU4IW5K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factAN3EK3QEBVWF)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factOELIWDMJUT7R)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factFMHPJYCGLMCO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXD4WH7O6FQPI)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact4NTCSUGIFUGZ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factZRWCIU33QHAQ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factZKKHS6WPSPRR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factGTYOT4754X26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factXEY3MPBPEFEJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact5FC4TSELZHUY)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact4U2KU3FTUV4J))
-- 111100110100011: double-tight-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (T1Space TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.DoubleTightNovak.Space) ∧ (¬(T2Space TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(CompactSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleTightNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleTightNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleTightNovak.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space) := ⟨factW4EJ2HTA32L2, factSWYYZXIM7KFP, factSOXBUAH5V3FB, fact5NG3JPQEKZLF, factGHGTJ32SIDWY, factYYEU2F6Y2ODB, factOE55R4CNLIVB, fact62UYFLW5EIRF, factZAAS2RRZ6ZPZ, factXIGRG3ZZH4R6, factZ4NEFJGMIHJO, factTAPI7KAYYBOF, factUAQNLLKJGEQ2, factJKDRAKEZWUS6, factDENPRG2XSBDQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.DoubleTightNovak.Space) = (fun i ↦ (25295 : Nat).testBit i.val) :=
  Core.mk_realises 25295 (dec_true factW4EJ2HTA32L2) (dec_true factSWYYZXIM7KFP) (dec_true factSOXBUAH5V3FB) (dec_true fact5NG3JPQEKZLF) (dec_false factGHGTJ32SIDWY) (dec_false factYYEU2F6Y2ODB) (dec_true factOE55R4CNLIVB) (dec_true fact62UYFLW5EIRF) (dec_false factZAAS2RRZ6ZPZ) (dec_true factXIGRG3ZZH4R6) (dec_false factZ4NEFJGMIHJO) (dec_false factTAPI7KAYYBOF) (dec_false factUAQNLLKJGEQ2) (dec_true factJKDRAKEZWUS6) (dec_true factDENPRG2XSBDQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25295 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleTightNovak.Space), inferInstance, realises184⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleTightNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleTightNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 25295 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factW4EJ2HTA32L2)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factSWYYZXIM7KFP)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factSOXBUAH5V3FB)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact5NG3JPQEKZLF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factGHGTJ32SIDWY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factYYEU2F6Y2ODB)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factOE55R4CNLIVB)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact62UYFLW5EIRF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factZAAS2RRZ6ZPZ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factXIGRG3ZZH4R6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factZ4NEFJGMIHJO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTAPI7KAYYBOF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factUAQNLLKJGEQ2)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factJKDRAKEZWUS6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factDENPRG2XSBDQ))
-- 111110100110001: sum(omega-one-power, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨factNUVAJIEFCZTK, factNX35Q27XRPC6, factO52VZAOYAJAD, factPRFONKJLHRLA, factMJAJN5GPABQL, factFILYRCKHBK22, factL3MWIA6GWWHW, factUMLAVJOBU37H, fact5KAWVVZFBUTG, fact2F2FYRMYOEMJ, factR7V7QPJNCUM4, fact6TGLM5QMG32F, factZNXXWJIK6C7W, factHU44H4YDMXAO, factD23SGYUJM2WF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18015 : Nat).testBit i.val) :=
  Core.mk_realises 18015 (dec_true factNUVAJIEFCZTK) (dec_true factNX35Q27XRPC6) (dec_true factO52VZAOYAJAD) (dec_true factPRFONKJLHRLA) (dec_true factMJAJN5GPABQL) (dec_false factFILYRCKHBK22) (dec_true factL3MWIA6GWWHW) (dec_false factUMLAVJOBU37H) (dec_false fact5KAWVVZFBUTG) (dec_true fact2F2FYRMYOEMJ) (dec_true factR7V7QPJNCUM4) (dec_false fact6TGLM5QMG32F) (dec_false factZNXXWJIK6C7W) (dec_false factHU44H4YDMXAO) (dec_true factD23SGYUJM2WF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18015 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises202⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18015 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factNUVAJIEFCZTK)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factNX35Q27XRPC6)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factO52VZAOYAJAD)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factPRFONKJLHRLA)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factMJAJN5GPABQL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factFILYRCKHBK22)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factL3MWIA6GWWHW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUMLAVJOBU37H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact5KAWVVZFBUTG)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact2F2FYRMYOEMJ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factR7V7QPJNCUM4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact6TGLM5QMG32F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factZNXXWJIK6C7W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factHU44H4YDMXAO)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factD23SGYUJM2WF))
-- 111110100111101: omega-one-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (T1Space (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (ℕ → TopologyByExample.OmegaOne)) ∧ (T2Space (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (SequentialSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FrechetUrysohnSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.OmegaOne)) := ⟨Shared01.factXI34CAZQAFIG, Shared01.fact4YKVIIKZKCVQ, Shared01.fact7QRV72SBPSBS, Shared01.factNNHJFA5T7V2T, Shared01.fact3CRXJBS6UE5D, Shared01.factWJ64T4VAYIWW, Shared01.factCETBAPTNVU2N, Shared01.fact76FILLIHNAJM, Shared01.factTBLA5VKRCGBM, Shared01.factEPF6EVEXYCKX, Shared01.factN6UXOI5CCHBL, Shared01.factZCNBX3WFZOTG, Shared01.factC6NCEH3RY3P6, factOXOX6XRNRREL, Shared01.factYWXRQ3DTHEYC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow (ℕ → TopologyByExample.OmegaOne) = (fun i ↦ (24159 : Nat).testBit i.val) :=
  Core.mk_realises 24159 (dec_true Shared01.factXI34CAZQAFIG) (dec_true Shared01.fact4YKVIIKZKCVQ) (dec_true Shared01.fact7QRV72SBPSBS) (dec_true Shared01.factNNHJFA5T7V2T) (dec_true Shared01.fact3CRXJBS6UE5D) (dec_false Shared01.factWJ64T4VAYIWW) (dec_true Shared01.factCETBAPTNVU2N) (dec_false Shared01.fact76FILLIHNAJM) (dec_false Shared01.factTBLA5VKRCGBM) (dec_true Shared01.factEPF6EVEXYCKX) (dec_true Shared01.factN6UXOI5CCHBL) (dec_true Shared01.factZCNBX3WFZOTG) (dec_true Shared01.factC6NCEH3RY3P6) (dec_false factOXOX6XRNRREL) (dec_true Shared01.factYWXRQ3DTHEYC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24159 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℕ → TopologyByExample.OmegaOne), inferInstance, realises204⟩
  | let smallEquiv := (equivShrink.{0} (ℕ → TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℕ → TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 24159 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factXI34CAZQAFIG)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact4YKVIIKZKCVQ)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact7QRV72SBPSBS)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.factNNHJFA5T7V2T)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.fact3CRXJBS6UE5D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factWJ64T4VAYIWW)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factCETBAPTNVU2N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact76FILLIHNAJM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factTBLA5VKRCGBM)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factEPF6EVEXYCKX)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factN6UXOI5CCHBL)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factZCNBX3WFZOTG)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.factC6NCEH3RY3P6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOXOX6XRNRREL)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factYWXRQ3DTHEYC))
end TopologyByExample.Slices.WeakSeparation.Witnesses
