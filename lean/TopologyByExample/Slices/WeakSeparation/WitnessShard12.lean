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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CoherentFan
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
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.Telophase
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev spFABDQ3SKFQVJ := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))
private noncomputable abbrev spPQOFU74P3LAE := (TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spDBO57WTNRW6R := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev spVXY2U4LUUJU4 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp22UXZMZJDZVK := (TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spKVK5UWYUSCS6 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp44XX2ETCWYML := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spIH7W7TIFP5KN := (TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spPOU52Q5K4L7H := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spFEDV7V7SKCLA := TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)
private noncomputable abbrev sp5FGIZAOZX6V3 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)
private theorem fact6XNRD6XONAI6 : ¬(T1Space (spPOU52Q5K4L7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUYSNXCDOWGZH : ¬(T1Space (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6XNRD6XONAI6 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factVFZJSIPMVWAE : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spPOU52Q5K4L7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7IYNIPCIM2H5 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factVFZJSIPMVWAE («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factTDUEY6DJYZEE : ¬(TopologyByExample.KCSpace (spPOU52Q5K4L7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5SYPHLUR7BIO («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJSL4YXTHPIW7 : ¬(TopologyByExample.KCSpace (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factTDUEY6DJYZEE («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factN4DWLD36VURY : ¬(TopologyByExample.KCSquare (spPOU52Q5K4L7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5KASPFVMCWP5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factCR4ZLBOBO4AR : ¬(TopologyByExample.KCSquare (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factN4DWLD36VURY («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factF2J4XCFLX4PI : ¬(T2Space (spPOU52Q5K4L7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLIX4SJUFHPHB («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factR7APERD2WPDO : ¬(T2Space (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factF2J4XCFLX4PI («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factNQZBAXBU4HPR : ¬(CompactSpace (spPOU52Q5K4L7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factG22KIXBEUYHX : ¬(CompactSpace (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factNQZBAXBU4HPR («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem fact42ZFKSB6FPGB : ¬(CountablyCompactSpace (spPOU52Q5K4L7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFPNAV663O5VA : ¬(CountablyCompactSpace (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ fact42ZFKSB6FPGB («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem fact5Q4ZDEL2QBHM : ¬(TopologyByExample.AnticompactSpace (spPOU52Q5K4L7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHWWCEY4TPJV4 : ¬(TopologyByExample.AnticompactSpace (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5Q4ZDEL2QBHM («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factRZLPFZMOVPAQ : LocallyCompactSpace (spPOU52Q5K4L7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7Y4STOSGZM5 Shared01.factRMX5KNSY5QWS («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSJPGGMUAO7AD : LocallyCompactSpace (sp22UXZMZJDZVK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHN4NQ6N4QCF factRZLPFZMOVPAQ («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem fact476ZCWHS2DL6 : ¬(TopologyByExample.CoherentSpace (sp22UXZMZJDZVK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factSNQI4K5LPSP2 : SequentialSpace (spPOU52Q5K4L7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRZ6D2UPSSEI6 Shared01.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYFC3GZ6WSFAZ : SequentialSpace (sp22UXZMZJDZVK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3HTB7IGT3E5M factSNQI4K5LPSP2 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factASLQKV655MBG : ¬(FrechetUrysohnSpace (spPOU52Q5K4L7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYQ5RQCSKFADM : ¬(FrechetUrysohnSpace (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factASLQKV655MBG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factJ4YIVB7DP5H7 : ¬(FirstCountableTopology (spPOU52Q5K4L7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQEDUN3IEQTTJ : ¬(FirstCountableTopology (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factJ4YIVB7DP5H7 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factFFX7MJOXZ5XU : ¬(TopologyByExample.SequentiallyDiscreteSpace (spPOU52Q5K4L7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBIVHBCYWDSYK : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp22UXZMZJDZVK)) :=
  propLogicEORSNBC7IGRK _ _ _ factFFX7MJOXZ5XU («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factVY565HL2KBJC : TopologyByExample.CountablyTightSpace (spPOU52Q5K4L7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS74JABCRE3RR Shared01.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factR5VVPBUOYRZA : TopologyByExample.CountablyTightSpace (sp22UXZMZJDZVK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4S7L3SVLW4L3 factVY565HL2KBJC («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (spPOU52Q5K4L7H)))
private theorem factSAQZYINLW3PN : TopologyByExample.CoherentSpace (spPOU52Q5K4L7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGMATBEDAX3GM Shared01.factQWKCPFDIPXQP («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYVEBRT7F7AUD : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h63 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h63
private theorem factW4ZQ3D76YRHM : ¬(T1Space (spFEDV7V7SKCLA)) :=
  have _h64 : Nonempty (ℕ → TopologyByExample.OmegaOne) := conditionYVEBRT7F7AUD
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factTGEQTTTFGWMO : ¬(T1Space (spFABDQ3SKFQVJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factW4ZQ3D76YRHM («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factCWR6XWOFF6AW : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spFEDV7V7SKCLA)) :=
  propLogicBTI3WTX5LYSO _ _ factW4ZQ3D76YRHM (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (spFEDV7V7SKCLA)))
private theorem factTRFZ6ELWP75V : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spFABDQ3SKFQVJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factCWR6XWOFF6AW («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factJCBDHJZ3XCAR : ¬(TopologyByExample.KCSpace (spFEDV7V7SKCLA)) :=
  have _h73 : Nonempty (ℕ → TopologyByExample.OmegaOne) := conditionYVEBRT7F7AUD
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factKYJPCV2B45BK : ¬(TopologyByExample.KCSpace (spFABDQ3SKFQVJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factJCBDHJZ3XCAR («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factYXRXIQZPLQ7J : ¬(TopologyByExample.KCSquare (spFEDV7V7SKCLA)) :=
  propLogicBTI3WTX5LYSO _ _ factJCBDHJZ3XCAR (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (spFEDV7V7SKCLA)))
private theorem factGV64D3NO4GCS : ¬(TopologyByExample.KCSquare (spFABDQ3SKFQVJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factYXRXIQZPLQ7J («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem fact4B4N6PV4GYFQ : ¬(T2Space (spFEDV7V7SKCLA)) :=
  have _h82 : Nonempty (ℕ → TopologyByExample.OmegaOne) := conditionYVEBRT7F7AUD
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factAODBGWE3IBSB : ¬(T2Space (spFABDQ3SKFQVJ)) :=
  propLogicEORSNBC7IGRK _ _ _ fact4B4N6PV4GYFQ («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem fact6TAIMCRBL4TJ : ¬(CompactSpace (spFEDV7V7SKCLA)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factWJ64T4VAYIWW («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact5KA5GNQDA23N : ¬(CompactSpace (spFABDQ3SKFQVJ)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6TAIMCRBL4TJ («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factIYONJDJEIGUT : CountablyCompactSpace (spFEDV7V7SKCLA) :=
  propLogicKYWSBY647C7G _ _ Shared01.factCETBAPTNVU2N («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factMZJ2OLBCM3M2 : CountablyCompactSpace (spFABDQ3SKFQVJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7MVMRALPLNRM factIYONJDJEIGUT («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factXZVQLIAHJLOD : ¬(TopologyByExample.AnticompactSpace (spFABDQ3SKFQVJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factVVYVDEXPVHYY : ¬(LocallyCompactSpace (spFEDV7V7SKCLA)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factTBLA5VKRCGBM («conditional_rule.closed-extension-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factFUH7ZHVHPG6P : ¬(LocallyCompactSpace (spFABDQ3SKFQVJ)) :=
  propLogicEORSNBC7IGRK _ _ _ factVVYVDEXPVHYY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factZU7YXBNJQNOO : TopologyByExample.CoherentSpace (spFEDV7V7SKCLA) :=
  propLogicKYWSBY647C7G _ _ Shared01.factEPF6EVEXYCKX («conditional_rule.closed-extension-coherent» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factLE76S2KNQNR6 : TopologyByExample.CoherentSpace (spFABDQ3SKFQVJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQWKCPFDIPXQP factZU7YXBNJQNOO («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem fact6OMCN55WECYO : SequentialSpace (spFEDV7V7SKCLA) :=
  propLogicQM2ZADIZB74N _ _ Shared01.factN6UXOI5CCHBL («conditional_rule.closed-extension-sequential» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factEUAY6FLYCGAL : SequentialSpace (spFABDQ3SKFQVJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVLPGSHHQMWD3 fact6OMCN55WECYO («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factCCZSKJZJHQD2 : ¬(FrechetUrysohnSpace (spFABDQ3SKFQVJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factIYGEET5KJQ4G : ¬(FirstCountableTopology (spFABDQ3SKFQVJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factWGPKRKOF4YUL : ¬(TopologyByExample.SequentiallyDiscreteSpace (spFABDQ3SKFQVJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factHRSA2J3IZ34S : TopologyByExample.CountablyTightSpace (spFEDV7V7SKCLA) :=
  propLogicKYWSBY647C7G _ _ Shared01.factYWXRQ3DTHEYC («conditional_rule.closed-extension-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact2QTDBARLHGAZ : TopologyByExample.CountablyTightSpace (spFABDQ3SKFQVJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTEJQOTZ3D6ZQ factHRSA2J3IZ34S («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spFEDV7V7SKCLA)))
private theorem factMDH45OXALIFZ : ¬(TopologyByExample.AnticompactSpace (spFEDV7V7SKCLA)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact76FILLIHNAJM («conditional_rule.closed-extension-anticompact» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factFJMJPIHK5TPS : FrechetUrysohnSpace (spFEDV7V7SKCLA) :=
  propLogicQM2ZADIZB74N _ _ Shared01.factZCNBX3WFZOTG («conditional_rule.closed-extension-frechet-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factVTT5HQ2VVCLC : FirstCountableTopology (spFEDV7V7SKCLA) :=
  propLogicKYWSBY647C7G _ _ Shared01.factC6NCEH3RY3P6 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem factLGW44BEOSFLT : ¬(TopologyByExample.SequentiallyDiscreteSpace (spFEDV7V7SKCLA)) :=
  have _h124 : Nonempty (ℕ → TopologyByExample.OmegaOne) := conditionYVEBRT7F7AUD
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-sequentially-discrete» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact6K7OGKJRPMH3 : ¬(T1Space (spDBO57WTNRW6R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDO5G524BZ4VD («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factC774OHUB5WPB : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spDBO57WTNRW6R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIKS5MV7HVZDO («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factT474BD2A6KSF : ¬(TopologyByExample.KCSpace (spDBO57WTNRW6R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTMNDRSSQHIMN («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact4MWMXKE33S36 : ¬(TopologyByExample.KCSquare (spDBO57WTNRW6R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3E6TB4AAGXST («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factLX557MEI2TQC : ¬(T2Space (spDBO57WTNRW6R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUNAOKARXPV7A («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factZ3LPW2GWYHCI : ¬(CompactSpace (spDBO57WTNRW6R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7DEGA3BRQ3NN («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factOTFXXDXJ5U2L : CountablyCompactSpace (spDBO57WTNRW6R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7MVMRALPLNRM Shared01.factRSHESHJG2S35 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factF7RJTAP4CEPD : ¬(TopologyByExample.AnticompactSpace (spDBO57WTNRW6R)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factATVHHD6LF2LL : LocallyCompactSpace (spDBO57WTNRW6R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRMX5KNSY5QWS Shared01.fact3MYQSE7MGCP2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factYFMB4OAENJBA : TopologyByExample.CoherentSpace (spDBO57WTNRW6R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQWKCPFDIPXQP Shared01.factU3NLG4FL45GI («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factB4EKMIWG27NT : SequentialSpace (spDBO57WTNRW6R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVLPGSHHQMWD3 Shared01.factI2FH2C232DET («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factIW4BBB5RPMBD : ¬(FrechetUrysohnSpace (spDBO57WTNRW6R)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factNHW6RXS64UYE : ¬(FirstCountableTopology (spDBO57WTNRW6R)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factZRHYQYPWQR5P : ¬(TopologyByExample.SequentiallyDiscreteSpace (spDBO57WTNRW6R)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact2OMMGIS6V7YY : TopologyByExample.CountablyTightSpace (spDBO57WTNRW6R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTEJQOTZ3D6ZQ Shared01.factOQB4GJUDLABA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact2E2C4RE65JDT : ¬(T1Space (spKVK5UWYUSCS6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKYXBGPYB3NBG («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factEUTKUIOPVMQX : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spKVK5UWYUSCS6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTZPFJCIMJONY («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factTVWIV3AQVHFP : ¬(TopologyByExample.KCSpace (spKVK5UWYUSCS6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7X3UKPWBN5RN («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact2LTKRYGGWCDK : ¬(TopologyByExample.KCSquare (spKVK5UWYUSCS6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRH2KT6O5PERX («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact7KVMMZLHHYTN : ¬(T2Space (spKVK5UWYUSCS6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGYVFI67YXR6J («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact7FL7TU7PDFWQ : CompactSpace (spKVK5UWYUSCS6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRC3FUE2NFOHG Shared01.fact3AKF6VV4SQW2 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factRNUYHHFTTI2V : CountablyCompactSpace (spKVK5UWYUSCS6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7MVMRALPLNRM Shared01.factLJCHQ4WH2O5D («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factLQGBK6ODYG7Y : ¬(TopologyByExample.AnticompactSpace (spKVK5UWYUSCS6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factL3XHPADLYVGC : ¬(LocallyCompactSpace (spKVK5UWYUSCS6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZXTDE25HGRB7 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factVFQRMFKBOUFX : TopologyByExample.CoherentSpace (spKVK5UWYUSCS6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQWKCPFDIPXQP Shared01.factBZHZXLG5ONO6 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factSS43F4DFCCYA : SequentialSpace (spKVK5UWYUSCS6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVLPGSHHQMWD3 Shared01.factT54QNG6F2YCT («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factLHHQZHC45UET : ¬(FrechetUrysohnSpace (spKVK5UWYUSCS6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factMOSFKCKTHDNO : ¬(FirstCountableTopology (spKVK5UWYUSCS6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factZBXHRT56LNU4 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spKVK5UWYUSCS6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factEMVTCADIL5NJ : TopologyByExample.CountablyTightSpace (spKVK5UWYUSCS6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTEJQOTZ3D6ZQ Shared01.factUL7J5MHL2LYJ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factBHTA7CDRC4MJ : T1Space (spPQOFU74P3LAE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKHL7KR6KH3NS Shared01.factBBUS6ANOJ632 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factLLAK7TFXZEOF : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spPQOFU74P3LAE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem fact3KGS4ZIXNSGM : ¬(TopologyByExample.KCSpace (spPQOFU74P3LAE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factWNTK3SX76DHK : ¬(TopologyByExample.KCSquare (spPQOFU74P3LAE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factWACVFSOUH7C4 : ¬(T2Space (spPQOFU74P3LAE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factDE4UT2ZAUHV4 : ¬(CompactSpace (spPQOFU74P3LAE)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact24VM4XZZPYN3 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factZCLUNKQUZYGY : CountablyCompactSpace (spPQOFU74P3LAE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMBCZSGOIIIFH Shared01.factQWBIQ2B5Y4JR («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factEQE7O2NKQZZH : ¬(TopologyByExample.AnticompactSpace (spPQOFU74P3LAE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem fact4QOHENZBOJWV : ¬(LocallyCompactSpace (spPQOFU74P3LAE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factVWP5RY5NJKW4 : TopologyByExample.CoherentSpace (spIH7W7TIFP5KN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYEZA6BJT2KIO Shared01.factQWKCPFDIPXQP («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3OYZ7UTUECJY : TopologyByExample.CoherentSpace (spPQOFU74P3LAE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDBFPBHBWNY2Z factVWP5RY5NJKW4 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factYEZK3B35ZCCR : SequentialSpace (spPQOFU74P3LAE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact42QTYMPYIJMW Shared01.factX2VNFOGDU7WW («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factE4EESTTMCMNE : ¬(FrechetUrysohnSpace (spPQOFU74P3LAE)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factF6DRYS6QGCEC («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factGXJWCYDQNBHY : ¬(FirstCountableTopology (spPQOFU74P3LAE)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBUMCQDEEN52C («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factT57STQD2G5L6 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spPQOFU74P3LAE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factCF6T3JUHAXJX : TopologyByExample.CountablyTightSpace (spPQOFU74P3LAE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSO5ZIGTEFCC2 Shared01.factI7FIDMT444HN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (spIH7W7TIFP5KN)))
private theorem factQ7YX5H2Z564Q : T1Space (sp5FGIZAOZX6V3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factU54EA26I3X4O Shared01.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact2RKCZ7RRGUXV : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5FGIZAOZX6V3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factGE45EKF4UHAZ : ¬(TopologyByExample.KCSpace (sp5FGIZAOZX6V3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factRCUEUNJF3XBU : ¬(TopologyByExample.KCSquare (sp5FGIZAOZX6V3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factKMRFUO7OKTII : ¬(T2Space (sp5FGIZAOZX6V3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factF4KO5QCLNAKX : ¬(CompactSpace (sp5FGIZAOZX6V3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factRFSVCGSU3BPX : CountablyCompactSpace (sp5FGIZAOZX6V3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factV57I7D3BVCGR Shared01.factMBCZSGOIIIFH («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factOWWHLX4EM7ST : ¬(TopologyByExample.AnticompactSpace (sp5FGIZAOZX6V3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4FIFWBYRMIDD : ¬(LocallyCompactSpace (sp5FGIZAOZX6V3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factK7EAQNLFOBK7 : TopologyByExample.CoherentSpace (sp5FGIZAOZX6V3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYEZA6BJT2KIO Shared01.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factE5XEWISN25GR : SequentialSpace (sp5FGIZAOZX6V3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYFQYRULYNLNE Shared01.fact42QTYMPYIJMW («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factHHTUFFWCUPEL : FrechetUrysohnSpace (sp5FGIZAOZX6V3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOFX6BM46PN5P Shared01.factA7V66IHYQSDG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact2TMWBTYMIBC7 : FirstCountableTopology (sp5FGIZAOZX6V3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2ML4HJ65INST Shared01.factPAF2CRPVSRU4 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factNB66J227KBPO : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5FGIZAOZX6V3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact6DV3UA7QZML3 : TopologyByExample.CountablyTightSpace (sp5FGIZAOZX6V3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFUCKOBNC3I65 Shared01.factSO5ZIGTEFCC2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem factEXWIUJXEJ3JE : T1Space (spVXY2U4LUUJU4) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact7Q57PEG23H5F Shared01.factBBUS6ANOJ632 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factVKFMIFDNEYFK : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spVXY2U4LUUJU4)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factYE6B4QOF6GDD : ¬(TopologyByExample.KCSpace (spVXY2U4LUUJU4)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factHSYS4RX3GJ5M : ¬(TopologyByExample.KCSquare (spVXY2U4LUUJU4)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factSE3HLYYDICH3 : ¬(T2Space (spVXY2U4LUUJU4)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factIOKP33XAULSG : ¬(CompactSpace (spVXY2U4LUUJU4)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact24VM4XZZPYN3 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem fact42KEHD56PYXB : CountablyCompactSpace (spVXY2U4LUUJU4) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factWDB7CVTS5JNY Shared01.factQWBIQ2B5Y4JR («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factGDY6ENYDPDWX : ¬(TopologyByExample.AnticompactSpace (spIH7W7TIFP5KN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4DFIEQSGNFQC : ¬(TopologyByExample.AnticompactSpace (spVXY2U4LUUJU4)) :=
  propLogicAHF5TYLWUN4T _ _ _ factGDY6ENYDPDWX («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factJMOWHOYK6FQ3 : LocallyCompactSpace (spVXY2U4LUUJU4) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factEGOYR7WJHS5M («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factMHGPWKY54K6L : ¬(TopologyByExample.CoherentSpace (spVXY2U4LUUJU4)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem fact6JHTWJ5CWR3P : SequentialSpace (spVXY2U4LUUJU4) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact3HTB7IGT3E5M Shared01.factX2VNFOGDU7WW («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factPME7WNY6UDEK : ¬(FrechetUrysohnSpace (spVXY2U4LUUJU4)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factF6DRYS6QGCEC («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factMJTYYXRCCHYF : ¬(FirstCountableTopology (spVXY2U4LUUJU4)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBUMCQDEEN52C («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factQTBFZFGICN5A : ¬(TopologyByExample.SequentiallyDiscreteSpace (spIH7W7TIFP5KN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factS5KIR6V4NM54 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spVXY2U4LUUJU4)) :=
  propLogicAHF5TYLWUN4T _ _ _ factQTBFZFGICN5A («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factDJ2GQ75BJFGJ : TopologyByExample.CountablyTightSpace (spVXY2U4LUUJU4) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact4S7L3SVLW4L3 Shared01.factI7FIDMT444HN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (spIH7W7TIFP5KN)))
private theorem factVBT32EIIHNYR : T1Space (sp44XX2ETCWYML) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKHL7KR6KH3NS Shared01.fact7GPQMHMZ2FWU («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQSYVKIYGQMQ6 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp44XX2ETCWYML)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact63OQX6GHLQHC : ¬(TopologyByExample.KCSpace (sp44XX2ETCWYML)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGDU4NOIF3URI : ¬(TopologyByExample.KCSquare (sp44XX2ETCWYML)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact525SYON5QG25 : ¬(T2Space (sp44XX2ETCWYML)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJSDICRXLUPG4 : CompactSpace (sp44XX2ETCWYML) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact64GUNWZ5QLYI Shared01.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factK7CJTGCGAPFJ : CountablyCompactSpace (sp44XX2ETCWYML) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMBCZSGOIIIFH Shared01.fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factK6GP4FTZUP7U : ¬(TopologyByExample.AnticompactSpace (sp44XX2ETCWYML)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIWJZSOJWZIZC : ¬(LocallyCompactSpace (sp44XX2ETCWYML)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNLSCXPXXNU7I : TopologyByExample.CoherentSpace (sp44XX2ETCWYML) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDBFPBHBWNY2Z Shared01.factQWKCPFDIPXQP («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQSVD2P6BYMWQ : SequentialSpace (sp44XX2ETCWYML) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact42QTYMPYIJMW Shared01.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSG6TF5NON5DH : ¬(FrechetUrysohnSpace (sp44XX2ETCWYML)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factD5M5XCFWZZO6 : ¬(FirstCountableTopology (sp44XX2ETCWYML)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBSZJONZNGTJF : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp44XX2ETCWYML)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAPCV3LU6RC3I : TopologyByExample.CountablyTightSpace (sp44XX2ETCWYML) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSO5ZIGTEFCC2 Shared01.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSBGRYH22XIHE : T2Space ℚ :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
private theorem fact4SCEPGJRVRKA : T1Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
private theorem factRFIC565XV2UI : TopologyByExample.KCSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
private theorem fact4S54UAKKTIT2 : TopologyByExample.UniqueSequentialLimitsSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factRFIC565XV2UI (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℚ)))
private theorem factTH2BADY43GO7 : TopologyByExample.KCSquare ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℚ)))
private theorem factTHHTKWQCMWS4 : ¬(CompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ Shared01.factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem factUAJWVUDUZ6QF : LindelofSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factPTULVT4EMLJ2 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℚ)))
private theorem factH75TR5EQ2MNL : ¬(CountablyCompactSpace ℚ) :=
  propLogic7P4VMALEVM6E _ _ _ factUAJWVUDUZ6QF factTHHTKWQCMWS4 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℚ)))
private theorem fact3CGKVVRVWSYL : SigmaCompactSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factPTULVT4EMLJ2 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
private theorem factFY2CCAXOA3G6 : TopologyByExample.CoverGames.Wins .omega .fin .sequence ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3CGKVVRVWSYL (fun _ ↦ «conditional_rule.sigma-compact-implies-omega-menger» (X := (ℚ)))
private theorem factI3AORFO4I5VD : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence ℚ) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ Shared01.factHV5EBVTKVIGZ Shared01.factT6D7IK4PPD22 Shared01.factRVAMTTVJRMPG (fun _ _ h3 ↦ «conditional_rule.first-countable-regular-k-menger-implies-weakly-locally-compact» (X := (ℚ)) (h3 := h3))
private theorem factE3OQKXVHASUG : ¬(TopologyByExample.AnticompactSpace ℚ) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFY2CCAXOA3G6 factI3AORFO4I5VD (fun _ h2 ↦ «conditional_rule.anticompact-omega-menger-implies-k-menger» (X := (ℚ)) (h2 := h2))
private theorem fact2YZ2OCMPAORA : ¬(DiscreteTopology ℚ) :=
  propLogicHSOW4744KAQM _ _ Shared01.factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem factJ5Z4NJCIWV2K : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared01.factJSR36EZ2ZN2O fact2YZ2OCMPAORA (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
private theorem factRJVFYDOOHVOU : TopologyByExample.UniqueSequentialLimitsSpace (spIH7W7TIFP5KN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSPENSDOJV2B5 Shared01.fact2IYCFLSKQY3X («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTBDVWQOTJVX2 : TopologyByExample.KCSpace (spIH7W7TIFP5KN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6L4W33OSCQNR Shared01.factKUKCSCERBFJS («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFKRKZDCGLVZ4 : TopologyByExample.KCSquare (spIH7W7TIFP5KN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUWCMYJVNFZRN Shared01.factSTALECPAC5S5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPPEVBQBQVEGH : T2Space (spIH7W7TIFP5KN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJ2FL5GYVFVZF Shared01.factBXZE7NGBNAYX («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 000000001010001: sum(telophase, sum(odd-even, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factUYSNXCDOWGZH, fact7IYNIPCIM2H5, factJSL4YXTHPIW7, factCR4ZLBOBO4AR, factR7APERD2WPDO, factG22KIXBEUYHX, factFPNAV663O5VA, factHWWCEY4TPJV4, factSJPGGMUAO7AD, fact476ZCWHS2DL6, factYFC3GZ6WSFAZ, factYQ5RQCSKFADM, factQEDUN3IEQTTJ, factBIVHBCYWDSYK, factR5VVPBUOYRZA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17664 : Nat).testBit i.val) :=
  Core.mk_realises 17664 (dec_false factUYSNXCDOWGZH) (dec_false fact7IYNIPCIM2H5) (dec_false factJSL4YXTHPIW7) (dec_false factCR4ZLBOBO4AR) (dec_false factR7APERD2WPDO) (dec_false factG22KIXBEUYHX) (dec_false factFPNAV663O5VA) (dec_false factHWWCEY4TPJV4) (dec_true factSJPGGMUAO7AD) (dec_false fact476ZCWHS2DL6) (dec_true factYFC3GZ6WSFAZ) (dec_false factYQ5RQCSKFADM) (dec_false factQEDUN3IEQTTJ) (dec_false factBIVHBCYWDSYK) (dec_true factR5VVPBUOYRZA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17664 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises12⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17664 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factUYSNXCDOWGZH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact7IYNIPCIM2H5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factJSL4YXTHPIW7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factCR4ZLBOBO4AR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factR7APERD2WPDO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factG22KIXBEUYHX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factFPNAV663O5VA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factHWWCEY4TPJV4)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factSJPGGMUAO7AD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact476ZCWHS2DL6)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factYFC3GZ6WSFAZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factYQ5RQCSKFADM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQEDUN3IEQTTJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factBIVHBCYWDSYK)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factR5VVPBUOYRZA))
-- 000000001110001: sum(odd-even, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact6XNRD6XONAI6, factVFZJSIPMVWAE, factTDUEY6DJYZEE, factN4DWLD36VURY, factF2J4XCFLX4PI, factNQZBAXBU4HPR, fact42ZFKSB6FPGB, fact5Q4ZDEL2QBHM, factRZLPFZMOVPAQ, factSAQZYINLW3PN, factSNQI4K5LPSP2, factASLQKV655MBG, factJ4YIVB7DP5H7, factFFX7MJOXZ5XU, factVY565HL2KBJC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18176 : Nat).testBit i.val) :=
  Core.mk_realises 18176 (dec_false fact6XNRD6XONAI6) (dec_false factVFZJSIPMVWAE) (dec_false factTDUEY6DJYZEE) (dec_false factN4DWLD36VURY) (dec_false factF2J4XCFLX4PI) (dec_false factNQZBAXBU4HPR) (dec_false fact42ZFKSB6FPGB) (dec_false fact5Q4ZDEL2QBHM) (dec_true factRZLPFZMOVPAQ) (dec_true factSAQZYINLW3PN) (dec_true factSNQI4K5LPSP2) (dec_false factASLQKV655MBG) (dec_false factJ4YIVB7DP5H7) (dec_false factFFX7MJOXZ5XU) (dec_true factVY565HL2KBJC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18176 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises17⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18176 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact6XNRD6XONAI6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factVFZJSIPMVWAE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factTDUEY6DJYZEE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factN4DWLD36VURY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factF2J4XCFLX4PI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factNQZBAXBU4HPR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact42ZFKSB6FPGB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact5Q4ZDEL2QBHM)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factRZLPFZMOVPAQ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factSAQZYINLW3PN)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factSNQI4K5LPSP2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factASLQKV655MBG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJ4YIVB7DP5H7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factFFX7MJOXZ5XU)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factVY565HL2KBJC))
-- 000000100110001: sum(franklin-compact, omega-one-power-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) := ⟨factTGEQTTTFGWMO, factTRFZ6ELWP75V, factKYJPCV2B45BK, factGV64D3NO4GCS, factAODBGWE3IBSB, fact5KA5GNQDA23N, factMZJ2OLBCM3M2, factXZVQLIAHJLOD, factFUH7ZHVHPG6P, factLE76S2KNQNR6, factEUAY6FLYCGAL, factCCZSKJZJHQD2, factIYGEET5KJQ4G, factWGPKRKOF4YUL, fact2QTDBARLHGAZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) = (fun i ↦ (17984 : Nat).testBit i.val) :=
  Core.mk_realises 17984 (dec_false factTGEQTTTFGWMO) (dec_false factTRFZ6ELWP75V) (dec_false factKYJPCV2B45BK) (dec_false factGV64D3NO4GCS) (dec_false factAODBGWE3IBSB) (dec_false fact5KA5GNQDA23N) (dec_true factMZJ2OLBCM3M2) (dec_false factXZVQLIAHJLOD) (dec_false factFUH7ZHVHPG6P) (dec_true factLE76S2KNQNR6) (dec_true factEUAY6FLYCGAL) (dec_false factCCZSKJZJHQD2) (dec_false factIYGEET5KJQ4G) (dec_false factWGPKRKOF4YUL) (dec_true fact2QTDBARLHGAZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17984 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, realises30⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, ?_⟩
    exact Core.mk_realises 17984 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factTGEQTTTFGWMO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factTRFZ6ELWP75V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factKYJPCV2B45BK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factGV64D3NO4GCS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factAODBGWE3IBSB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5KA5GNQDA23N)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factMZJ2OLBCM3M2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXZVQLIAHJLOD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factFUH7ZHVHPG6P)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factLE76S2KNQNR6)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factEUAY6FLYCGAL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factCCZSKJZJHQD2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factIYGEET5KJQ4G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factWGPKRKOF4YUL)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact2QTDBARLHGAZ))
-- 000000100111101: omega-one-power-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (SequentialSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) := ⟨factW4ZQ3D76YRHM, factCWR6XWOFF6AW, factJCBDHJZ3XCAR, factYXRXIQZPLQ7J, fact4B4N6PV4GYFQ, fact6TAIMCRBL4TJ, factIYONJDJEIGUT, factMDH45OXALIFZ, factVVYVDEXPVHYY, factZU7YXBNJQNOO, fact6OMCN55WECYO, factFJMJPIHK5TPS, factVTT5HQ2VVCLC, factLGW44BEOSFLT, factHRSA2J3IZ34S⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) = (fun i ↦ (24128 : Nat).testBit i.val) :=
  Core.mk_realises 24128 (dec_false factW4ZQ3D76YRHM) (dec_false factCWR6XWOFF6AW) (dec_false factJCBDHJZ3XCAR) (dec_false factYXRXIQZPLQ7J) (dec_false fact4B4N6PV4GYFQ) (dec_false fact6TAIMCRBL4TJ) (dec_true factIYONJDJEIGUT) (dec_false factMDH45OXALIFZ) (dec_false factVVYVDEXPVHYY) (dec_true factZU7YXBNJQNOO) (dec_true fact6OMCN55WECYO) (dec_true factFJMJPIHK5TPS) (dec_true factVTT5HQ2VVCLC) (dec_false factLGW44BEOSFLT) (dec_true factHRSA2J3IZ34S)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24128 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)), inferInstance, realises32⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 24128 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factW4ZQ3D76YRHM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factCWR6XWOFF6AW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factJCBDHJZ3XCAR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factYXRXIQZPLQ7J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4B4N6PV4GYFQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact6TAIMCRBL4TJ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factIYONJDJEIGUT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factMDH45OXALIFZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factVVYVDEXPVHYY)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factZU7YXBNJQNOO)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact6OMCN55WECYO)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factFJMJPIHK5TPS)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factVTT5HQ2VVCLC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factLGW44BEOSFLT)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factHRSA2J3IZ34S))
-- 000000101110001: sum(franklin-compact, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact6K7OGKJRPMH3, factC774OHUB5WPB, factT474BD2A6KSF, fact4MWMXKE33S36, factLX557MEI2TQC, factZ3LPW2GWYHCI, factOTFXXDXJ5U2L, factF7RJTAP4CEPD, factATVHHD6LF2LL, factYFMB4OAENJBA, factB4EKMIWG27NT, factIW4BBB5RPMBD, factNHW6RXS64UYE, factZRHYQYPWQR5P, fact2OMMGIS6V7YY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (18240 : Nat).testBit i.val) :=
  Core.mk_realises 18240 (dec_false fact6K7OGKJRPMH3) (dec_false factC774OHUB5WPB) (dec_false factT474BD2A6KSF) (dec_false fact4MWMXKE33S36) (dec_false factLX557MEI2TQC) (dec_false factZ3LPW2GWYHCI) (dec_true factOTFXXDXJ5U2L) (dec_false factF7RJTAP4CEPD) (dec_true factATVHHD6LF2LL) (dec_true factYFMB4OAENJBA) (dec_true factB4EKMIWG27NT) (dec_false factIW4BBB5RPMBD) (dec_false factNHW6RXS64UYE) (dec_false factZRHYQYPWQR5P) (dec_true fact2OMMGIS6V7YY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18240 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises40⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 18240 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact6K7OGKJRPMH3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factC774OHUB5WPB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factT474BD2A6KSF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact4MWMXKE33S36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factLX557MEI2TQC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factZ3LPW2GWYHCI)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factOTFXXDXJ5U2L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factF7RJTAP4CEPD)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factATVHHD6LF2LL)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factYFMB4OAENJBA)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factB4EKMIWG27NT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factIW4BBB5RPMBD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factNHW6RXS64UYE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factZRHYQYPWQR5P)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact2OMMGIS6V7YY))
-- 000001100110001: sum(franklin-compact, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) := ⟨fact2E2C4RE65JDT, factEUTKUIOPVMQX, factTVWIV3AQVHFP, fact2LTKRYGGWCDK, fact7KVMMZLHHYTN, fact7FL7TU7PDFWQ, factRNUYHHFTTI2V, factLQGBK6ODYG7Y, factL3XHPADLYVGC, factVFQRMFKBOUFX, factSS43F4DFCCYA, factLHHQZHC45UET, factMOSFKCKTHDNO, factZBXHRT56LNU4, factEMVTCADIL5NJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (18016 : Nat).testBit i.val) :=
  Core.mk_realises 18016 (dec_false fact2E2C4RE65JDT) (dec_false factEUTKUIOPVMQX) (dec_false factTVWIV3AQVHFP) (dec_false fact2LTKRYGGWCDK) (dec_false fact7KVMMZLHHYTN) (dec_true fact7FL7TU7PDFWQ) (dec_true factRNUYHHFTTI2V) (dec_false factLQGBK6ODYG7Y) (dec_false factL3XHPADLYVGC) (dec_true factVFQRMFKBOUFX) (dec_true factSS43F4DFCCYA) (dec_false factLHHQZHC45UET) (dec_false factMOSFKCKTHDNO) (dec_false factZBXHRT56LNU4) (dec_true factEMVTCADIL5NJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18016 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, realises52⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 18016 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact2E2C4RE65JDT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factEUTKUIOPVMQX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factTVWIV3AQVHFP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact2LTKRYGGWCDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7KVMMZLHHYTN)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact7FL7TU7PDFWQ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factRNUYHHFTTI2V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factLQGBK6ODYG7Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factL3XHPADLYVGC)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factVFQRMFKBOUFX)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factSS43F4DFCCYA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factLHHQZHC45UET)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factMOSFKCKTHDNO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factZBXHRT56LNU4)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factEMVTCADIL5NJ))
-- 100000100110001: sum(coherent-fan, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (T1Space ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factBHTA7CDRC4MJ, factLLAK7TFXZEOF, fact3KGS4ZIXNSGM, factWNTK3SX76DHK, factWACVFSOUH7C4, factDE4UT2ZAUHV4, factZCLUNKQUZYGY, factEQE7O2NKQZZH, fact4QOHENZBOJWV, fact3OYZ7UTUECJY, factYEZK3B35ZCCR, factE4EESTTMCMNE, factGXJWCYDQNBHY, factT57STQD2G5L6, factCF6T3JUHAXJX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17985 : Nat).testBit i.val) :=
  Core.mk_realises 17985 (dec_true factBHTA7CDRC4MJ) (dec_false factLLAK7TFXZEOF) (dec_false fact3KGS4ZIXNSGM) (dec_false factWNTK3SX76DHK) (dec_false factWACVFSOUH7C4) (dec_false factDE4UT2ZAUHV4) (dec_true factZCLUNKQUZYGY) (dec_false factEQE7O2NKQZZH) (dec_false fact4QOHENZBOJWV) (dec_true fact3OYZ7UTUECJY) (dec_true factYEZK3B35ZCCR) (dec_false factE4EESTTMCMNE) (dec_false factGXJWCYDQNBHY) (dec_false factT57STQD2G5L6) (dec_true factCF6T3JUHAXJX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17985 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises93⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17985 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factBHTA7CDRC4MJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factLLAK7TFXZEOF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact3KGS4ZIXNSGM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factWNTK3SX76DHK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factWACVFSOUH7C4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factDE4UT2ZAUHV4)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factZCLUNKQUZYGY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factEQE7O2NKQZZH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4QOHENZBOJWV)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact3OYZ7UTUECJY)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factYEZK3B35ZCCR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factE4EESTTMCMNE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factGXJWCYDQNBHY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factT57STQD2G5L6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factCF6T3JUHAXJX))
-- 100000100111101: sum(long-ray, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) := ⟨factQ7YX5H2Z564Q, fact2RKCZ7RRGUXV, factGE45EKF4UHAZ, factRCUEUNJF3XBU, factKMRFUO7OKTII, factF4KO5QCLNAKX, factRFSVCGSU3BPX, factOWWHLX4EM7ST, fact4FIFWBYRMIDD, factK7EAQNLFOBK7, factE5XEWISN25GR, factHHTUFFWCUPEL, fact2TMWBTYMIBC7, factNB66J227KBPO, fact6DV3UA7QZML3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (24129 : Nat).testBit i.val) :=
  Core.mk_realises 24129 (dec_true factQ7YX5H2Z564Q) (dec_false fact2RKCZ7RRGUXV) (dec_false factGE45EKF4UHAZ) (dec_false factRCUEUNJF3XBU) (dec_false factKMRFUO7OKTII) (dec_false factF4KO5QCLNAKX) (dec_true factRFSVCGSU3BPX) (dec_false factOWWHLX4EM7ST) (dec_false fact4FIFWBYRMIDD) (dec_true factK7EAQNLFOBK7) (dec_true factE5XEWISN25GR) (dec_true factHHTUFFWCUPEL) (dec_true fact2TMWBTYMIBC7) (dec_false factNB66J227KBPO) (dec_true fact6DV3UA7QZML3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24129 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises95⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 24129 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factQ7YX5H2Z564Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact2RKCZ7RRGUXV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factGE45EKF4UHAZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factRCUEUNJF3XBU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factKMRFUO7OKTII)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factF4KO5QCLNAKX)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factRFSVCGSU3BPX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factOWWHLX4EM7ST)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4FIFWBYRMIDD)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factK7EAQNLFOBK7)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factE5XEWISN25GR)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factHHTUFFWCUPEL)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact2TMWBTYMIBC7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factNB66J227KBPO)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact6DV3UA7QZML3))
-- 100000101010001: sum(telophase, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factEXWIUJXEJ3JE, factVKFMIFDNEYFK, factYE6B4QOF6GDD, factHSYS4RX3GJ5M, factSE3HLYYDICH3, factIOKP33XAULSG, fact42KEHD56PYXB, fact4DFIEQSGNFQC, factJMOWHOYK6FQ3, factMHGPWKY54K6L, fact6JHTWJ5CWR3P, factPME7WNY6UDEK, factMJTYYXRCCHYF, factS5KIR6V4NM54, factDJ2GQ75BJFGJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17729 : Nat).testBit i.val) :=
  Core.mk_realises 17729 (dec_true factEXWIUJXEJ3JE) (dec_false factVKFMIFDNEYFK) (dec_false factYE6B4QOF6GDD) (dec_false factHSYS4RX3GJ5M) (dec_false factSE3HLYYDICH3) (dec_false factIOKP33XAULSG) (dec_true fact42KEHD56PYXB) (dec_false fact4DFIEQSGNFQC) (dec_true factJMOWHOYK6FQ3) (dec_false factMHGPWKY54K6L) (dec_true fact6JHTWJ5CWR3P) (dec_false factPME7WNY6UDEK) (dec_false factMJTYYXRCCHYF) (dec_false factS5KIR6V4NM54) (dec_true factDJ2GQ75BJFGJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17729 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises98⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17729 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factEXWIUJXEJ3JE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factVKFMIFDNEYFK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factYE6B4QOF6GDD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factHSYS4RX3GJ5M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factSE3HLYYDICH3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factIOKP33XAULSG)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact42KEHD56PYXB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact4DFIEQSGNFQC)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factJMOWHOYK6FQ3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factMHGPWKY54K6L)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact6JHTWJ5CWR3P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factPME7WNY6UDEK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factMJTYYXRCCHYF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factS5KIR6V4NM54)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factDJ2GQ75BJFGJ))
-- 100001100110001: sum(coherent-fan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨factVBT32EIIHNYR, factQSYVKIYGQMQ6, fact63OQX6GHLQHC, factGDU4NOIF3URI, fact525SYON5QG25, factJSDICRXLUPG4, factK7CJTGCGAPFJ, factK6GP4FTZUP7U, factIWJZSOJWZIZC, factNLSCXPXXNU7I, factQSVD2P6BYMWQ, factSG6TF5NON5DH, factD5M5XCFWZZO6, factBSZJONZNGTJF, factAPCV3LU6RC3I⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18017 : Nat).testBit i.val) :=
  Core.mk_realises 18017 (dec_true factVBT32EIIHNYR) (dec_false factQSYVKIYGQMQ6) (dec_false fact63OQX6GHLQHC) (dec_false factGDU4NOIF3URI) (dec_false fact525SYON5QG25) (dec_true factJSDICRXLUPG4) (dec_true factK7CJTGCGAPFJ) (dec_false factK6GP4FTZUP7U) (dec_false factIWJZSOJWZIZC) (dec_true factNLSCXPXXNU7I) (dec_true factQSVD2P6BYMWQ) (dec_false factSG6TF5NON5DH) (dec_false factD5M5XCFWZZO6) (dec_false factBSZJONZNGTJF) (dec_true factAPCV3LU6RC3I)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18017 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises113⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18017 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factVBT32EIIHNYR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factQSYVKIYGQMQ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact63OQX6GHLQHC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factGDU4NOIF3URI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact525SYON5QG25)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factJSDICRXLUPG4)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factK7CJTGCGAPFJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factK6GP4FTZUP7U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factIWJZSOJWZIZC)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factNLSCXPXXNU7I)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factQSVD2P6BYMWQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factSG6TF5NON5DH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factD5M5XCFWZZO6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factBSZJONZNGTJF)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factAPCV3LU6RC3I))
-- 111110000111101: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (T1Space ℚ) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (TopologyByExample.KCSquare ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(CountablyCompactSpace ℚ)) ∧ (¬(TopologyByExample.AnticompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (SequentialSpace ℚ) ∧ (FrechetUrysohnSpace ℚ) ∧ (FirstCountableTopology ℚ) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ℚ)) ∧ (TopologyByExample.CountablyTightSpace ℚ) := ⟨fact4SCEPGJRVRKA, fact4S54UAKKTIT2, factRFIC565XV2UI, factTH2BADY43GO7, factSBGRYH22XIHE, factTHHTKWQCMWS4, factH75TR5EQ2MNL, factE3OQKXVHASUG, Shared01.factLHNDMJ4TZGKV, Shared01.factQNFSVPDS6ZDY, Shared01.factGCPBXZX7FQMY, Shared01.factJSR36EZ2ZN2O, Shared01.factHV5EBVTKVIGZ, factJ5Z4NJCIWV2K, Shared01.fact7CZJLJNDK3XZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (ℚ) = (fun i ↦ (24095 : Nat).testBit i.val) :=
  Core.mk_realises 24095 (dec_true fact4SCEPGJRVRKA) (dec_true fact4S54UAKKTIT2) (dec_true factRFIC565XV2UI) (dec_true factTH2BADY43GO7) (dec_true factSBGRYH22XIHE) (dec_false factTHHTKWQCMWS4) (dec_false factH75TR5EQ2MNL) (dec_false factE3OQKXVHASUG) (dec_false Shared01.factLHNDMJ4TZGKV) (dec_true Shared01.factQNFSVPDS6ZDY) (dec_true Shared01.factGCPBXZX7FQMY) (dec_true Shared01.factJSR36EZ2ZN2O) (dec_true Shared01.factHV5EBVTKVIGZ) (dec_false factJ5Z4NJCIWV2K) (dec_true Shared01.fact7CZJLJNDK3XZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24095 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℚ), inferInstance, realises190⟩
  | let smallEquiv := (equivShrink.{0} (ℚ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℚ), inferInstance, ?_⟩
    exact Core.mk_realises 24095 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact4SCEPGJRVRKA)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact4S54UAKKTIT2)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factRFIC565XV2UI)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factTH2BADY43GO7)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factSBGRYH22XIHE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factTHHTKWQCMWS4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factH75TR5EQ2MNL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factE3OQKXVHASUG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factLHNDMJ4TZGKV)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factQNFSVPDS6ZDY)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factGCPBXZX7FQMY)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factJSR36EZ2ZN2O)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.factHV5EBVTKVIGZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJ5Z4NJCIWV2K)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact7CZJLJNDK3XZ))
-- 111110101110001: sum(long-ray, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨Shared01.factBBUS6ANOJ632, factRJVFYDOOHVOU, factTBDVWQOTJVX2, factFKRKZDCGLVZ4, factPPEVBQBQVEGH, Shared01.fact24VM4XZZPYN3, Shared01.factQWBIQ2B5Y4JR, factGDY6ENYDPDWX, Shared01.factEGOYR7WJHS5M, factVWP5RY5NJKW4, Shared01.factX2VNFOGDU7WW, Shared01.factF6DRYS6QGCEC, Shared01.factBUMCQDEEN52C, factQTBFZFGICN5A, Shared01.factI7FIDMT444HN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18271 : Nat).testBit i.val) :=
  Core.mk_realises 18271 (dec_true Shared01.factBBUS6ANOJ632) (dec_true factRJVFYDOOHVOU) (dec_true factTBDVWQOTJVX2) (dec_true factFKRKZDCGLVZ4) (dec_true factPPEVBQBQVEGH) (dec_false Shared01.fact24VM4XZZPYN3) (dec_true Shared01.factQWBIQ2B5Y4JR) (dec_false factGDY6ENYDPDWX) (dec_true Shared01.factEGOYR7WJHS5M) (dec_true factVWP5RY5NJKW4) (dec_true Shared01.factX2VNFOGDU7WW) (dec_false Shared01.factF6DRYS6QGCEC) (dec_false Shared01.factBUMCQDEEN52C) (dec_false factQTBFZFGICN5A) (dec_true Shared01.factI7FIDMT444HN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18271 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises207⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18271 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factBBUS6ANOJ632)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factRJVFYDOOHVOU)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factTBDVWQOTJVX2)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factFKRKZDCGLVZ4)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factPPEVBQBQVEGH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact24VM4XZZPYN3)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factQWBIQ2B5Y4JR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGDY6ENYDPDWX)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factEGOYR7WJHS5M)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factVWP5RY5NJKW4)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factX2VNFOGDU7WW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.factF6DRYS6QGCEC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factBUMCQDEEN52C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factQTBFZFGICN5A)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factI7FIDMT444HN))
-- 111111101110001: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (T1Space TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space) ∧ (T2Space TopologyByExample.FranklinCompact.Space) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space) ∧ (CountablyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (LocallyCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) := ⟨Shared01.fact7GPQMHMZ2FWU, Shared01.fact2IYCFLSKQY3X, Shared01.factKUKCSCERBFJS, Shared01.factSTALECPAC5S5, Shared01.factBXZE7NGBNAYX, Shared01.factRC3FUE2NFOHG, Shared01.fact7MVMRALPLNRM, Shared01.factHAZ44ZT2Z2NG, Shared01.factRMX5KNSY5QWS, Shared01.factQWKCPFDIPXQP, Shared01.factVLPGSHHQMWD3, Shared01.factNYM7LZU4CV6S, Shared01.factEIF6WO4HPCG6, Shared01.factITQXECPRCPI5, Shared01.factTEJQOTZ3D6ZQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (18303 : Nat).testBit i.val) :=
  Core.mk_realises 18303 (dec_true Shared01.fact7GPQMHMZ2FWU) (dec_true Shared01.fact2IYCFLSKQY3X) (dec_true Shared01.factKUKCSCERBFJS) (dec_true Shared01.factSTALECPAC5S5) (dec_true Shared01.factBXZE7NGBNAYX) (dec_true Shared01.factRC3FUE2NFOHG) (dec_true Shared01.fact7MVMRALPLNRM) (dec_false Shared01.factHAZ44ZT2Z2NG) (dec_true Shared01.factRMX5KNSY5QWS) (dec_true Shared01.factQWKCPFDIPXQP) (dec_true Shared01.factVLPGSHHQMWD3) (dec_false Shared01.factNYM7LZU4CV6S) (dec_false Shared01.factEIF6WO4HPCG6) (dec_false Shared01.factITQXECPRCPI5) (dec_true Shared01.factTEJQOTZ3D6ZQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18303 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, realises214⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FranklinCompact.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FranklinCompact.Space), inferInstance, ?_⟩
    exact Core.mk_realises 18303 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact7GPQMHMZ2FWU)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact2IYCFLSKQY3X)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.factKUKCSCERBFJS)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.factSTALECPAC5S5)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.factBXZE7NGBNAYX)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factRC3FUE2NFOHG)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact7MVMRALPLNRM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factHAZ44ZT2Z2NG)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factRMX5KNSY5QWS)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factQWKCPFDIPXQP)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factVLPGSHHQMWD3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.factNYM7LZU4CV6S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factEIF6WO4HPCG6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.factITQXECPRCPI5)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factTEJQOTZ3D6ZQ))
end TopologyByExample.Slices.WeakSeparation.Witnesses
