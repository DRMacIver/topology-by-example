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
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CrossFan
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
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverMoreReal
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp5R3OWSVDTYZX := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev spD5GRUEKW66JD := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spE4H4DY53QALT := (TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)
private noncomputable abbrev spZ7MNBHCRDYT2 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp3MDONCPYEDEL := TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne
private noncomputable abbrev sp4SXITB3T6LGR := (TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev spC4XZA3B7CSK3 := (TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev spT2N7UPHWPVWF := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)
private noncomputable abbrev spGKN5ZPJ7HNM7 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)
private noncomputable abbrev sp7K37QO3KEPCW := (TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev spYWFJCDWG5HEJ := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private theorem factSMRIPBWSNAO3 : ¬(T1Space (spGKN5ZPJ7HNM7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factK6HEVJWJRAIP : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spGKN5ZPJ7HNM7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factFL4PCKLF3XTZ : ¬(TopologyByExample.KCSpace (spGKN5ZPJ7HNM7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5SYPHLUR7BIO («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factY2QHVEZKSOSO : ¬(TopologyByExample.KCSquare (spGKN5ZPJ7HNM7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5KASPFVMCWP5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact4YBJZWTKJPUB : ¬(T2Space (spGKN5ZPJ7HNM7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ2I2K6HPIHNT («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact4RXUOTDU4LTD : ¬(CompactSpace (spGKN5ZPJ7HNM7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPEZDQN7TWYOS («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factCK3MMOUSWRYT : ¬(CountablyCompactSpace (spGKN5ZPJ7HNM7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRTFUNHT5CE3P («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factXBX6274MZB6N : ¬(TopologyByExample.AnticompactSpace (spGKN5ZPJ7HNM7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPHPIKSXMJFRL («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact3LOP5QXVB44B : ¬(LocallyCompactSpace (spGKN5ZPJ7HNM7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factYUMMAAXPQYKM («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factQDWCKI2RYESF : TopologyByExample.CoherentSpace (spGKN5ZPJ7HNM7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGMATBEDAX3GM Shared01.factGZ5Y6SQQPU2G («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factOLMNWPXWW7LW : SequentialSpace TopologyByExample.CrossFan :=
  propLogic2ONNXVYZFURY _ _ Shared01.factTA6DZEQZKHY6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CrossFan)))
private theorem factLZNIDU7ZH4A5 : SequentialSpace (spGKN5ZPJ7HNM7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRZ6D2UPSSEI6 factOLMNWPXWW7LW («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact53AH7O4XK6UG : FrechetUrysohnSpace (spGKN5ZPJ7HNM7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOIIZ77WWAGSE Shared01.factTA6DZEQZKHY6 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factHJXBPUKK2NQA : ¬(FirstCountableTopology (spGKN5ZPJ7HNM7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJDTWHRIDF4FV («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factAXANKX2HHOCS : ¬(TopologyByExample.SequentiallyDiscreteSpace (spGKN5ZPJ7HNM7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact63B2PFLPZWFN («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factAPLFSVNDWEOY : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan :=
  propLogicOVQ5B3QYRHE2 _ _ factOLMNWPXWW7LW (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CrossFan)))
private theorem fact4RFQJAPXXCWJ : TopologyByExample.CountablyTightSpace (spGKN5ZPJ7HNM7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS74JABCRE3RR factAPLFSVNDWEOY («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem factF53G6CRJLOHQ : ¬(T1Space (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factXM77SH7YP5WY : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factFHX7HRHICLUQ : ¬(TopologyByExample.KCSpace (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5SYPHLUR7BIO («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factNMJYVDVNWCTN : ¬(TopologyByExample.KCSquare (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5KASPFVMCWP5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factGILNBEO5EYVY : ¬(T2Space (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLIX4SJUFHPHB («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factNO2PSZVC5IAJ : ¬(CompactSpace (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factXXFFFGMKVUZA : ¬(CountablyCompactSpace (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factHIHVUUED7ZRH : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogicHSOW4744KAQM _ _ Shared01.fact6GGYV7OHGJFK (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem factCPVNDLAP62W7 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.ThomasPlank) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.fact2MCJYAU6X46K factHIHVUUED7ZRH (fun _ _ ↦ «conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem factB62Q7EFMJXBM : ¬(TopologyByExample.AnticompactSpace (spT2N7UPHWPVWF)) :=
  propLogicEORSNBC7IGRK _ _ _ factCPVNDLAP62W7 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact4SSQ6WDRVJLY : LocallyCompactSpace (spT2N7UPHWPVWF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7Y4STOSGZM5 Shared01.factRGADNQGNXAYJ («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact23W6SGF5BXK4 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factCUNXPQOJBMVZ (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact2WECENXVS2IS : TopologyByExample.CoherentSpace (spT2N7UPHWPVWF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGMATBEDAX3GM fact23W6SGF5BXK4 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factZOJXEWVL76AB : SequentialSpace (spT2N7UPHWPVWF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRZ6D2UPSSEI6 Shared01.factD7AODYR7TJ6E («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact5CP2KKW7CJU5 : FrechetUrysohnSpace (spT2N7UPHWPVWF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOIIZ77WWAGSE Shared01.factTOWZTXYV4FJK («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact4MUKAOTHEROD : ¬(FirstCountableTopology (spT2N7UPHWPVWF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact6GGYV7OHGJFK («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factOC7GMHR6BOP5 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spT2N7UPHWPVWF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOMSP3MZ5Z6RI («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem factZCIBAICPRTVB : TopologyByExample.CountablyTightSpace (spT2N7UPHWPVWF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS74JABCRE3RR Shared01.fact52IPF6EIVBW3 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact6L3HSQ5NPIDO : T1Space (sp7K37QO3KEPCW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPYHMC7DFFWMN Shared01.fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factI2MT6YUOZMTR : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7K37QO3KEPCW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factGQRYBZRAQMFX : ¬(TopologyByExample.KCSpace (sp7K37QO3KEPCW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact2BFWESUZJSZB : ¬(TopologyByExample.KCSquare (sp7K37QO3KEPCW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factPJYDOWGW4JET : ¬(T2Space (sp7K37QO3KEPCW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factH2JQM5YOB5D2 : ¬(CompactSpace (sp7K37QO3KEPCW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOCXCUL4UMFUA («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factNA6EIIL7CTPE : ¬(CountablyCompactSpace (sp7K37QO3KEPCW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFGHRWP7KGHAL («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factCCBSNIZJALNS : ¬(TopologyByExample.AnticompactSpace (sp7K37QO3KEPCW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factBN3GVB4RKR2S : LocallyCompactSpace (sp7K37QO3KEPCW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRGADNQGNXAYJ Shared01.factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factDJD4SLTQFH6N : TopologyByExample.CoherentSpace (sp7K37QO3KEPCW) :=
  propLogicWZFWVUAVDWQS _ _ _ fact23W6SGF5BXK4 Shared01.factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact6VB2ITXUT2U2 : SequentialSpace (sp7K37QO3KEPCW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7AODYR7TJ6E Shared01.factXVL5B4YGOJWQ («conditional_rule.sum-sequential» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factKZKOHX3VZBLI : FrechetUrysohnSpace (sp7K37QO3KEPCW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTOWZTXYV4FJK Shared01.factOY5T6T3OIK6K («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factKKWAYDFGGV3S : ¬(FirstCountableTopology (sp7K37QO3KEPCW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6GGYV7OHGJFK («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem factWXNGL3SZBCHA : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7K37QO3KEPCW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact2SBFRGSHOM26 : TopologyByExample.CountablyTightSpace (sp7K37QO3KEPCW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact52IPF6EIVBW3 Shared01.factBJHHYKRQOXFP («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact2STQGIG6BU2E : T1Space (spD5GRUEKW66JD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.fact7CDBCKZSSRDB («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factGZLMGIOYKAOZ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spD5GRUEKW66JD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factRMV6RWVA3A3K : ¬(TopologyByExample.KCSpace (spD5GRUEKW66JD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem fact3CWHF5V3ICFN : ¬(TopologyByExample.KCSquare (spD5GRUEKW66JD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factJMYXLVCAIH36 : ¬(T2Space (spD5GRUEKW66JD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factTUYQKTJ3LX2N : ¬(CompactSpace (spD5GRUEKW66JD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ4J5KBNPIA3G («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factXZOD4ULCIPLS : CountablyCompactSpace (spD5GRUEKW66JD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact64ZP2CD6CAZY Shared01.factFBRTJFUGWGVU («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factA2BTWAZLQWNN : ¬(TopologyByExample.AnticompactSpace (spD5GRUEKW66JD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factWN7G7EJSM4UG : LocallyCompactSpace (spD5GRUEKW66JD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNJH7ZYBPV7CA Shared01.factQYRRPR7UHC2P («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factBTKGR7VPDLO2 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
private theorem factGBQVSRHQAHIA : RegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicXNMFIWURJSDA _ _ _ _ Shared01.factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem factJMO6A54OSSGO : RegularSpace (sp3MDONCPYEDEL) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact6ISFOM6UJPYQ factGBQVSRHQAHIA (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factABZ7R25XLY4J : TopologyByExample.CoherentSpace (sp3MDONCPYEDEL) :=
  propLogicOVQ5B3QYRHE2 _ _ factJMO6A54OSSGO (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (sp3MDONCPYEDEL)))
private theorem fact5LEUCSAS4W5J : TopologyByExample.CoherentSpace (spD5GRUEKW66JD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBJ47GC5MPJOY factABZ7R25XLY4J («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factANJVN7TBK3LV : ¬(SequentialSpace (spD5GRUEKW66JD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHJMBS5KAF5LJ («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factATOB72CW5UBD : ¬(FrechetUrysohnSpace (spD5GRUEKW66JD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6LDPBQEH53CI («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factG27HZQY5S6IG : ¬(FirstCountableTopology (spD5GRUEKW66JD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJYDIGXIAGAR4 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factU7FADLUQDNS7 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spD5GRUEKW66JD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factPJI2TQ7ZY44H : ¬(TopologyByExample.CountablyTightSpace (spD5GRUEKW66JD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact33XHREVDMBLX («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (sp3MDONCPYEDEL)))
private theorem factX23A7VJYSPQF : T1Space (sp5R3OWSVDTYZX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFQRKGSYNHZJO Shared01.fact2LC337DV4JBQ («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factICY7LZOGABLF : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5R3OWSVDTYZX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJEIEXDF5JTI4 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factIKUZZDSWHJBN : ¬(TopologyByExample.KCSpace (sp5R3OWSVDTYZX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPSVK5QSK3LJM («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem fact5W7DKXUJECTH : ¬(TopologyByExample.KCSquare (sp5R3OWSVDTYZX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVVBTSXAOKWOL («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem fact3CBMTHLHRULH : ¬(T2Space (sp5R3OWSVDTYZX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXADZFMRSBHYK («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factPR3XBHAASMQM : ¬(CompactSpace (sp5R3OWSVDTYZX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBR25R5OFU6NR («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factESLRR3NO6WT7 : CountablyCompactSpace (sp5R3OWSVDTYZX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUNHH6USWRCSQ Shared01.factQWPGVENSVXXN («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factJSIMLCTAR7M2 : ¬(TopologyByExample.AnticompactSpace (sp5R3OWSVDTYZX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factFWDFTQSTJZPX : LocallyCompactSpace (sp5R3OWSVDTYZX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATETZAZUYSY6 Shared01.factR3G5VQ2HY4ES («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem fact27IL3LFV5NWT : TopologyByExample.CoherentSpace (sp5R3OWSVDTYZX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRUUOG2ZQSKRU Shared01.factRHHB35TI3ICM («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factSRN2XRFV4BNG : SequentialSpace (sp5R3OWSVDTYZX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDCC4QNC222MC Shared01.factWEXRBXDRQQ7M («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factZD5A35CO5XAK : FrechetUrysohnSpace (spYWFJCDWG5HEJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOFX6BM46PN5P Shared01.factOY5T6T3OIK6K («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factC7RIDTJSTHFO : FrechetUrysohnSpace (sp5R3OWSVDTYZX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2F43EBUMJVVB factZD5A35CO5XAK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factEOUFY3FXJ3SN : ¬(FirstCountableTopology (sp5R3OWSVDTYZX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem fact5LRTBCQZRX5M : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5R3OWSVDTYZX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factVLVDB7J7XHXS : TopologyByExample.CountablyTightSpace (sp5R3OWSVDTYZX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factB5EROFDRKRVN Shared01.factFUVVYXIL3RNC («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spYWFJCDWG5HEJ)))
private theorem factA7DHFIA3CXNC : ¬(TopologyByExample.AnticompactSpace (spYWFJCDWG5HEJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factMFNIIQW5PQBH : FirstCountableTopology (spYWFJCDWG5HEJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2ML4HJ65INST Shared01.factJ476K57ZPHUB («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factCV5VEZOIYII2 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spYWFJCDWG5HEJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factUCHUWW5352FP : T1Space (spZ7MNBHCRDYT2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7Q57PEG23H5F Shared01.factFQRKGSYNHZJO («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZDCJG6OHYACJ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spZ7MNBHCRDYT2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6PSAEB3WBFX5 : ¬(TopologyByExample.KCSpace (spZ7MNBHCRDYT2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3NCBSJYI6UXO : ¬(TopologyByExample.KCSquare (spZ7MNBHCRDYT2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factTH6NXDMJTJVA : ¬(T2Space (spZ7MNBHCRDYT2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factOE7OBHPXKHO3 : CompactSpace (spZ7MNBHCRDYT2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUF4TNMEGZRYT Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQD7UO2VYR6TX : CountablyCompactSpace (spZ7MNBHCRDYT2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWDB7CVTS5JNY Shared01.factUNHH6USWRCSQ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factGOQ7AT5TSFIB : ¬(TopologyByExample.AnticompactSpace (spZ7MNBHCRDYT2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factAHLIW2UNOABC : LocallyCompactSpace (spZ7MNBHCRDYT2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factATETZAZUYSY6 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4TMZCZMAXOHE : ¬(TopologyByExample.CoherentSpace (spZ7MNBHCRDYT2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factAYJ4P6AERBP6 : SequentialSpace (spZ7MNBHCRDYT2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3HTB7IGT3E5M Shared01.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factGC7REKAH32LC : FrechetUrysohnSpace (spZ7MNBHCRDYT2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPNHK3FYS57ZE Shared01.fact2F43EBUMJVVB («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factTUQ4E2QO56L4 : ¬(FirstCountableTopology (spZ7MNBHCRDYT2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7EXAUCXAZJ4N : ¬(TopologyByExample.SequentiallyDiscreteSpace (spZ7MNBHCRDYT2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factOZYXBLF7UB6G : TopologyByExample.CountablyTightSpace (spZ7MNBHCRDYT2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4S7L3SVLW4L3 Shared01.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXC3E4FPEGOIE : T1Space (sp4SXITB3T6LGR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6Z42ATX3NRRR Shared01.fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact62QGFA3PTLDN : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4SXITB3T6LGR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact73DW3Y5E4RUM : ¬(TopologyByExample.KCSpace (sp4SXITB3T6LGR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factA3QX42AYZAZQ : ¬(TopologyByExample.KCSquare (sp4SXITB3T6LGR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factVSDAP6SLJYNU : ¬(T2Space (sp4SXITB3T6LGR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factXO6O4CIFCVYH : CompactSpace (sp4SXITB3T6LGR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factM6I5SVIYE4CE Shared01.factVBONXKV6KFI6 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factL5IWAEXL4IB4 : CountablyCompactSpace (sp4SXITB3T6LGR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJNUMWS4ACYTZ Shared01.fact64ZP2CD6CAZY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factMKPVZL6Y7J23 : ¬(TopologyByExample.AnticompactSpace (sp4SXITB3T6LGR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factPTOU2OUULBUM : LocallyCompactSpace (sp4SXITB3T6LGR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVBDBNNSAJO4U Shared01.factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factQCNGHRGOS5UX : TopologyByExample.CoherentSpace (sp4SXITB3T6LGR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact23B6WOW5W3JH Shared01.factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factA7R3ELC2HOFK : ¬(SequentialSpace (sp4SXITB3T6LGR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factOXAAVIWQG7RQ : ¬(FrechetUrysohnSpace (sp4SXITB3T6LGR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factO6GOLE4SM3J4 : ¬(FirstCountableTopology (sp4SXITB3T6LGR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factGO6CHI2FFUP6 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4SXITB3T6LGR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factAMMUEQML23D5 : TopologyByExample.CountablyTightSpace (sp4SXITB3T6LGR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVM3IHNA7RER4 Shared01.factBJHHYKRQOXFP («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factRPQFGRIQAKEP : T1Space (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFQRKGSYNHZJO Shared01.fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factZ2S42FBBBAPL : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spC4XZA3B7CSK3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factGMW4DFKEN44V : ¬(TopologyByExample.KCSpace (spC4XZA3B7CSK3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factJIQQEHPTVELS : ¬(TopologyByExample.KCSquare (spC4XZA3B7CSK3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factGGXKPDDMAIGG : ¬(T2Space (spC4XZA3B7CSK3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factYNWW3KTG33NC : CompactSpace (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factVBONXKV6KFI6 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factBLSWTQQ5LGKG : CountablyCompactSpace (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUNHH6USWRCSQ Shared01.fact64ZP2CD6CAZY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factOISPT7B6MUN5 : ¬(TopologyByExample.AnticompactSpace (spC4XZA3B7CSK3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factDEPIRL2NJMT4 : LocallyCompactSpace (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATETZAZUYSY6 Shared01.factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factUVNZRFXYJPSK : TopologyByExample.CoherentSpace (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRUUOG2ZQSKRU Shared01.factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factCZOEC33SIBAT : SequentialSpace (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDCC4QNC222MC Shared01.factXVL5B4YGOJWQ («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factPO5AZSO7QREN : FrechetUrysohnSpace (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2F43EBUMJVVB Shared01.factOY5T6T3OIK6K («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factT5GOZN67FWEW : ¬(FirstCountableTopology (spC4XZA3B7CSK3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factOQKV6T4RNX5Y : ¬(TopologyByExample.SequentiallyDiscreteSpace (spC4XZA3B7CSK3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factFJY3M4Q3RVZQ : TopologyByExample.CountablyTightSpace (spC4XZA3B7CSK3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factB5EROFDRKRVN Shared01.factBJHHYKRQOXFP («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem factJIUDZSP64YTD : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factLKZPJWI7YIKM (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem factQHZKC2YJ7E44 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ThomasPlank :=
  propLogic2ONNXVYZFURY _ _ factJIUDZSP64YTD (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)))
private theorem fact3SSAPHYHYBBV : TopologyByExample.KCSquare TopologyByExample.ThomasPlank :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factLKZPJWI7YIKM (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.ThomasPlank)))
private theorem factT7HWQPNYRSWK : Cardinal.mk TopologyByExample.ThomasPlank = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.thomasPlank
private theorem factVQ7S7JYKR6IG : ¬(TopologyByExample.RealcompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.CoverMore.thomas
private theorem factQVQJW5WQJEEU : ¬(DiscreteTopology TopologyByExample.ThomasPlank) :=
  propLogicYBXLQPAK6EFF _ _ _ factT7HWQPNYRSWK factVQ7S7JYKR6IG (fun _ h2 ↦ «conditional_rule.discrete-cardinality-c-implies-realcompact» (X := (TopologyByExample.ThomasPlank)) (h2 := h2))
private theorem factCP265OODULC3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasPlank) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared01.factTOWZTXYV4FJK factQVQJW5WQJEEU (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ThomasPlank)))
private theorem factFBGWPWMGAA5L : T1Space (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFQRKGSYNHZJO Shared01.factXI34CAZQAFIG («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factHR5NBOU4MMMW : TopologyByExample.UniqueSequentialLimitsSpace (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMJG6TEXBS6CD Shared01.fact4YKVIIKZKCVQ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factUZ4IS7V7IOOK : TopologyByExample.KCSpace (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factABUYPPR4VQML Shared01.fact7QRV72SBPSBS («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factQ4ORN2B2XOT3 : TopologyByExample.KCSquare (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6W7KAJ5CYZNV Shared01.factNNHJFA5T7V2T («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factJOS7GE6UN5UF : T2Space (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCYRCHJDVSCFT Shared01.fact3CRXJBS6UE5D («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factHCBGDW7GLVJB : ¬(CompactSpace (spE4H4DY53QALT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWJ64T4VAYIWW («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factPYWP76RZWJFD : CountablyCompactSpace (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUNHH6USWRCSQ Shared01.factCETBAPTNVU2N («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factUN6FMOYR7GYA : ¬(TopologyByExample.AnticompactSpace (spE4H4DY53QALT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factSIXVX6X4BOGK : ¬(LocallyCompactSpace (spE4H4DY53QALT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTBLA5VKRCGBM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact7QZEGM4DJV6S : TopologyByExample.CoherentSpace (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRUUOG2ZQSKRU Shared01.factEPF6EVEXYCKX («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact4ULGYRGO6ZHR : SequentialSpace (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDCC4QNC222MC Shared01.factN6UXOI5CCHBL («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factJXYV4ED23UZ6 : FrechetUrysohnSpace (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2F43EBUMJVVB Shared01.factZCNBX3WFZOTG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factGA44VQ5OZOOP : ¬(FirstCountableTopology (spE4H4DY53QALT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factQWZQX52LOZFN : ¬(TopologyByExample.SequentiallyDiscreteSpace (spE4H4DY53QALT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factTPNLBABCK57Q : TopologyByExample.CountablyTightSpace (spE4H4DY53QALT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factB5EROFDRKRVN Shared01.factYWXRQ3DTHEYC («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem factR6OQWXZJBNHM : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicDA662PRTXB2T _ _ Shared01.fact7D4Q7BEJ37P5 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
private theorem factIKODL4PLY245 : TopologyByExample.UniqueSequentialLimitsSpace (sp3MDONCPYEDEL) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact44PR63VOSBHR factR6OQWXZJBNHM (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factL544KUHROBJD : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogicEKXBWKHCEO2D _ _ _ Shared01.factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact66K3T6RQUCIL : T2Space (sp3MDONCPYEDEL) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factGH3LC7OEYI4T factL544KUHROBJD (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factE27VOPZKVF7J : TopologyByExample.KCSpace (sp3MDONCPYEDEL) :=
  propLogicOVQ5B3QYRHE2 _ _ fact66K3T6RQUCIL (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp3MDONCPYEDEL)))
private theorem factQ7HO7Q4B6QSJ : TopologyByExample.KCSquare (OnePoint TopologyByExample.OmegaOne) :=
  propLogicOVQ5B3QYRHE2 _ _ factL544KUHROBJD (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem factU442ZGW32LSJ : TopologyByExample.KCSquare (sp3MDONCPYEDEL) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factLPBO46ZYOS3Y factQ7HO7Q4B6QSJ (fun _ _ ↦ «conditional_rule.product-kc-square.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
-- 000000000111001: sum(odd-even, cross-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) := ⟨factSMRIPBWSNAO3, factK6HEVJWJRAIP, factFL4PCKLF3XTZ, factY2QHVEZKSOSO, fact4YBJZWTKJPUB, fact4RXUOTDU4LTD, factCK3MMOUSWRYT, factXBX6274MZB6N, fact3LOP5QXVB44B, factQDWCKI2RYESF, factLZNIDU7ZH4A5, fact53AH7O4XK6UG, factHJXBPUKK2NQA, factAXANKX2HHOCS, fact4RFQJAPXXCWJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)) = (fun i ↦ (19968 : Nat).testBit i.val) :=
  Core.mk_realises 19968 (dec_false factSMRIPBWSNAO3) (dec_false factK6HEVJWJRAIP) (dec_false factFL4PCKLF3XTZ) (dec_false factY2QHVEZKSOSO) (dec_false fact4YBJZWTKJPUB) (dec_false fact4RXUOTDU4LTD) (dec_false factCK3MMOUSWRYT) (dec_false factXBX6274MZB6N) (dec_false fact3LOP5QXVB44B) (dec_true factQDWCKI2RYESF) (dec_true factLZNIDU7ZH4A5) (dec_true fact53AH7O4XK6UG) (dec_false factHJXBPUKK2NQA) (dec_false factAXANKX2HHOCS) (dec_true fact4RFQJAPXXCWJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19968 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)), inferInstance, realises8⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19968 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factSMRIPBWSNAO3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factK6HEVJWJRAIP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factFL4PCKLF3XTZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factY2QHVEZKSOSO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4YBJZWTKJPUB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact4RXUOTDU4LTD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factCK3MMOUSWRYT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXBX6274MZB6N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact3LOP5QXVB44B)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factQDWCKI2RYESF)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factLZNIDU7ZH4A5)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact53AH7O4XK6UG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factHJXBPUKK2NQA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factAXANKX2HHOCS)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact4RFQJAPXXCWJ))
-- 000000001111001: sum(odd-even, thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) := ⟨factF53G6CRJLOHQ, factXM77SH7YP5WY, factFHX7HRHICLUQ, factNMJYVDVNWCTN, factGILNBEO5EYVY, factNO2PSZVC5IAJ, factXXFFFGMKVUZA, factB62Q7EFMJXBM, fact4SSQ6WDRVJLY, fact2WECENXVS2IS, factZOJXEWVL76AB, fact5CP2KKW7CJU5, fact4MUKAOTHEROD, factOC7GMHR6BOP5, factZCIBAICPRTVB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)) = (fun i ↦ (20224 : Nat).testBit i.val) :=
  Core.mk_realises 20224 (dec_false factF53G6CRJLOHQ) (dec_false factXM77SH7YP5WY) (dec_false factFHX7HRHICLUQ) (dec_false factNMJYVDVNWCTN) (dec_false factGILNBEO5EYVY) (dec_false factNO2PSZVC5IAJ) (dec_false factXXFFFGMKVUZA) (dec_false factB62Q7EFMJXBM) (dec_true fact4SSQ6WDRVJLY) (dec_true fact2WECENXVS2IS) (dec_true factZOJXEWVL76AB) (dec_true fact5CP2KKW7CJU5) (dec_false fact4MUKAOTHEROD) (dec_false factOC7GMHR6BOP5) (dec_true factZCIBAICPRTVB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20224 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, realises18⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 20224 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factF53G6CRJLOHQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factXM77SH7YP5WY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factFHX7HRHICLUQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factNMJYVDVNWCTN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factGILNBEO5EYVY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factNO2PSZVC5IAJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factXXFFFGMKVUZA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factB62Q7EFMJXBM)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact4SSQ6WDRVJLY)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact2WECENXVS2IS)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factZOJXEWVL76AB)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact5CP2KKW7CJU5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact4MUKAOTHEROD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOC7GMHR6BOP5)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factZCIBAICPRTVB))
-- 100000001111001: sum(thomas-plank, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (T1Space ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) := ⟨fact6L3HSQ5NPIDO, factI2MT6YUOZMTR, factGQRYBZRAQMFX, fact2BFWESUZJSZB, factPJYDOWGW4JET, factH2JQM5YOB5D2, factNA6EIIL7CTPE, factCCBSNIZJALNS, factBN3GVB4RKR2S, factDJD4SLTQFH6N, fact6VB2ITXUT2U2, factKZKOHX3VZBLI, factKKWAYDFGGV3S, factWXNGL3SZBCHA, fact2SBFRGSHOM26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (20225 : Nat).testBit i.val) :=
  Core.mk_realises 20225 (dec_true fact6L3HSQ5NPIDO) (dec_false factI2MT6YUOZMTR) (dec_false factGQRYBZRAQMFX) (dec_false fact2BFWESUZJSZB) (dec_false factPJYDOWGW4JET) (dec_false factH2JQM5YOB5D2) (dec_false factNA6EIIL7CTPE) (dec_false factCCBSNIZJALNS) (dec_true factBN3GVB4RKR2S) (dec_true factDJD4SLTQFH6N) (dec_true fact6VB2ITXUT2U2) (dec_true factKZKOHX3VZBLI) (dec_false factKKWAYDFGGV3S) (dec_false factWXNGL3SZBCHA) (dec_true fact2SBFRGSHOM26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20225 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)), inferInstance, realises84⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 20225 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact6L3HSQ5NPIDO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factI2MT6YUOZMTR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factGQRYBZRAQMFX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact2BFWESUZJSZB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factPJYDOWGW4JET)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factH2JQM5YOB5D2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factNA6EIIL7CTPE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factCCBSNIZJALNS)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factBN3GVB4RKR2S)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factDJD4SLTQFH6N)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact6VB2ITXUT2U2)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factKZKOHX3VZBLI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factKKWAYDFGGV3S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factWXNGL3SZBCHA)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact2SBFRGSHOM26))
-- 100000101100000: sum(cofinite-naturals, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact2STQGIG6BU2E, factGZLMGIOYKAOZ, factRMV6RWVA3A3K, fact3CWHF5V3ICFN, factJMYXLVCAIH36, factTUYQKTJ3LX2N, factXZOD4ULCIPLS, factA2BTWAZLQWNN, factWN7G7EJSM4UG, fact5LEUCSAS4W5J, factANJVN7TBK3LV, factATOB72CW5UBD, factG27HZQY5S6IG, factU7FADLUQDNS7, factPJI2TQ7ZY44H⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (833 : Nat).testBit i.val) :=
  Core.mk_realises 833 (dec_true fact2STQGIG6BU2E) (dec_false factGZLMGIOYKAOZ) (dec_false factRMV6RWVA3A3K) (dec_false fact3CWHF5V3ICFN) (dec_false factJMYXLVCAIH36) (dec_false factTUYQKTJ3LX2N) (dec_true factXZOD4ULCIPLS) (dec_false factA2BTWAZLQWNN) (dec_true factWN7G7EJSM4UG) (dec_true fact5LEUCSAS4W5J) (dec_false factANJVN7TBK3LV) (dec_false factATOB72CW5UBD) (dec_false factG27HZQY5S6IG) (dec_false factU7FADLUQDNS7) (dec_false factPJI2TQ7ZY44H)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (833 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises101⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 833 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2STQGIG6BU2E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factGZLMGIOYKAOZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factRMV6RWVA3A3K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3CWHF5V3ICFN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factJMYXLVCAIH36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factTUYQKTJ3LX2N)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factXZOD4ULCIPLS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factA2BTWAZLQWNN)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factWN7G7EJSM4UG)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact5LEUCSAS4W5J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factANJVN7TBK3LV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factATOB72CW5UBD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factG27HZQY5S6IG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factU7FADLUQDNS7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factPJI2TQ7ZY44H))
-- 100000101111001: sum(fort-two-to-c, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨factX23A7VJYSPQF, factICY7LZOGABLF, factIKUZZDSWHJBN, fact5W7DKXUJECTH, fact3CBMTHLHRULH, factPR3XBHAASMQM, factESLRR3NO6WT7, factJSIMLCTAR7M2, factFWDFTQSTJZPX, fact27IL3LFV5NWT, factSRN2XRFV4BNG, factC7RIDTJSTHFO, factEOUFY3FXJ3SN, fact5LRTBCQZRX5M, factVLVDB7J7XHXS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (20289 : Nat).testBit i.val) :=
  Core.mk_realises 20289 (dec_true factX23A7VJYSPQF) (dec_false factICY7LZOGABLF) (dec_false factIKUZZDSWHJBN) (dec_false fact5W7DKXUJECTH) (dec_false fact3CBMTHLHRULH) (dec_false factPR3XBHAASMQM) (dec_true factESLRR3NO6WT7) (dec_false factJSIMLCTAR7M2) (dec_true factFWDFTQSTJZPX) (dec_true fact27IL3LFV5NWT) (dec_true factSRN2XRFV4BNG) (dec_true factC7RIDTJSTHFO) (dec_false factEOUFY3FXJ3SN) (dec_false fact5LRTBCQZRX5M) (dec_true factVLVDB7J7XHXS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20289 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises104⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 20289 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factX23A7VJYSPQF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factICY7LZOGABLF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factIKUZZDSWHJBN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact5W7DKXUJECTH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact3CBMTHLHRULH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factPR3XBHAASMQM)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factESLRR3NO6WT7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factJSIMLCTAR7M2)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factFWDFTQSTJZPX)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact27IL3LFV5NWT)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factSRN2XRFV4BNG)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factC7RIDTJSTHFO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factEOUFY3FXJ3SN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact5LRTBCQZRX5M)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factVLVDB7J7XHXS))
-- 100000101111101: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) := ⟨Shared01.fact2LC337DV4JBQ, Shared01.factJEIEXDF5JTI4, Shared01.factPSVK5QSK3LJM, Shared01.factVVBTSXAOKWOL, Shared01.factXADZFMRSBHYK, Shared01.factBR25R5OFU6NR, Shared01.factQWPGVENSVXXN, factA7DHFIA3CXNC, Shared01.factR3G5VQ2HY4ES, Shared01.factRHHB35TI3ICM, Shared01.factWEXRBXDRQQ7M, factZD5A35CO5XAK, factMFNIIQW5PQBH, factCV5VEZOIYII2, Shared01.factFUVVYXIL3RNC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24385 : Nat).testBit i.val) :=
  Core.mk_realises 24385 (dec_true Shared01.fact2LC337DV4JBQ) (dec_false Shared01.factJEIEXDF5JTI4) (dec_false Shared01.factPSVK5QSK3LJM) (dec_false Shared01.factVVBTSXAOKWOL) (dec_false Shared01.factXADZFMRSBHYK) (dec_false Shared01.factBR25R5OFU6NR) (dec_true Shared01.factQWPGVENSVXXN) (dec_false factA7DHFIA3CXNC) (dec_true Shared01.factR3G5VQ2HY4ES) (dec_true Shared01.factRHHB35TI3ICM) (dec_true Shared01.factWEXRBXDRQQ7M) (dec_true factZD5A35CO5XAK) (dec_true factMFNIIQW5PQBH) (dec_false factCV5VEZOIYII2) (dec_true Shared01.factFUVVYXIL3RNC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24385 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises105⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24385 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact2LC337DV4JBQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.factJEIEXDF5JTI4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.factPSVK5QSK3LJM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factVVBTSXAOKWOL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factXADZFMRSBHYK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factBR25R5OFU6NR)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factQWPGVENSVXXN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factA7DHFIA3CXNC)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factR3G5VQ2HY4ES)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factRHHB35TI3ICM)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factWEXRBXDRQQ7M)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factZD5A35CO5XAK)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factMFNIIQW5PQBH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factCV5VEZOIYII2)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factFUVVYXIL3RNC))
-- 100001101011001: sum(telophase, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨factUCHUWW5352FP, factZDCJG6OHYACJ, fact6PSAEB3WBFX5, fact3NCBSJYI6UXO, factTH6NXDMJTJVA, factOE7OBHPXKHO3, factQD7UO2VYR6TX, factGOQ7AT5TSFIB, factAHLIW2UNOABC, fact4TMZCZMAXOHE, factAYJ4P6AERBP6, factGC7REKAH32LC, factTUQ4E2QO56L4, fact7EXAUCXAZJ4N, factOZYXBLF7UB6G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (19809 : Nat).testBit i.val) :=
  Core.mk_realises 19809 (dec_true factUCHUWW5352FP) (dec_false factZDCJG6OHYACJ) (dec_false fact6PSAEB3WBFX5) (dec_false fact3NCBSJYI6UXO) (dec_false factTH6NXDMJTJVA) (dec_true factOE7OBHPXKHO3) (dec_true factQD7UO2VYR6TX) (dec_false factGOQ7AT5TSFIB) (dec_true factAHLIW2UNOABC) (dec_false fact4TMZCZMAXOHE) (dec_true factAYJ4P6AERBP6) (dec_true factGC7REKAH32LC) (dec_false factTUQ4E2QO56L4) (dec_false fact7EXAUCXAZJ4N) (dec_true factOZYXBLF7UB6G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19809 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises119⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 19809 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factUCHUWW5352FP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factZDCJG6OHYACJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact6PSAEB3WBFX5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3NCBSJYI6UXO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factTH6NXDMJTJVA)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factOE7OBHPXKHO3)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factQD7UO2VYR6TX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGOQ7AT5TSFIB)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factAHLIW2UNOABC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact4TMZCZMAXOHE)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factAYJ4P6AERBP6)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factGC7REKAH32LC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factTUQ4E2QO56L4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact7EXAUCXAZJ4N)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factOZYXBLF7UB6G))
-- 100001101100001: sum(noetherian-mad, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) := ⟨factXC3E4FPEGOIE, fact62QGFA3PTLDN, fact73DW3Y5E4RUM, factA3QX42AYZAZQ, factVSDAP6SLJYNU, factXO6O4CIFCVYH, factL5IWAEXL4IB4, factMKPVZL6Y7J23, factPTOU2OUULBUM, factQCNGHRGOS5UX, factA7R3ELC2HOFK, factOXAAVIWQG7RQ, factO6GOLE4SM3J4, factGO6CHI2FFUP6, factAMMUEQML23D5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (17249 : Nat).testBit i.val) :=
  Core.mk_realises 17249 (dec_true factXC3E4FPEGOIE) (dec_false fact62QGFA3PTLDN) (dec_false fact73DW3Y5E4RUM) (dec_false factA3QX42AYZAZQ) (dec_false factVSDAP6SLJYNU) (dec_true factXO6O4CIFCVYH) (dec_true factL5IWAEXL4IB4) (dec_false factMKPVZL6Y7J23) (dec_true factPTOU2OUULBUM) (dec_true factQCNGHRGOS5UX) (dec_false factA7R3ELC2HOFK) (dec_false factOXAAVIWQG7RQ) (dec_false factO6GOLE4SM3J4) (dec_false factGO6CHI2FFUP6) (dec_true factAMMUEQML23D5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17249 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises122⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 17249 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXC3E4FPEGOIE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact62QGFA3PTLDN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact73DW3Y5E4RUM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factA3QX42AYZAZQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factVSDAP6SLJYNU)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factXO6O4CIFCVYH)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factL5IWAEXL4IB4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factMKPVZL6Y7J23)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factPTOU2OUULBUM)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factQCNGHRGOS5UX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factA7R3ELC2HOFK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factOXAAVIWQG7RQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factO6GOLE4SM3J4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factGO6CHI2FFUP6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factAMMUEQML23D5))
-- 100001101111001: sum(fort-two-to-c, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) := ⟨factRPQFGRIQAKEP, factZ2S42FBBBAPL, factGMW4DFKEN44V, factJIQQEHPTVELS, factGGXKPDDMAIGG, factYNWW3KTG33NC, factBLSWTQQ5LGKG, factOISPT7B6MUN5, factDEPIRL2NJMT4, factUVNZRFXYJPSK, factCZOEC33SIBAT, factPO5AZSO7QREN, factT5GOZN67FWEW, factOQKV6T4RNX5Y, factFJY3M4Q3RVZQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (20321 : Nat).testBit i.val) :=
  Core.mk_realises 20321 (dec_true factRPQFGRIQAKEP) (dec_false factZ2S42FBBBAPL) (dec_false factGMW4DFKEN44V) (dec_false factJIQQEHPTVELS) (dec_false factGGXKPDDMAIGG) (dec_true factYNWW3KTG33NC) (dec_true factBLSWTQQ5LGKG) (dec_false factOISPT7B6MUN5) (dec_true factDEPIRL2NJMT4) (dec_true factUVNZRFXYJPSK) (dec_true factCZOEC33SIBAT) (dec_true factPO5AZSO7QREN) (dec_false factT5GOZN67FWEW) (dec_false factOQKV6T4RNX5Y) (dec_true factFJY3M4Q3RVZQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20321 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises124⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 20321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factRPQFGRIQAKEP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factZ2S42FBBBAPL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factGMW4DFKEN44V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factJIQQEHPTVELS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factGGXKPDDMAIGG)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factYNWW3KTG33NC)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factBLSWTQQ5LGKG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factOISPT7B6MUN5)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factDEPIRL2NJMT4)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factUVNZRFXYJPSK)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factCZOEC33SIBAT)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factPO5AZSO7QREN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factT5GOZN67FWEW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOQKV6T4RNX5Y)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factFJY3M4Q3RVZQ))
-- 111100000111001: cross-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (T1Space TopologyByExample.CrossFan) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) ∧ (TopologyByExample.KCSpace TopologyByExample.CrossFan) ∧ (TopologyByExample.KCSquare TopologyByExample.CrossFan) ∧ (¬(T2Space TopologyByExample.CrossFan)) ∧ (¬(CompactSpace TopologyByExample.CrossFan)) ∧ (¬(CountablyCompactSpace TopologyByExample.CrossFan)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.CrossFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CrossFan) ∧ (SequentialSpace TopologyByExample.CrossFan) ∧ (FrechetUrysohnSpace TopologyByExample.CrossFan) ∧ (¬(FirstCountableTopology TopologyByExample.CrossFan)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan) := ⟨Shared01.factXSHGWHYU6CNV, Shared01.factTQMQKVCTXB7B, Shared01.factRGUYLLXXUIXZ, Shared01.fact7OKIH5AW7WHO, Shared01.factZ2I2K6HPIHNT, Shared01.factPEZDQN7TWYOS, Shared01.factRTFUNHT5CE3P, Shared01.factPHPIKSXMJFRL, Shared01.factYUMMAAXPQYKM, Shared01.factGZ5Y6SQQPU2G, factOLMNWPXWW7LW, Shared01.factTA6DZEQZKHY6, Shared01.factJDTWHRIDF4FV, Shared01.fact63B2PFLPZWFN, factAPLFSVNDWEOY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.CrossFan) = (fun i ↦ (19983 : Nat).testBit i.val) :=
  Core.mk_realises 19983 (dec_true Shared01.factXSHGWHYU6CNV) (dec_true Shared01.factTQMQKVCTXB7B) (dec_true Shared01.factRGUYLLXXUIXZ) (dec_true Shared01.fact7OKIH5AW7WHO) (dec_false Shared01.factZ2I2K6HPIHNT) (dec_false Shared01.factPEZDQN7TWYOS) (dec_false Shared01.factRTFUNHT5CE3P) (dec_false Shared01.factPHPIKSXMJFRL) (dec_false Shared01.factYUMMAAXPQYKM) (dec_true Shared01.factGZ5Y6SQQPU2G) (dec_true factOLMNWPXWW7LW) (dec_true Shared01.factTA6DZEQZKHY6) (dec_false Shared01.factJDTWHRIDF4FV) (dec_false Shared01.fact63B2PFLPZWFN) (dec_true factAPLFSVNDWEOY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19983 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CrossFan), inferInstance, realises175⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CrossFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CrossFan), inferInstance, ?_⟩
    exact Core.mk_realises 19983 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factXSHGWHYU6CNV)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factTQMQKVCTXB7B)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.factRGUYLLXXUIXZ)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.fact7OKIH5AW7WHO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factZ2I2K6HPIHNT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factPEZDQN7TWYOS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factRTFUNHT5CE3P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factPHPIKSXMJFRL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factYUMMAAXPQYKM)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factGZ5Y6SQQPU2G)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factOLMNWPXWW7LW)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factTA6DZEQZKHY6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factJDTWHRIDF4FV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact63B2PFLPZWFN)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factAPLFSVNDWEOY))
-- 111110001111001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSquare TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (¬(CountablyCompactSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (SequentialSpace TopologyByExample.ThomasPlank) ∧ (FrechetUrysohnSpace TopologyByExample.ThomasPlank) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank) := ⟨Shared01.factPYHMC7DFFWMN, factQHZKC2YJ7E44, factJIUDZSP64YTD, fact3SSAPHYHYBBV, Shared01.factLKZPJWI7YIKM, Shared01.factOCXCUL4UMFUA, Shared01.factFGHRWP7KGHAL, factCPVNDLAP62W7, Shared01.factRGADNQGNXAYJ, fact23W6SGF5BXK4, Shared01.factD7AODYR7TJ6E, Shared01.factTOWZTXYV4FJK, Shared01.fact6GGYV7OHGJFK, factCP265OODULC3, Shared01.fact52IPF6EIVBW3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (20255 : Nat).testBit i.val) :=
  Core.mk_realises 20255 (dec_true Shared01.factPYHMC7DFFWMN) (dec_true factQHZKC2YJ7E44) (dec_true factJIUDZSP64YTD) (dec_true fact3SSAPHYHYBBV) (dec_true Shared01.factLKZPJWI7YIKM) (dec_false Shared01.factOCXCUL4UMFUA) (dec_false Shared01.factFGHRWP7KGHAL) (dec_false factCPVNDLAP62W7) (dec_true Shared01.factRGADNQGNXAYJ) (dec_true fact23W6SGF5BXK4) (dec_true Shared01.factD7AODYR7TJ6E) (dec_true Shared01.factTOWZTXYV4FJK) (dec_false Shared01.fact6GGYV7OHGJFK) (dec_false factCP265OODULC3) (dec_true Shared01.fact52IPF6EIVBW3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20255 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThomasPlank), inferInstance, realises194⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThomasPlank)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThomasPlank), inferInstance, ?_⟩
    exact Core.mk_realises 20255 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factPYHMC7DFFWMN)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factQHZKC2YJ7E44)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factJIUDZSP64YTD)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact3SSAPHYHYBBV)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.factLKZPJWI7YIKM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factOCXCUL4UMFUA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factFGHRWP7KGHAL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factCPVNDLAP62W7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factRGADNQGNXAYJ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact23W6SGF5BXK4)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factD7AODYR7TJ6E)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factTOWZTXYV4FJK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact6GGYV7OHGJFK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factCP265OODULC3)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact52IPF6EIVBW3))
-- 111110100111001: sum(fort-two-to-c, omega-one-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) := ⟨factFBGWPWMGAA5L, factHR5NBOU4MMMW, factUZ4IS7V7IOOK, factQ4ORN2B2XOT3, factJOS7GE6UN5UF, factHCBGDW7GLVJB, factPYWP76RZWJFD, factUN6FMOYR7GYA, factSIXVX6X4BOGK, fact7QZEGM4DJV6S, fact4ULGYRGO6ZHR, factJXYV4ED23UZ6, factGA44VQ5OZOOP, factQWZQX52LOZFN, factTPNLBABCK57Q⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)) = (fun i ↦ (20063 : Nat).testBit i.val) :=
  Core.mk_realises 20063 (dec_true factFBGWPWMGAA5L) (dec_true factHR5NBOU4MMMW) (dec_true factUZ4IS7V7IOOK) (dec_true factQ4ORN2B2XOT3) (dec_true factJOS7GE6UN5UF) (dec_false factHCBGDW7GLVJB) (dec_true factPYWP76RZWJFD) (dec_false factUN6FMOYR7GYA) (dec_false factSIXVX6X4BOGK) (dec_true fact7QZEGM4DJV6S) (dec_true fact4ULGYRGO6ZHR) (dec_true factJXYV4ED23UZ6) (dec_false factGA44VQ5OZOOP) (dec_false factQWZQX52LOZFN) (dec_true factTPNLBABCK57Q)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20063 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, realises203⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 20063 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factFBGWPWMGAA5L)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHR5NBOU4MMMW)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factUZ4IS7V7IOOK)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factQ4ORN2B2XOT3)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factJOS7GE6UN5UF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factHCBGDW7GLVJB)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factPYWP76RZWJFD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUN6FMOYR7GYA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factSIXVX6X4BOGK)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact7QZEGM4DJV6S)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact4ULGYRGO6ZHR)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factJXYV4ED23UZ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factGA44VQ5OZOOP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factQWZQX52LOZFN)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factTPNLBABCK57Q))
-- 111110101100000: omega-one-times-successor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (T1Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (T2Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(SequentialSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) := ⟨Shared01.fact7CDBCKZSSRDB, factIKODL4PLY245, factE27VOPZKVF7J, factU442ZGW32LSJ, fact66K3T6RQUCIL, Shared01.factJ4J5KBNPIA3G, Shared01.factFBRTJFUGWGVU, Shared01.factVT2VOVEA4UHB, Shared01.factQYRRPR7UHC2P, factABZ7R25XLY4J, Shared01.factHJMBS5KAF5LJ, Shared01.fact6LDPBQEH53CI, Shared01.factJYDIGXIAGAR4, Shared01.factQLOCQ6I3WDA2, Shared01.fact33XHREVDMBLX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (863 : Nat).testBit i.val) :=
  Core.mk_realises 863 (dec_true Shared01.fact7CDBCKZSSRDB) (dec_true factIKODL4PLY245) (dec_true factE27VOPZKVF7J) (dec_true factU442ZGW32LSJ) (dec_true fact66K3T6RQUCIL) (dec_false Shared01.factJ4J5KBNPIA3G) (dec_true Shared01.factFBRTJFUGWGVU) (dec_false Shared01.factVT2VOVEA4UHB) (dec_true Shared01.factQYRRPR7UHC2P) (dec_true factABZ7R25XLY4J) (dec_false Shared01.factHJMBS5KAF5LJ) (dec_false Shared01.fact6LDPBQEH53CI) (dec_false Shared01.factJYDIGXIAGAR4) (dec_false Shared01.factQLOCQ6I3WDA2) (dec_false Shared01.fact33XHREVDMBLX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, realises205⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact7CDBCKZSSRDB)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factIKODL4PLY245)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factE27VOPZKVF7J)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factU442ZGW32LSJ)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact66K3T6RQUCIL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factJ4J5KBNPIA3G)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factFBRTJFUGWGVU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factVT2VOVEA4UHB)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factQYRRPR7UHC2P)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factABZ7R25XLY4J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.factHJMBS5KAF5LJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact6LDPBQEH53CI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factJYDIGXIAGAR4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.factQLOCQ6I3WDA2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact33XHREVDMBLX))
end TopologyByExample.Slices.WeakSeparation.Witnesses
