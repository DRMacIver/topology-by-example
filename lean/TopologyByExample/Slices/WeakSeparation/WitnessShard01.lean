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
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.ScatteredGaps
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp7FPFFF2W7SHW := (TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spLQGL3R2EHKC5 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev spZMG6T5LCRT5F := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spOI2NLJ6DTUWJ := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev spACNVJAP47GLC := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev spCVKLX6SOZUGT := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)
private noncomputable abbrev spVQCVHOYYGNCD := (ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev spGCRRILW4FVBW := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev spXWQ7UU7SR6KO := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp6G6CSRRXEO76 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev sp2UKJWYX2QWYH := (Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)
private noncomputable abbrev sp5NFZT65KYUUR := (Circle × Circle) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev sp5S5ZBJKTXK6O := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private theorem factSY6YQSVV3CR2 : ¬(T1Space (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factILG5NQBYC4AG : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factYAGQLNDBUH2J : ¬(TopologyByExample.KCSpace (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5SYPHLUR7BIO («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact3FP4A7TMY2SI : ¬(TopologyByExample.KCSquare (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5KASPFVMCWP5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact6W3EV25PG4BZ : ¬(T2Space (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factLIX4SJUFHPHB («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factTQTVL456KSBU : ¬(CompactSpace (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact26UGAWYRPC7Z : ¬(CountablyCompactSpace (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factC7KK2MXUTM5Q : ¬(TopologyByExample.AnticompactSpace TopologyByExample.RankExtension) :=
  propLogicHSOW4744KAQM _ _ Shared00.factJOTHK6TGEHJS (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.RankExtension)))
private theorem factX3DC3ELSAJTT : ¬(TopologyByExample.AnticompactSpace (sp6G6CSRRXEO76)) :=
  propLogicEORSNBC7IGRK _ _ _ factC7KK2MXUTM5Q («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factI3AYGEYKUJPT : ¬(LocallyCompactSpace (sp6G6CSRRXEO76)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact6SNY6ZMRZGXM («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factDEEXH26NS5KL : ¬(TopologyByExample.CoherentSpace (sp6G6CSRRXEO76)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJOTHK6TGEHJS («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factIQURGNW62U2A : ¬(SequentialSpace (sp6G6CSRRXEO76)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4A4SX76YGZJZ («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factPKLSIUPJQJJW : ¬(FrechetUrysohnSpace (sp6G6CSRRXEO76)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXJ6FJIUZMYUT («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factVDMAVPNL42SN : ¬(FirstCountableTopology (sp6G6CSRRXEO76)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ7YULJQPGXNI («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factBJR7HKO5YGIG : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
private theorem factDKTPOFOVOVIS : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factPG3ZXG4WNWDW Shared00.factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
private theorem factASQC6AUVKPC3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBJR7HKO5YGIG factDKTPOFOVOVIS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h39 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h39
  have h38 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h39
    exact (inferInstance))
  exact h38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionF637V35DXUHK : Nonempty (WithTopology Bool ⊤) := by
  have h42 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h42
  have h41 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h42
    exact (inferInstance))
  exact h41
private theorem factH4ZCT2WFQTW7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h40 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h43 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factASQC6AUVKPC3 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
private theorem factOMSP3MZ5Z6RI : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ factH4ZCT2WFQTW7 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
private theorem factJ4YT6MFTMRQP : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6G6CSRRXEO76)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factOMSP3MZ5Z6RI («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact53QMVAUPXQEC : TopologyByExample.CountablyTightSpace (sp6G6CSRRXEO76) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factS74JABCRE3RR Shared00.factB5VDESQLSQKZ («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem factU77UANQINLW6 : ¬(T1Space (spACNVJAP47GLC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem fact4GRAJLNLAQYY : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spACNVJAP47GLC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factNGS5CUCK37NE : ¬(TopologyByExample.KCSpace (spACNVJAP47GLC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factCN226FE5NKRE : ¬(TopologyByExample.KCSquare (spACNVJAP47GLC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factAVRGWL43QETM : ¬(T2Space (spACNVJAP47GLC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem fact5KIPVCJV772T : CompactSpace (spACNVJAP47GLC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCWQN66X35RGP Shared00.fact3GZWM4AFEHR4 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factBRBZJV5SOXHP : CountablyCompactSpace (spACNVJAP47GLC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.factABS7NT6WJMW5 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factMGCO6RMQDX3F : ¬(TopologyByExample.AnticompactSpace (spACNVJAP47GLC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factGMVRYCWPTOIP : ¬(LocallyCompactSpace (spACNVJAP47GLC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6SNY6ZMRZGXM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factVUGWQY5664QJ : ¬(TopologyByExample.CoherentSpace (spACNVJAP47GLC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJOTHK6TGEHJS («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factVGCQKKC57PNY : ¬(SequentialSpace (spACNVJAP47GLC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4A4SX76YGZJZ («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factAINR2SWIQPXC : ¬(FrechetUrysohnSpace (spACNVJAP47GLC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXJ6FJIUZMYUT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factJXDH4OXGVK6Y : ¬(FirstCountableTopology (spACNVJAP47GLC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ7YULJQPGXNI («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem fact4B2AUWBFIQ57 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spACNVJAP47GLC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem factNSOPE7DBI2NG : TopologyByExample.CountablyTightSpace (spACNVJAP47GLC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.factB5VDESQLSQKZ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RankExtension)))
private theorem fact5KGVHUD6SAUR : ¬(T1Space (spZMG6T5LCRT5F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUW47EXR57TBM : ¬(T1Space (sp7FPFFF2W7SHW)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5KGVHUD6SAUR («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factO4YH5FPTHOTT : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factX5LFRY6VHOLM : ¬(TopologyByExample.KCSpace (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factHBBQE4NFP6JC : ¬(TopologyByExample.KCSquare (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factWZK5DPBQIR7G : ¬(T2Space (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factG3ZXRMFZMX6H : CompactSpace (spZMG6T5LCRT5F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCWQN66X35RGP Shared00.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIM7WBPPSFPSD : CompactSpace (sp7FPFFF2W7SHW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF2BCYRGBHY5T factG3ZXRMFZMX6H («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factGPDGIDODASEK : CountablyCompactSpace (spZMG6T5LCRT5F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJTVW4QFOOE32 : CountablyCompactSpace (sp7FPFFF2W7SHW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRL2Z4GLIPFLY factGPDGIDODASEK («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factTYPUUDHBBWYY : ¬(TopologyByExample.AnticompactSpace (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factRBLPJXIINUBO : ¬(LocallyCompactSpace (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factV7H6QZ24Q4EM : ¬(TopologyByExample.CoherentSpace (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factEW4F3EUQKLA7 : SequentialSpace (spZMG6T5LCRT5F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXALJ3UCS54XK Shared00.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factM3AFXW33EO3A : SequentialSpace (sp7FPFFF2W7SHW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3YFKN7UNXUZF factEW4F3EUQKLA7 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factXET7V2JC26ZU : ¬(FrechetUrysohnSpace (spZMG6T5LCRT5F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNRQHVYGQGEN6 : ¬(FrechetUrysohnSpace (sp7FPFFF2W7SHW)) :=
  propLogicEORSNBC7IGRK _ _ _ factXET7V2JC26ZU («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factHCWYL7NYOCG2 : ¬(FirstCountableTopology (spZMG6T5LCRT5F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSDCVD6TJC52K : ¬(FirstCountableTopology (sp7FPFFF2W7SHW)) :=
  propLogicEORSNBC7IGRK _ _ _ factHCWYL7NYOCG2 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem fact7NIQ5AREGUWL : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7FPFFF2W7SHW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factDTU44FPJFJK3 : TopologyByExample.CountablyTightSpace (spZMG6T5LCRT5F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFQULEHST4BGK : TopologyByExample.CountablyTightSpace (sp7FPFFF2W7SHW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYOASZGDLHPCT factDTU44FPJFJK3 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (spZMG6T5LCRT5F)))
private theorem factLXB57E2DH32K : ¬(T1Space (spCVKLX6SOZUGT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factWD5LACIL3CQM : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spCVKLX6SOZUGT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factD6YY3R2F2423 : ¬(TopologyByExample.KCSpace (spCVKLX6SOZUGT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factV5KBGF7MFOU3 : ¬(TopologyByExample.KCSquare (spCVKLX6SOZUGT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factPXWEZ3ZALUYH : ¬(T2Space (spCVKLX6SOZUGT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factERSEPYEJNFY4 : CompactSpace (spCVKLX6SOZUGT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCWQN66X35RGP Shared00.factF2BCYRGBHY5T («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem fact4MGXCSOJKM2L : CountablyCompactSpace (spCVKLX6SOZUGT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.factRL2Z4GLIPFLY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factRQ6YJ3LH4ZUY : ¬(TopologyByExample.AnticompactSpace (spCVKLX6SOZUGT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factGTJWZUYYT66W : ¬(LocallyCompactSpace (spCVKLX6SOZUGT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factQ35PPVVYIZHE : ¬(TopologyByExample.CoherentSpace (spCVKLX6SOZUGT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factIS4XLW4BJ5CO : SequentialSpace (spCVKLX6SOZUGT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXALJ3UCS54XK Shared00.fact3YFKN7UNXUZF («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factBKEVUZDYJEJ6 : FrechetUrysohnSpace (spCVKLX6SOZUGT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5CYEVUA4MEYJ Shared00.factQHV3JTA7YOXH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factO6DBYFBTQIVR : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factG7FXEVAEKDH4 Shared00.factFTT4A2X52POO («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem factZH3DW26TIWHV : FirstCountableTopology (spCVKLX6SOZUGT) :=
  propLogicWZFWVUAVDWQS _ _ _ factO6DBYFBTQIVR Shared00.factI4E6IIJ7ZKE5 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem fact2NFY6J6JAAA7 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spCVKLX6SOZUGT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factB5SOXJOZVKRB : TopologyByExample.CountablyTightSpace (spCVKLX6SOZUGT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.factYOASZGDLHPCT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.MultiFan)))
private theorem factVK6SVVBT35OC : ¬(T1Space (spOI2NLJ6DTUWJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factECFNWWJVR7VL : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spOI2NLJ6DTUWJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factX3BQNKWB7BGT : ¬(TopologyByExample.KCSpace (spOI2NLJ6DTUWJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factNLYEK6L5T5P6 : ¬(TopologyByExample.KCSquare (spOI2NLJ6DTUWJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factDUEYNQ7GHGYI : ¬(T2Space (spOI2NLJ6DTUWJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factEA7RYN5Z5J2H : CompactSpace (spOI2NLJ6DTUWJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCWQN66X35RGP Shared00.factJK3OWAST366I («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact6Z7MAQZW27RS : CountablyCompactSpace (spOI2NLJ6DTUWJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.fact5AA23YSIM3WA («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factGH45PIJJU3BK : ¬(TopologyByExample.AnticompactSpace (spOI2NLJ6DTUWJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factZKLGZRHFLDQY : ¬(LocallyCompactSpace (spOI2NLJ6DTUWJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHWRK3F4QSMKT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factAI35KGCDWD6O : TopologyByExample.CoherentSpace (spOI2NLJ6DTUWJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFH7UPCXXE4IB Shared00.factDRYAHW3W2IH7 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factJPCOQDO45UXY : ¬(SequentialSpace (spOI2NLJ6DTUWJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUFNCET4A3VTI («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factHDGHBDFPXR2N : ¬(FrechetUrysohnSpace (spOI2NLJ6DTUWJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDGELAEDQBNEJ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factUX5MEM3AO2TU : ¬(FirstCountableTopology (spOI2NLJ6DTUWJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYODMIJ62T6OV («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factL6F5XW5H2ZZS : ¬(TopologyByExample.SequentiallyDiscreteSpace (spOI2NLJ6DTUWJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact5MO3J2OGCBX7 : TopologyByExample.CountablyTightSpace (spOI2NLJ6DTUWJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.factQ5HQWZMTMN4I («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factEVTJSPUVG54V : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spZMG6T5LCRT5F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4DNAKW6APLIK : ¬(TopologyByExample.KCSpace (spZMG6T5LCRT5F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMPH7NPXYEOVD : ¬(TopologyByExample.KCSquare (spZMG6T5LCRT5F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUPWYWH6UTHGM : ¬(T2Space (spZMG6T5LCRT5F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKGBV4MKNNDPI : ¬(TopologyByExample.AnticompactSpace (spZMG6T5LCRT5F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHXYCF6OLLMOI : LocallyCompactSpace (spZMG6T5LCRT5F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBZMFL7VBRMKF Shared00.factRMX5KNSY5QWS («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factCZBNRJU2QML2 : TopologyByExample.CoherentSpace (spZMG6T5LCRT5F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFH7UPCXXE4IB Shared00.factQWKCPFDIPXQP («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factA54I62T35EQW : ¬(TopologyByExample.SequentiallyDiscreteSpace (spZMG6T5LCRT5F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLA5QAPF7AHKC : T1Space (spGCRRILW4FVBW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7GPQMHMZ2FWU Shared00.factYQP7SNJRA4WB («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factFPKLVQE2WE7E : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spGCRRILW4FVBW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factC2G3VPR4RUIB («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem fact2KBPFOBUIEMV : ¬(TopologyByExample.KCSpace (spGCRRILW4FVBW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLLNJ35IC6ROZ («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem fact7F4VOZM6BOID : ¬(TopologyByExample.KCSquare (spGCRRILW4FVBW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFAETFYZVB4Q2 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factY5C3Z677MRBT : ¬(T2Space (spGCRRILW4FVBW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZQZ54IRGLDTG («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factJSEHTENLFERV : ¬(CompactSpace (spGCRRILW4FVBW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUT47LE5YPJP6 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factIREATKQAJVPX : ¬(CountablyCompactSpace (spGCRRILW4FVBW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPDIS6EVC2TD4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factAHHWA3JZANOY : ¬(TopologyByExample.AnticompactSpace (spGCRRILW4FVBW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factFRGCPQGUIJFB : LocallyCompactSpace (spGCRRILW4FVBW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRMX5KNSY5QWS Shared00.factLLXOBXNNHAVC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factAMJ2SQBOFM42 : ¬(TopologyByExample.CoherentSpace (spGCRRILW4FVBW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLOEXBYRG2VHU («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factUY2NPIGIQD63 : SequentialSpace (spGCRRILW4FVBW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVLPGSHHQMWD3 Shared00.factJBTCPEXFNIAL («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factQAHHJC3WOGF7 : ¬(FrechetUrysohnSpace (spGCRRILW4FVBW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factVEF47GN5QLXH : ¬(FirstCountableTopology (spGCRRILW4FVBW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem fact2CUKQHTWXL53 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spGCRRILW4FVBW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factFY6SXZHSTYCQ : TopologyByExample.CountablyTightSpace (spGCRRILW4FVBW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTEJQOTZ3D6ZQ Shared00.fact23ATKOJBE77U («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.LineWithOrigins Bool)))
private theorem factPQN3R6SSRHY5 : T1Space (spXWQ7UU7SR6KO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYXJTH4IA6D4 Shared00.fact7GPQMHMZ2FWU («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factN65A6T5K77OQ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spXWQ7UU7SR6KO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSZXSKFEK7XNU : ¬(TopologyByExample.KCSpace (spXWQ7UU7SR6KO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRBXWER6STY6E : ¬(TopologyByExample.KCSquare (spXWQ7UU7SR6KO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSPKX2CFY5K57 : ¬(T2Space (spXWQ7UU7SR6KO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factG5MP3R2OXWBN : CompactSpace (spXWQ7UU7SR6KO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF2BCYRGBHY5T Shared00.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factY5W735YICGBY : CountablyCompactSpace (spXWQ7UU7SR6KO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRL2Z4GLIPFLY Shared00.fact7MVMRALPLNRM («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXM4MFVQSPUUY : ¬(TopologyByExample.AnticompactSpace (spXWQ7UU7SR6KO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMXLYSGY4KFTF : ¬(LocallyCompactSpace (spXWQ7UU7SR6KO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factF3BLC3UKFRVQ : ¬(TopologyByExample.CoherentSpace (spXWQ7UU7SR6KO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGSWIA6UHO4PD : SequentialSpace (spXWQ7UU7SR6KO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3YFKN7UNXUZF Shared00.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUD5JUKQB7ZOO : ¬(FrechetUrysohnSpace (spXWQ7UU7SR6KO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAVOEKF6IJYWW : ¬(FirstCountableTopology (spXWQ7UU7SR6KO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDWLPA42KXLKH : ¬(TopologyByExample.SequentiallyDiscreteSpace (spXWQ7UU7SR6KO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZXZNTED3DIX5 : TopologyByExample.CountablyTightSpace (spXWQ7UU7SR6KO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYOASZGDLHPCT Shared00.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factCZZVAD2LA7HH : T1Space (sp5S5ZBJKTXK6O) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factT27H2U5S2QYM («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factJE5S6V26FJQQ : TopologyByExample.UniqueSequentialLimitsSpace (sp5S5ZBJKTXK6O) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.factFQLI3P7SOETA («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factVMFL6E4I7L2S : ¬(TopologyByExample.KCSpace (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZZA6VJ7TL4ID («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factFDO25AQ53WPL : ¬(TopologyByExample.KCSquare (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUTW3XGP3ZZDZ («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factA6BV2S6KNTIP : ¬(T2Space (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7JDXZC3OIBBZ («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact5ZQA2G3RGS6A : ¬(CompactSpace (sp5S5ZBJKTXK6O)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factYA3TUAEADDWD : ¬(CountablyCompactSpace (sp5S5ZBJKTXK6O)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factNK2AY5FB2ETS : ¬(TopologyByExample.AnticompactSpace (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factO2I25OERMAPY («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factU72TAOBFRH6Y : ¬(LocallyCompactSpace (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHWRK3F4QSMKT («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factQJUXNPHLBSMU : TopologyByExample.CoherentSpace (sp5S5ZBJKTXK6O) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.factDRYAHW3W2IH7 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact7BOPWJC2CVHR : ¬(SequentialSpace (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUFNCET4A3VTI («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factQA2QRLY22M3G : ¬(FrechetUrysohnSpace (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDGELAEDQBNEJ («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factD73IOLQWLYTO : ¬(FirstCountableTopology (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYODMIJ62T6OV («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factP5NWXOCEGXDJ : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5S5ZBJKTXK6O)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWK2FGM4PTPYF («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factWSAOJWSKWTKF : TopologyByExample.CountablyTightSpace (sp5S5ZBJKTXK6O) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF Shared00.factQ5HQWZMTMN4I («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem factI4ZNELGII6IF : T1Space (sp5NFZT65KYUUR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW4GWKEEKABAF Shared00.factGKKB7IZNHC63 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact63YCZWLMO47B : TopologyByExample.UniqueSequentialLimitsSpace (sp5NFZT65KYUUR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSX5TO6WAI4PI Shared00.factY4AH5QMH26XT («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factV34Q5PCEMGZK : ¬(TopologyByExample.KCSpace (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOIOKDK7S2UMK («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factQDJ5ELOIWYX3 : ¬(TopologyByExample.KCSquare (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factARAHUUTEPS75 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factY7R22EL7AGVH : ¬(T2Space (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact72I6XCD3U66P («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factREJ6OZWZE5TT : CompactSpace (sp5NFZT65KYUUR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factV64C2AT5MJKR Shared00.fact3GZWM4AFEHR4 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factLIBKCS4ASZON : CountablyCompactSpace (sp5NFZT65KYUUR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZN2TIXAV66D2 Shared00.factABS7NT6WJMW5 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factXMVXYERSI5PG : ¬(TopologyByExample.AnticompactSpace (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factC7KK2MXUTM5Q («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factP66KAJDUVF2X : ¬(LocallyCompactSpace (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6SNY6ZMRZGXM («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact3UONPENQWXMK : ¬(TopologyByExample.CoherentSpace (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJOTHK6TGEHJS («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factNXUHNXJJTKMW : ¬(SequentialSpace (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4A4SX76YGZJZ («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factHMPJ7427KI5E : ¬(FrechetUrysohnSpace (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXJ6FJIUZMYUT («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact7SBWKQCIBJFI : ¬(FirstCountableTopology (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ7YULJQPGXNI («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factU3Q7TA7UQKUB : TopologyByExample.ScatteredSpace TopologyByExample.RankExtension := TopologyByExample.ScatteredGaps.rank
private theorem factAHNBGRPYZFDM : SeqCompactSpace TopologyByExample.RankExtension :=
  propLogicVXPYTCAQVOBL _ _ _ Shared00.fact3GZWM4AFEHR4 factU3Q7TA7UQKUB (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.RankExtension)))
private theorem fact3SFA6XKRFRMR : ¬(Finite TopologyByExample.RankExtension) :=
  propLogicBTI3WTX5LYSO _ _ factC7KK2MXUTM5Q (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.RankExtension)))
private theorem factDZYMLKWCYKYS : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RankExtension) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAHNBGRPYZFDM fact3SFA6XKRFRMR (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.RankExtension)))
private theorem factS5TLJRURPGFR : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5NFZT65KYUUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDZYMLKWCYKYS («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factGJB3DLK33MTK : TopologyByExample.CountablyTightSpace (sp5NFZT65KYUUR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5QYCSIQXLGQL Shared00.factB5VDESQLSQKZ («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem factBOHLF7HP4KB2 : T1Space (spVQCVHOYYGNCD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factOHPPNJCKJJY3 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factPBRTVOWDST5V : TopologyByExample.UniqueSequentialLimitsSpace (spVQCVHOYYGNCD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.fact64AZ5WRI2RQJ («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factPIQQZGRBLRQY : TopologyByExample.KCSpace (spVQCVHOYYGNCD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRBBM5AYHLFVW Shared00.factLNVMMNJCPAWS («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact37LAOLIOYADK : ¬(TopologyByExample.KCSquare (spVQCVHOYYGNCD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIBBGONEQIV7D («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact2ZT7WWBCQLSI : ¬(T2Space (spVQCVHOYYGNCD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factRPHTBQANZUE3 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factLY4RZ6FO3ZES : ¬(CompactSpace (spVQCVHOYYGNCD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factEBIZ6A5DH5NM : ¬(CountablyCompactSpace (spVQCVHOYYGNCD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factLZ6GH327BUQV : ¬(TopologyByExample.AnticompactSpace (spVQCVHOYYGNCD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2N7TAQLFBC2R («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factYZ6N6XAHBKZC : ¬(LocallyCompactSpace (spVQCVHOYYGNCD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factI6ZUBV5OFMAV («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factIPD5LD3TBQTK : TopologyByExample.CoherentSpace (spVQCVHOYYGNCD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.factVXNXKYLLHBUO («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factQI3YEHVMVLUX : SequentialSpace (spVQCVHOYYGNCD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPSKDHTQJSOP2 Shared00.factMIQLCXVXCXCU («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factF6UQDCLPIRSU : FrechetUrysohnSpace (spVQCVHOYYGNCD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJE4TLVUAISST Shared00.factFZYUR4D55NQC («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factOUKROV4L6IWO : ¬(FirstCountableTopology (spVQCVHOYYGNCD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact53G775BMZWZO («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factYV5VPYL56CG6 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spVQCVHOYYGNCD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact5OO2WFOHQB7H : TopologyByExample.CountablyTightSpace (spVQCVHOYYGNCD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF Shared00.factVAM5EEI4ANUB («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factHMFBIUK2LXL2 : T1Space (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7GPQMHMZ2FWU Shared00.factOHPPNJCKJJY3 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factGNMZT5ONIT5Z : TopologyByExample.UniqueSequentialLimitsSpace (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2IYCFLSKQY3X Shared00.fact64AZ5WRI2RQJ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factWVQLKRS5FITQ : TopologyByExample.KCSpace (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKUKCSCERBFJS Shared00.factLNVMMNJCPAWS («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factTCC7X46QZHDD : ¬(TopologyByExample.KCSquare (spLQGL3R2EHKC5)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIBBGONEQIV7D («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factHI7AQSRW2AMM : ¬(T2Space (spLQGL3R2EHKC5)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRPHTBQANZUE3 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact5PNRKAG3SPRI : CompactSpace (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRC3FUE2NFOHG Shared00.fact3BYZGSOEQPHH («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact6PU4BMXDHPL3 : CountablyCompactSpace (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7MVMRALPLNRM Shared00.factG25TEKBQA6DZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factJ7TINHKLFQKL : ¬(TopologyByExample.AnticompactSpace (spLQGL3R2EHKC5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factTS6QI4GBVSVW : ¬(LocallyCompactSpace (spLQGL3R2EHKC5)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factI6ZUBV5OFMAV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factCTZ7PLKNHZFZ : TopologyByExample.CoherentSpace (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQWKCPFDIPXQP Shared00.factVXNXKYLLHBUO («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factHGWMHW7BEVA4 : SequentialSpace (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVLPGSHHQMWD3 Shared00.factMIQLCXVXCXCU («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factGW4NUQ7PCVAG : ¬(FrechetUrysohnSpace (spLQGL3R2EHKC5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factPS2YGT2UGJFM : ¬(FirstCountableTopology (spLQGL3R2EHKC5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factQNKHEZJ4TGHZ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spLQGL3R2EHKC5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factLTCHRIXZM4NL : TopologyByExample.CountablyTightSpace (spLQGL3R2EHKC5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTEJQOTZ3D6ZQ Shared00.factVAM5EEI4ANUB («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem factLAR3OYNXS2CX : T1Space (sp2UKJWYX2QWYH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW4GWKEEKABAF Shared00.factGHJ35AVB2T26 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact424I6FKVVGR4 : TopologyByExample.UniqueSequentialLimitsSpace (sp2UKJWYX2QWYH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSX5TO6WAI4PI Shared00.factPIQO4636ZW4P («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factCIYRJJQKLAMC : TopologyByExample.KCSpace (sp2UKJWYX2QWYH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTZBMATUQQ5D3 Shared00.factNL3GGITARWCD («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factYHCGQCUPECX5 : TopologyByExample.KCSquare (sp2UKJWYX2QWYH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact27UGMAN2WHVB Shared00.factUZUPQGS4L77P («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factIKQHX6P5HNAG : ¬(T2Space (sp2UKJWYX2QWYH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factAUNEO7H5X6DT («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact5HGSJP53VBUX : ¬(CompactSpace (sp2UKJWYX2QWYH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDIJYPGFYCIOQ («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factSITJSLRAVVPF : CountablyCompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.countablyCompactSpace
private theorem factUCZIJF63XL24 : CountablyCompactSpace (sp2UKJWYX2QWYH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZN2TIXAV66D2 factSITJSLRAVVPF («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factXZBCVRXFEIIY : ¬(TopologyByExample.AnticompactSpace (sp2UKJWYX2QWYH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factLGLNZM2AULND («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factVSY23WWFJAQA : ¬(LocallyCompactSpace (sp2UKJWYX2QWYH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFFLK5HHDBS4O («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factNPYUWUJPRCPE : TopologyByExample.CoherentSpace (sp2UKJWYX2QWYH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factI3BSUZY7OBM2 Shared00.factRSZ3PSVCYPRG («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factGYQVTV2MD6VT : ¬(SequentialSpace (sp2UKJWYX2QWYH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factE47HW5CI64XI («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factB3R36S4KLXKQ : ¬(FrechetUrysohnSpace (sp2UKJWYX2QWYH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact27EM4EJ52ASY («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factOOMNPP2PRWB2 : ¬(FirstCountableTopology (sp2UKJWYX2QWYH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP526IPBTSXMQ («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factOOTMVZFFGOEW : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2UKJWYX2QWYH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHNFL4OAKPEWS («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factGMAKXWBZH2J7 : ¬(TopologyByExample.CountablyTightSpace (sp2UKJWYX2QWYH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEXZYSPJ6T2TG («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factKYHRFZJUFH7A : FirstCountableTopology Circle :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
private theorem factUWCDVKDFOE5X : SequentialSpace (Circle × Circle) :=
  propLogicHLWKQEN4ZIXX _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factWAWTMTDH57HF factKYHRFZJUFH7A Shared00.factWTZG65JWWGJQ («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem factA6JNWXPNA5SC : FirstCountableTopology (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factKYHRFZJUFH7A factKYHRFZJUFH7A (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem factRCF2UBRK6JWS : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic2ONNXVYZFURY _ _ factA6JNWXPNA5SC (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
-- 000000000000001: sum(odd-even, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension))) := ⟨factSY6YQSVV3CR2, factILG5NQBYC4AG, factYAGQLNDBUH2J, fact3FP4A7TMY2SI, fact6W3EV25PG4BZ, factTQTVL456KSBU, fact26UGAWYRPC7Z, factX3DC3ELSAJTT, factI3AYGEYKUJPT, factDEEXH26NS5KL, factIQURGNW62U2A, factPKLSIUPJQJJW, factVDMAVPNL42SN, factJ4YT6MFTMRQP, fact53QMVAUPXQEC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16384 : Nat).testBit i.val) :=
  Core.mk_realises 16384 (dec_false factSY6YQSVV3CR2) (dec_false factILG5NQBYC4AG) (dec_false factYAGQLNDBUH2J) (dec_false fact3FP4A7TMY2SI) (dec_false fact6W3EV25PG4BZ) (dec_false factTQTVL456KSBU) (dec_false fact26UGAWYRPC7Z) (dec_false factX3DC3ELSAJTT) (dec_false factI3AYGEYKUJPT) (dec_false factDEEXH26NS5KL) (dec_false factIQURGNW62U2A) (dec_false factPKLSIUPJQJJW) (dec_false factVDMAVPNL42SN) (dec_false factJ4YT6MFTMRQP) (dec_true fact53QMVAUPXQEC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16384 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises1⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16384 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factSY6YQSVV3CR2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factILG5NQBYC4AG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factYAGQLNDBUH2J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3FP4A7TMY2SI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6W3EV25PG4BZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factTQTVL456KSBU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact26UGAWYRPC7Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factX3DC3ELSAJTT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factI3AYGEYKUJPT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factDEEXH26NS5KL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factIQURGNW62U2A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factPKLSIUPJQJJW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factVDMAVPNL42SN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJ4YT6MFTMRQP)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact53QMVAUPXQEC))
-- 000001100000001: sum(either-or, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension))) := ⟨factU77UANQINLW6, fact4GRAJLNLAQYY, factNGS5CUCK37NE, factCN226FE5NKRE, factAVRGWL43QETM, fact5KIPVCJV772T, factBRBZJV5SOXHP, factMGCO6RMQDX3F, factGMVRYCWPTOIP, factVUGWQY5664QJ, factVGCQKKC57PNY, factAINR2SWIQPXC, factJXDH4OXGVK6Y, fact4B2AUWBFIQ57, factNSOPE7DBI2NG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16480 : Nat).testBit i.val) :=
  Core.mk_realises 16480 (dec_false factU77UANQINLW6) (dec_false fact4GRAJLNLAQYY) (dec_false factNGS5CUCK37NE) (dec_false factCN226FE5NKRE) (dec_false factAVRGWL43QETM) (dec_true fact5KIPVCJV772T) (dec_true factBRBZJV5SOXHP) (dec_false factMGCO6RMQDX3F) (dec_false factGMVRYCWPTOIP) (dec_false factVUGWQY5664QJ) (dec_false factVGCQKKC57PNY) (dec_false factAINR2SWIQPXC) (dec_false factJXDH4OXGVK6Y) (dec_false fact4B2AUWBFIQ57) (dec_true factNSOPE7DBI2NG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16480 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises46⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16480 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factU77UANQINLW6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4GRAJLNLAQYY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factNGS5CUCK37NE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factCN226FE5NKRE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factAVRGWL43QETM)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact5KIPVCJV772T)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factBRBZJV5SOXHP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factMGCO6RMQDX3F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factGMVRYCWPTOIP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factVUGWQY5664QJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factVGCQKKC57PNY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factAINR2SWIQPXC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJXDH4OXGVK6Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact4B2AUWBFIQ57)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factNSOPE7DBI2NG))
-- 000001100010001: sum(multi-fan, sum(either-or, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(T1Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factUW47EXR57TBM, factO4YH5FPTHOTT, factX5LFRY6VHOLM, factHBBQE4NFP6JC, factWZK5DPBQIR7G, factIM7WBPPSFPSD, factJTVW4QFOOE32, factTYPUUDHBBWYY, factRBLPJXIINUBO, factV7H6QZ24Q4EM, factM3AFXW33EO3A, factNRQHVYGQGEN6, factSDCVD6TJC52K, fact7NIQ5AREGUWL, factFQULEHST4BGK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17504 : Nat).testBit i.val) :=
  Core.mk_realises 17504 (dec_false factUW47EXR57TBM) (dec_false factO4YH5FPTHOTT) (dec_false factX5LFRY6VHOLM) (dec_false factHBBQE4NFP6JC) (dec_false factWZK5DPBQIR7G) (dec_true factIM7WBPPSFPSD) (dec_true factJTVW4QFOOE32) (dec_false factTYPUUDHBBWYY) (dec_false factRBLPJXIINUBO) (dec_false factV7H6QZ24Q4EM) (dec_true factM3AFXW33EO3A) (dec_false factNRQHVYGQGEN6) (dec_false factSDCVD6TJC52K) (dec_false fact7NIQ5AREGUWL) (dec_true factFQULEHST4BGK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17504 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises47⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17504 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factUW47EXR57TBM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factO4YH5FPTHOTT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factX5LFRY6VHOLM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factHBBQE4NFP6JC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factWZK5DPBQIR7G)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factIM7WBPPSFPSD)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factJTVW4QFOOE32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factTYPUUDHBBWYY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factRBLPJXIINUBO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factV7H6QZ24Q4EM)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factM3AFXW33EO3A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factNRQHVYGQGEN6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factSDCVD6TJC52K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact7NIQ5AREGUWL)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factFQULEHST4BGK))
-- 000001100011101: sum(either-or, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))) := ⟨factLXB57E2DH32K, factWD5LACIL3CQM, factD6YY3R2F2423, factV5KBGF7MFOU3, factPXWEZ3ZALUYH, factERSEPYEJNFY4, fact4MGXCSOJKM2L, factRQ6YJ3LH4ZUY, factGTJWZUYYT66W, factQ35PPVVYIZHE, factIS4XLW4BJ5CO, factBKEVUZDYJEJ6, factZH3DW26TIWHV, fact2NFY6J6JAAA7, factB5SOXJOZVKRB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (23648 : Nat).testBit i.val) :=
  Core.mk_realises 23648 (dec_false factLXB57E2DH32K) (dec_false factWD5LACIL3CQM) (dec_false factD6YY3R2F2423) (dec_false factV5KBGF7MFOU3) (dec_false factPXWEZ3ZALUYH) (dec_true factERSEPYEJNFY4) (dec_true fact4MGXCSOJKM2L) (dec_false factRQ6YJ3LH4ZUY) (dec_false factGTJWZUYYT66W) (dec_false factQ35PPVVYIZHE) (dec_true factIS4XLW4BJ5CO) (dec_true factBKEVUZDYJEJ6) (dec_true factZH3DW26TIWHV) (dec_false fact2NFY6J6JAAA7) (dec_true factB5SOXJOZVKRB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23648 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises49⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 23648 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factLXB57E2DH32K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factWD5LACIL3CQM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factD6YY3R2F2423)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factV5KBGF7MFOU3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factPXWEZ3ZALUYH)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factERSEPYEJNFY4)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact4MGXCSOJKM2L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factRQ6YJ3LH4ZUY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factGTJWZUYYT66W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factQ35PPVVYIZHE)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factIS4XLW4BJ5CO)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factBKEVUZDYJEJ6)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factZH3DW26TIWHV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact2NFY6J6JAAA7)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factB5SOXJOZVKRB))
-- 000001100100001: sum(either-or, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨factVK6SVVBT35OC, factECFNWWJVR7VL, factX3BQNKWB7BGT, factNLYEK6L5T5P6, factDUEYNQ7GHGYI, factEA7RYN5Z5J2H, fact6Z7MAQZW27RS, factGH45PIJJU3BK, factZKLGZRHFLDQY, factAI35KGCDWD6O, factJPCOQDO45UXY, factHDGHBDFPXR2N, factUX5MEM3AO2TU, factL6F5XW5H2ZZS, fact5MO3J2OGCBX7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16992 : Nat).testBit i.val) :=
  Core.mk_realises 16992 (dec_false factVK6SVVBT35OC) (dec_false factECFNWWJVR7VL) (dec_false factX3BQNKWB7BGT) (dec_false factNLYEK6L5T5P6) (dec_false factDUEYNQ7GHGYI) (dec_true factEA7RYN5Z5J2H) (dec_true fact6Z7MAQZW27RS) (dec_false factGH45PIJJU3BK) (dec_false factZKLGZRHFLDQY) (dec_true factAI35KGCDWD6O) (dec_false factJPCOQDO45UXY) (dec_false factHDGHBDFPXR2N) (dec_false factUX5MEM3AO2TU) (dec_false factL6F5XW5H2ZZS) (dec_true fact5MO3J2OGCBX7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16992 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises51⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16992 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factVK6SVVBT35OC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factECFNWWJVR7VL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factX3BQNKWB7BGT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factNLYEK6L5T5P6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factDUEYNQ7GHGYI)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factEA7RYN5Z5J2H)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6Z7MAQZW27RS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGH45PIJJU3BK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factZKLGZRHFLDQY)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factAI35KGCDWD6O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factJPCOQDO45UXY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factHDGHBDFPXR2N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factUX5MEM3AO2TU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factL6F5XW5H2ZZS)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact5MO3J2OGCBX7))
-- 000001101110001: sum(either-or, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact5KGVHUD6SAUR, factEVTJSPUVG54V, fact4DNAKW6APLIK, factMPH7NPXYEOVD, factUPWYWH6UTHGM, factG3ZXRMFZMX6H, factGPDGIDODASEK, factKGBV4MKNNDPI, factHXYCF6OLLMOI, factCZBNRJU2QML2, factEW4F3EUQKLA7, factXET7V2JC26ZU, factHCWYL7NYOCG2, factA54I62T35EQW, factDTU44FPJFJK3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18272 : Nat).testBit i.val) :=
  Core.mk_realises 18272 (dec_false fact5KGVHUD6SAUR) (dec_false factEVTJSPUVG54V) (dec_false fact4DNAKW6APLIK) (dec_false factMPH7NPXYEOVD) (dec_false factUPWYWH6UTHGM) (dec_true factG3ZXRMFZMX6H) (dec_true factGPDGIDODASEK) (dec_false factKGBV4MKNNDPI) (dec_true factHXYCF6OLLMOI) (dec_true factCZBNRJU2QML2) (dec_true factEW4F3EUQKLA7) (dec_false factXET7V2JC26ZU) (dec_false factHCWYL7NYOCG2) (dec_false factA54I62T35EQW) (dec_true factDTU44FPJFJK3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18272 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises62⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18272 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact5KGVHUD6SAUR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factEVTJSPUVG54V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact4DNAKW6APLIK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factMPH7NPXYEOVD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factUPWYWH6UTHGM)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factG3ZXRMFZMX6H)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factGPDGIDODASEK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factKGBV4MKNNDPI)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factHXYCF6OLLMOI)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factCZBNRJU2QML2)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factEW4F3EUQKLA7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factXET7V2JC26ZU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factHCWYL7NYOCG2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factA54I62T35EQW)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factDTU44FPJFJK3))
-- 100000001010001: sum(franklin-compact, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) := ⟨factLA5QAPF7AHKC, factFPKLVQE2WE7E, fact2KBPFOBUIEMV, fact7F4VOZM6BOID, factY5C3Z677MRBT, factJSEHTENLFERV, factIREATKQAJVPX, factAHHWA3JZANOY, factFRGCPQGUIJFB, factAMJ2SQBOFM42, factUY2NPIGIQD63, factQAHHJC3WOGF7, factVEF47GN5QLXH, fact2CUKQHTWXL53, factFY6SXZHSTYCQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (17665 : Nat).testBit i.val) :=
  Core.mk_realises 17665 (dec_true factLA5QAPF7AHKC) (dec_false factFPKLVQE2WE7E) (dec_false fact2KBPFOBUIEMV) (dec_false fact7F4VOZM6BOID) (dec_false factY5C3Z677MRBT) (dec_false factJSEHTENLFERV) (dec_false factIREATKQAJVPX) (dec_false factAHHWA3JZANOY) (dec_true factFRGCPQGUIJFB) (dec_false factAMJ2SQBOFM42) (dec_true factUY2NPIGIQD63) (dec_false factQAHHJC3WOGF7) (dec_false factVEF47GN5QLXH) (dec_false fact2CUKQHTWXL53) (dec_true factFY6SXZHSTYCQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17665 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises78⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 17665 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factLA5QAPF7AHKC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factFPKLVQE2WE7E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2KBPFOBUIEMV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7F4VOZM6BOID)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factY5C3Z677MRBT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factJSEHTENLFERV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factIREATKQAJVPX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factAHHWA3JZANOY)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factFRGCPQGUIJFB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factAMJ2SQBOFM42)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factUY2NPIGIQD63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factQAHHJC3WOGF7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factVEF47GN5QLXH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact2CUKQHTWXL53)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factFY6SXZHSTYCQ))
-- 100001100010001: sum(multi-fan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨factPQN3R6SSRHY5, factN65A6T5K77OQ, factSZXSKFEK7XNU, factRBXWER6STY6E, factSPKX2CFY5K57, factG5MP3R2OXWBN, factY5W735YICGBY, factXM4MFVQSPUUY, factMXLYSGY4KFTF, factF3BLC3UKFRVQ, factGSWIA6UHO4PD, factUD5JUKQB7ZOO, factAVOEKF6IJYWW, factDWLPA42KXLKH, factZXZNTED3DIX5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17505 : Nat).testBit i.val) :=
  Core.mk_realises 17505 (dec_true factPQN3R6SSRHY5) (dec_false factN65A6T5K77OQ) (dec_false factSZXSKFEK7XNU) (dec_false factRBXWER6STY6E) (dec_false factSPKX2CFY5K57) (dec_true factG5MP3R2OXWBN) (dec_true factY5W735YICGBY) (dec_false factXM4MFVQSPUUY) (dec_false factMXLYSGY4KFTF) (dec_false factF3BLC3UKFRVQ) (dec_true factGSWIA6UHO4PD) (dec_false factUD5JUKQB7ZOO) (dec_false factAVOEKF6IJYWW) (dec_false factDWLPA42KXLKH) (dec_true factZXZNTED3DIX5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17505 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises108⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17505 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factPQN3R6SSRHY5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factN65A6T5K77OQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factSZXSKFEK7XNU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factRBXWER6STY6E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factSPKX2CFY5K57)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factG5MP3R2OXWBN)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factY5W735YICGBY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXM4MFVQSPUUY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factMXLYSGY4KFTF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factF3BLC3UKFRVQ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factGSWIA6UHO4PD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factUD5JUKQB7ZOO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factAVOEKF6IJYWW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factDWLPA42KXLKH)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factZXZNTED3DIX5))
-- 110000000100001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨factCZZVAD2LA7HH, factJE5S6V26FJQQ, factVMFL6E4I7L2S, factFDO25AQ53WPL, factA6BV2S6KNTIP, fact5ZQA2G3RGS6A, factYA3TUAEADDWD, factNK2AY5FB2ETS, factU72TAOBFRH6Y, factQJUXNPHLBSMU, fact7BOPWJC2CVHR, factQA2QRLY22M3G, factD73IOLQWLYTO, factP5NWXOCEGXDJ, factWSAOJWSKWTKF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16899 : Nat).testBit i.val) :=
  Core.mk_realises 16899 (dec_true factCZZVAD2LA7HH) (dec_true factJE5S6V26FJQQ) (dec_false factVMFL6E4I7L2S) (dec_false factFDO25AQ53WPL) (dec_false factA6BV2S6KNTIP) (dec_false fact5ZQA2G3RGS6A) (dec_false factYA3TUAEADDWD) (dec_false factNK2AY5FB2ETS) (dec_false factU72TAOBFRH6Y) (dec_true factQJUXNPHLBSMU) (dec_false fact7BOPWJC2CVHR) (dec_false factQA2QRLY22M3G) (dec_false factD73IOLQWLYTO) (dec_false factP5NWXOCEGXDJ) (dec_true factWSAOJWSKWTKF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16899 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises130⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16899 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factCZZVAD2LA7HH)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factJE5S6V26FJQQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factVMFL6E4I7L2S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factFDO25AQ53WPL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factA6BV2S6KNTIP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5ZQA2G3RGS6A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factYA3TUAEADDWD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factNK2AY5FB2ETS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factU72TAOBFRH6Y)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factQJUXNPHLBSMU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact7BOPWJC2CVHR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factQA2QRLY22M3G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factD73IOLQWLYTO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factP5NWXOCEGXDJ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factWSAOJWSKWTKF))
-- 110001100000001: sum(torus, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) := ⟨factI4ZNELGII6IF, fact63YCZWLMO47B, factV34Q5PCEMGZK, factQDJ5ELOIWYX3, factY7R22EL7AGVH, factREJ6OZWZE5TT, factLIBKCS4ASZON, factXMVXYERSI5PG, factP66KAJDUVF2X, fact3UONPENQWXMK, factNXUHNXJJTKMW, factHMPJ7427KI5E, fact7SBWKQCIBJFI, factS5TLJRURPGFR, factGJB3DLK33MTK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16483 : Nat).testBit i.val) :=
  Core.mk_realises 16483 (dec_true factI4ZNELGII6IF) (dec_true fact63YCZWLMO47B) (dec_false factV34Q5PCEMGZK) (dec_false factQDJ5ELOIWYX3) (dec_false factY7R22EL7AGVH) (dec_true factREJ6OZWZE5TT) (dec_true factLIBKCS4ASZON) (dec_false factXMVXYERSI5PG) (dec_false factP66KAJDUVF2X) (dec_false fact3UONPENQWXMK) (dec_false factNXUHNXJJTKMW) (dec_false factHMPJ7427KI5E) (dec_false fact7SBWKQCIBJFI) (dec_false factS5TLJRURPGFR) (dec_true factGJB3DLK33MTK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16483 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises147⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16483 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factI4ZNELGII6IF)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact63YCZWLMO47B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factV34Q5PCEMGZK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factQDJ5ELOIWYX3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factY7R22EL7AGVH)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factREJ6OZWZE5TT)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factLIBKCS4ASZON)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXMVXYERSI5PG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factP66KAJDUVF2X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact3UONPENQWXMK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factNXUHNXJJTKMW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factHMPJ7427KI5E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact7SBWKQCIBJFI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factS5TLJRURPGFR)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factGJB3DLK33MTK))
-- 111000000111001: sum(plane, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨factBOHLF7HP4KB2, factPBRTVOWDST5V, factPIQQZGRBLRQY, fact37LAOLIOYADK, fact2ZT7WWBCQLSI, factLY4RZ6FO3ZES, factEBIZ6A5DH5NM, factLZ6GH327BUQV, factYZ6N6XAHBKZC, factIPD5LD3TBQTK, factQI3YEHVMVLUX, factF6UQDCLPIRSU, factOUKROV4L6IWO, factYV5VPYL56CG6, fact5OO2WFOHQB7H⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (19975 : Nat).testBit i.val) :=
  Core.mk_realises 19975 (dec_true factBOHLF7HP4KB2) (dec_true factPBRTVOWDST5V) (dec_true factPIQQZGRBLRQY) (dec_false fact37LAOLIOYADK) (dec_false fact2ZT7WWBCQLSI) (dec_false factLY4RZ6FO3ZES) (dec_false factEBIZ6A5DH5NM) (dec_false factLZ6GH327BUQV) (dec_false factYZ6N6XAHBKZC) (dec_true factIPD5LD3TBQTK) (dec_true factQI3YEHVMVLUX) (dec_true factF6UQDCLPIRSU) (dec_false factOUKROV4L6IWO) (dec_false factYV5VPYL56CG6) (dec_true fact5OO2WFOHQB7H)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19975 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises160⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 19975 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factBOHLF7HP4KB2)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factPBRTVOWDST5V)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factPIQQZGRBLRQY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact37LAOLIOYADK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact2ZT7WWBCQLSI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factLY4RZ6FO3ZES)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factEBIZ6A5DH5NM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factLZ6GH327BUQV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factYZ6N6XAHBKZC)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factIPD5LD3TBQTK)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factQI3YEHVMVLUX)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factF6UQDCLPIRSU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factOUKROV4L6IWO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factYV5VPYL56CG6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact5OO2WFOHQB7H))
-- 111001100110001: sum(franklin-compact, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨factHMFBIUK2LXL2, factGNMZT5ONIT5Z, factWVQLKRS5FITQ, factTCC7X46QZHDD, factHI7AQSRW2AMM, fact5PNRKAG3SPRI, fact6PU4BMXDHPL3, factJ7TINHKLFQKL, factTS6QI4GBVSVW, factCTZ7PLKNHZFZ, factHGWMHW7BEVA4, factGW4NUQ7PCVAG, factPS2YGT2UGJFM, factQNKHEZJ4TGHZ, factLTCHRIXZM4NL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (18023 : Nat).testBit i.val) :=
  Core.mk_realises 18023 (dec_true factHMFBIUK2LXL2) (dec_true factGNMZT5ONIT5Z) (dec_true factWVQLKRS5FITQ) (dec_false factTCC7X46QZHDD) (dec_false factHI7AQSRW2AMM) (dec_true fact5PNRKAG3SPRI) (dec_true fact6PU4BMXDHPL3) (dec_false factJ7TINHKLFQKL) (dec_false factTS6QI4GBVSVW) (dec_true factCTZ7PLKNHZFZ) (dec_true factHGWMHW7BEVA4) (dec_false factGW4NUQ7PCVAG) (dec_false factPS2YGT2UGJFM) (dec_false factQNKHEZJ4TGHZ) (dec_true factLTCHRIXZM4NL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18023 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises169⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 18023 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factHMFBIUK2LXL2)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factGNMZT5ONIT5Z)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factWVQLKRS5FITQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factTCC7X46QZHDD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factHI7AQSRW2AMM)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact5PNRKAG3SPRI)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6PU4BMXDHPL3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factJ7TINHKLFQKL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factTS6QI4GBVSVW)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factCTZ7PLKNHZFZ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factHGWMHW7BEVA4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factGW4NUQ7PCVAG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factPS2YGT2UGJFM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factQNKHEZJ4TGHZ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factLTCHRIXZM4NL))
-- 111100100100000: sum(torus, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨factLAR3OYNXS2CX, fact424I6FKVVGR4, factCIYRJJQKLAMC, factYHCGQCUPECX5, factIKQHX6P5HNAG, fact5HGSJP53VBUX, factUCZIJF63XL24, factXZBCVRXFEIIY, factVSY23WWFJAQA, factNPYUWUJPRCPE, factGYQVTV2MD6VT, factB3R36S4KLXKQ, factOOMNPP2PRWB2, factOOTMVZFFGOEW, factGMAKXWBZH2J7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (591 : Nat).testBit i.val) :=
  Core.mk_realises 591 (dec_true factLAR3OYNXS2CX) (dec_true fact424I6FKVVGR4) (dec_true factCIYRJJQKLAMC) (dec_true factYHCGQCUPECX5) (dec_false factIKQHX6P5HNAG) (dec_false fact5HGSJP53VBUX) (dec_true factUCZIJF63XL24) (dec_false factXZBCVRXFEIIY) (dec_false factVSY23WWFJAQA) (dec_true factNPYUWUJPRCPE) (dec_false factGYQVTV2MD6VT) (dec_false factB3R36S4KLXKQ) (dec_false factOOMNPP2PRWB2) (dec_false factOOTMVZFFGOEW) (dec_false factGMAKXWBZH2J7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (591 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises178⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 591 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factLAR3OYNXS2CX)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact424I6FKVVGR4)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factCIYRJJQKLAMC)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factYHCGQCUPECX5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factIKQHX6P5HNAG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5HGSJP53VBUX)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factUCZIJF63XL24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXZBCVRXFEIIY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factVSY23WWFJAQA)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factNPYUWUJPRCPE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factGYQVTV2MD6VT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factB3R36S4KLXKQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factOOMNPP2PRWB2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOOTMVZFFGOEW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factGMAKXWBZH2J7))
-- 111111101111101: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (T1Space (Circle × Circle)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle)) ∧ (TopologyByExample.KCSpace (Circle × Circle)) ∧ (TopologyByExample.KCSquare (Circle × Circle)) ∧ (T2Space (Circle × Circle)) ∧ (CompactSpace (Circle × Circle)) ∧ (CountablyCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.AnticompactSpace (Circle × Circle))) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (TopologyByExample.CoherentSpace (Circle × Circle)) ∧ (SequentialSpace (Circle × Circle)) ∧ (FrechetUrysohnSpace (Circle × Circle)) ∧ (FirstCountableTopology (Circle × Circle)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)) := ⟨Shared00.factW4GWKEEKABAF, Shared00.factSX5TO6WAI4PI, Shared00.factTZBMATUQQ5D3, Shared00.fact27UGMAN2WHVB, Shared00.factDOUG2WRTL3ZT, Shared00.factV64C2AT5MJKR, Shared00.factZN2TIXAV66D2, Shared00.factLGLNZM2AULND, Shared00.fact7QQ5HK5UAZSX, Shared00.factI3BSUZY7OBM2, factUWCDVKDFOE5X, factRCF2UBRK6JWS, factA6JNWXPNA5SC, Shared00.factHNFL4OAKPEWS, Shared00.fact5QYCSIQXLGQL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow (Circle × Circle) = (fun i ↦ (24447 : Nat).testBit i.val) :=
  Core.mk_realises 24447 (dec_true Shared00.factW4GWKEEKABAF) (dec_true Shared00.factSX5TO6WAI4PI) (dec_true Shared00.factTZBMATUQQ5D3) (dec_true Shared00.fact27UGMAN2WHVB) (dec_true Shared00.factDOUG2WRTL3ZT) (dec_true Shared00.factV64C2AT5MJKR) (dec_true Shared00.factZN2TIXAV66D2) (dec_false Shared00.factLGLNZM2AULND) (dec_true Shared00.fact7QQ5HK5UAZSX) (dec_true Shared00.factI3BSUZY7OBM2) (dec_true factUWCDVKDFOE5X) (dec_true factRCF2UBRK6JWS) (dec_true factA6JNWXPNA5SC) (dec_false Shared00.factHNFL4OAKPEWS) (dec_true Shared00.fact5QYCSIQXLGQL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24447 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × Circle), inferInstance, realises216⟩
  | let smallEquiv := (equivShrink.{0} (Circle × Circle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × Circle), inferInstance, ?_⟩
    exact Core.mk_realises 24447 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factW4GWKEEKABAF)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factSX5TO6WAI4PI)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.factTZBMATUQQ5D3)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact27UGMAN2WHVB)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.factDOUG2WRTL3ZT)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factV64C2AT5MJKR)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factZN2TIXAV66D2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factLGLNZM2AULND)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact7QQ5HK5UAZSX)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.factI3BSUZY7OBM2)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factUWCDVKDFOE5X)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factRCF2UBRK6JWS)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factA6JNWXPNA5SC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.factHNFL4OAKPEWS)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact5QYCSIQXLGQL))
end TopologyByExample.Slices.WeakSeparation.Witnesses
