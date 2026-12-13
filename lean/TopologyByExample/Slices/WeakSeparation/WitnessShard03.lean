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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.Torus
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp73Z5B5F4LMSP := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev spXXXZOQFFJSQN := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev spZI55YNOBDS44 := (TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spNZYAWW73CPLH := (TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp67HZGR6X3O7E := (TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spDSKKZN4WDJOY := (TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spICAU2OFI2ZNN := (Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)
private noncomputable abbrev spBRJW5VUK6Q7H := (TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev spJS7BGHVU6EUI := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spLSLO64VIGZOU := (Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev spRPINBKSVZOIN := (Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev spBVL2VQYG4EKO := (TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)
private noncomputable abbrev spWFSRCDY5HCMU := (ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)
private theorem factD7OSHJ4S2XAS : ¬(T1Space (spJS7BGHVU6EUI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact37CG4BZOOHEI : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spJS7BGHVU6EUI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factMB2RKBJUJYUK : ¬(TopologyByExample.KCSpace (spJS7BGHVU6EUI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHNVJM5J2KBOH : ¬(TopologyByExample.KCSquare (spJS7BGHVU6EUI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factGGXOK6IV7P3S : ¬(T2Space (spJS7BGHVU6EUI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ2I2K6HPIHNT («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVXXJZNBLGOSN : ¬(CompactSpace (spJS7BGHVU6EUI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPEZDQN7TWYOS («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQM4QLQCHYIJH : ¬(CountablyCompactSpace (spJS7BGHVU6EUI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRTFUNHT5CE3P («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact64IPA6A6Z44P : ¬(TopologyByExample.AnticompactSpace (spJS7BGHVU6EUI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPHPIKSXMJFRL («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4DFOL5F64IPJ : ¬(LocallyCompactSpace (spJS7BGHVU6EUI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYUMMAAXPQYKM («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVGK3GIHMCDOF : ¬(TopologyByExample.CoherentSpace (spJS7BGHVU6EUI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6RE3OMXID4SH : SequentialSpace (spJS7BGHVU6EUI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOLMNWPXWW7LW Shared00.fact5AAX7NDZRMMR («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCDBHMQRULSLM : FrechetUrysohnSpace (spJS7BGHVU6EUI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTA6DZEQZKHY6 Shared00.fact6GYLFOLZOLHY («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCYBCG4S5PLBO : ¬(FirstCountableTopology (spJS7BGHVU6EUI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJDTWHRIDF4FV («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6ZABET4U5MRU : ¬(TopologyByExample.SequentiallyDiscreteSpace (spJS7BGHVU6EUI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact63B2PFLPZWFN («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVBEN4Z2GXO7U : TopologyByExample.CountablyTightSpace (spJS7BGHVU6EUI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAPLFSVNDWEOY Shared00.factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factOD5YBQZNZ6NG : ¬(T1Space (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factWVHPQCHGVS63 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5BXQ5Q2D5RUH : ¬(TopologyByExample.KCSpace (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVFHBJ6VM64AO : ¬(TopologyByExample.KCSquare (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3CJJHYMDES6R : ¬(T2Space (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factIIPOLZ5H33K5 : ¬(CompactSpace (spDSKKZN4WDJOY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNKBKYF4Y34XQ («conditional_rule.sum-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factKFGE75XWF3V6 : CountablyCompactSpace (spDSKKZN4WDJOY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factABGKXZ6NJLP5 Shared00.factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factBAMSKWUV2M52 : ¬(TopologyByExample.AnticompactSpace (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3K2VOVEFKPXC («conditional_rule.sum-anticompact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factBTAEHVNP77IY : ¬(LocallyCompactSpace (spDSKKZN4WDJOY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNQ5B2AUHEBOT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQRS6MTA6S5ZT : ¬(TopologyByExample.CoherentSpace (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQUGZKPFLU4XK : ¬(SequentialSpace (spDSKKZN4WDJOY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factTRFO3ACIF3VI : ¬(FrechetUrysohnSpace (spDSKKZN4WDJOY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factAI6PHFDYCJ4Z : ¬(FirstCountableTopology (spDSKKZN4WDJOY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXK6AW76TVXOC («conditional_rule.sum-first-countable» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factUR7P5V3LY7HT : ¬(TopologyByExample.SequentiallyDiscreteSpace (spDSKKZN4WDJOY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIISUDW4G635Y («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCZX456OCJMDJ : TopologyByExample.CountablyTightSpace (spDSKKZN4WDJOY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYZ3IFGTO7E2 Shared00.factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factH5IY5LEKR7CS : ¬(T1Space (spXXXZOQFFJSQN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factH3RC2FPZGCDY : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spXXXZOQFFJSQN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factEXV4NHQIVWMB : ¬(TopologyByExample.KCSpace (spXXXZOQFFJSQN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factIC6TBRXUIR43 : ¬(TopologyByExample.KCSquare (spXXXZOQFFJSQN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factCP2UY6XPUXG5 : ¬(T2Space (spXXXZOQFFJSQN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factGTMOY54KZ2HB : ¬(CompactSpace (spXXXZOQFFJSQN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNKBKYF4Y34XQ («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factV23MP4SEDGBH : CountablyCompactSpace (spXXXZOQFFJSQN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.factABGKXZ6NJLP5 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factAH4CTERVJKG6 : ¬(TopologyByExample.AnticompactSpace (spXXXZOQFFJSQN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact24I2OQD2D6SE : ¬(LocallyCompactSpace (spXXXZOQFFJSQN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNQ5B2AUHEBOT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factF2AV5BPXLJ5V : TopologyByExample.CoherentSpace (spXXXZOQFFJSQN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFH7UPCXXE4IB Shared00.factP7LVBKPNKT5C («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factOISC6VAGENF6 : ¬(SequentialSpace (spXXXZOQFFJSQN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factTNJYCVGHT26J : ¬(FrechetUrysohnSpace (spXXXZOQFFJSQN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factGORZB53YVHGK : ¬(FirstCountableTopology (spXXXZOQFFJSQN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXK6AW76TVXOC («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact5WK6Z3OWYB3O : ¬(TopologyByExample.SequentiallyDiscreteSpace (spXXXZOQFFJSQN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factUVSI7R7H5ZJB : TopologyByExample.CountablyTightSpace (spXXXZOQFFJSQN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.factAYZ3IFGTO7E2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factKWSJH6O5F6EF : ¬(T1Space (spBRJW5VUK6Q7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact34CCXNAA3QFB («conditional_rule.sum-t1» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factNZPZ2MZ4MK3F : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spBRJW5VUK6Q7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOVN5V5KTVPOC («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact5U27WUZRTPFH : ¬(TopologyByExample.KCSpace (spBRJW5VUK6Q7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMGTF6IEM324M («conditional_rule.sum-kc-space» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factAPGFGPU6T6MY : ¬(TopologyByExample.KCSquare (spBRJW5VUK6Q7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factILOPTXO4UQJP («conditional_rule.sum-kc-square» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factBJP7YYTYYDCI : ¬(T2Space (spBRJW5VUK6Q7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJSIYQN4TR6J5 («conditional_rule.sum-t2» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factUZVPFXQJCJXZ : ¬(CompactSpace (spBRJW5VUK6Q7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNKBKYF4Y34XQ («conditional_rule.sum-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factTJKLB47KY37I : CountablyCompactSpace (spBRJW5VUK6Q7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factABGKXZ6NJLP5 Shared00.factV5GT5Z5MUQ4I («conditional_rule.sum-countably-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factGXCBXQ7LUOPM : TopologyByExample.AnticompactSpace (spBRJW5VUK6Q7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRJKEXFDKEG43 Shared00.factOML3ZEI3A7EC («conditional_rule.sum-anticompact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact4MEHKCQAPIFS : ¬(LocallyCompactSpace (spBRJW5VUK6Q7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNQ5B2AUHEBOT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factCJWGVEUY2UQM : TopologyByExample.CoherentSpace (spBRJW5VUK6Q7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factP7LVBKPNKT5C Shared00.factXTBV43ODHIBJ («conditional_rule.sum-coherent» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factAT43VB6ZHX3J : ¬(SequentialSpace (spBRJW5VUK6Q7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factKY2UJHBGL7AP : ¬(FrechetUrysohnSpace (spBRJW5VUK6Q7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact6WKOQ5XZ7G7K : ¬(FirstCountableTopology (spBRJW5VUK6Q7H)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXK6AW76TVXOC («conditional_rule.sum-first-countable» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factNISZUSTFVJIT : ¬(TopologyByExample.SequentiallyDiscreteSpace (spBRJW5VUK6Q7H)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUZ2TBF6LYRQM («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factYQW5AAVN65KW : TopologyByExample.CountablyTightSpace (spBRJW5VUK6Q7H) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYZ3IFGTO7E2 Shared00.fact3OKG3GXUB6BT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factW5E4Q3BVVX75 : ¬(T1Space (sp67HZGR6X3O7E)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factSNO2QZZTCYJB : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp67HZGR6X3O7E)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factJDUDKT7PTVJ6 : ¬(TopologyByExample.KCSpace (sp67HZGR6X3O7E)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact7RJYENWVVU3F : ¬(TopologyByExample.KCSquare (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factRQNJDX7YUMKR : ¬(T2Space (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factJCDAOFUNZBUX : CompactSpace (sp67HZGR6X3O7E) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPNMJGFQZ3ZAH Shared00.factENO5UV6IIRBU («conditional_rule.sum-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factG53RBF6XNCNA : CountablyCompactSpace (sp67HZGR6X3O7E) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNJVATIHYWGES Shared00.factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVRH6DB7BZGZN : ¬(TopologyByExample.AnticompactSpace (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factSI4IE4MUR64G : ¬(LocallyCompactSpace (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factEHT6UV5HQZOG : ¬(TopologyByExample.CoherentSpace (sp67HZGR6X3O7E)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factU5O3ZZ2NU5YB : ¬(SequentialSpace (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factH4X34NTKXKFV : ¬(FrechetUrysohnSpace (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6LRAWHMMUTOI : ¬(FirstCountableTopology (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factIFN56IGNVEF4 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp67HZGR6X3O7E)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIISUDW4G635Y («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factFAWH6CIPMJZU : ¬(TopologyByExample.CountablyTightSpace (sp67HZGR6X3O7E)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factIYJWIPBBCQZW : ¬(T1Space (sp73Z5B5F4LMSP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact7R7L5GWK5EGN : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp73Z5B5F4LMSP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact4FCMVG7OWWYU : ¬(TopologyByExample.KCSpace (sp73Z5B5F4LMSP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factM5OVPYBKBTJP : ¬(TopologyByExample.KCSquare (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factX4VA4LWKMKB6 : ¬(T2Space (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factLNQKOBLEIKRU : CompactSpace (sp73Z5B5F4LMSP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCWQN66X35RGP Shared00.factPNMJGFQZ3ZAH («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact6CUIDAZ5UEZQ : CountablyCompactSpace (sp73Z5B5F4LMSP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.factNJVATIHYWGES («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factJLC4IID6XI23 : ¬(TopologyByExample.AnticompactSpace (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact53E4F3FL4UPG : ¬(LocallyCompactSpace (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factCSJJ4MEEJEDK : TopologyByExample.CoherentSpace (sp73Z5B5F4LMSP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFH7UPCXXE4IB Shared00.factD2ODU3XFKLRT («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factTDMAQM6LYMOI : ¬(SequentialSpace (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factZD27E2LI2MWX : ¬(FrechetUrysohnSpace (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factEWGY4FZM2UHN : ¬(FirstCountableTopology (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factVB42UJTIDYHM : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp73Z5B5F4LMSP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factWI4PDB6JIJGE : ¬(TopologyByExample.CountablyTightSpace (sp73Z5B5F4LMSP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factXUOXWOYINFWQ : T1Space (spZI55YNOBDS44) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOZEB4ZALXPJN Shared00.factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factWZCJY3ACCOKF : TopologyByExample.UniqueSequentialLimitsSpace (spZI55YNOBDS44) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPKGZP4EKUJ3T Shared00.factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factMSQB2PNEVMXY : ¬(TopologyByExample.KCSpace (spZI55YNOBDS44)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factLA3QOF4VGVHZ : ¬(TopologyByExample.KCSquare (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQNGJ3RFTPALR : ¬(T2Space (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6OJREXEKKINK : CompactSpace (spZI55YNOBDS44) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPNMJGFQZ3ZAH Shared00.factY3EWVLQHESMA («conditional_rule.sum-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factPCYTCB7HEPWC : CountablyCompactSpace (spZI55YNOBDS44) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNJVATIHYWGES Shared00.factTYHCER237IRE («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQI45MDCKKR5X : ¬(TopologyByExample.AnticompactSpace (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factXOTIDSQYZ7NY : ¬(LocallyCompactSpace (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQSLMPB46IWCD : ¬(TopologyByExample.CoherentSpace (spZI55YNOBDS44)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4KP2CZ5PO4KG : ¬(SequentialSpace (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factSBD5OWF2V4VG : ¬(FrechetUrysohnSpace (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factP3KMJ5XC4C5F : ¬(FirstCountableTopology (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factDTECB5KBOVON : TopologyByExample.SequentiallyDiscreteSpace (spZI55YNOBDS44) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factM5UFPETHNGH5 Shared00.factLGJZ64WWUPCK («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factI3V2BRQTTHPN : ¬(TopologyByExample.CountablyTightSpace (spZI55YNOBDS44)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGJ7BEBBRKRAO : T1Space (spNZYAWW73CPLH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOZEB4ZALXPJN Shared00.factDLKAG24ENTED («conditional_rule.sum-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact4GB4H4SZL3QP : TopologyByExample.UniqueSequentialLimitsSpace (spNZYAWW73CPLH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPKGZP4EKUJ3T Shared00.fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact4A7KHI36E4UZ : ¬(TopologyByExample.KCSpace (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factGXL3LC2V3KM5 : ¬(TopologyByExample.KCSquare (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factS5B6CPCVX7BH : ¬(T2Space (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact7MYQJ45SYCOE : CompactSpace (spNZYAWW73CPLH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPNMJGFQZ3ZAH Shared00.factM7YDL52BGX7T («conditional_rule.sum-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factRB4ATIEOZBF5 : CountablyCompactSpace (spNZYAWW73CPLH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNJVATIHYWGES Shared00.factI3WSELDQ2GES («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factXSEB3KOS2PTD : ¬(TopologyByExample.AnticompactSpace (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factFZXHQLQ3LFZP : ¬(LocallyCompactSpace (spNZYAWW73CPLH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factWYLMLZEQHPGX : TopologyByExample.CoherentSpace (spNZYAWW73CPLH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD2ODU3XFKLRT Shared00.factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factZQCQTFJYOLH5 : ¬(SequentialSpace (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factZOVNC7XO7VAA : ¬(FrechetUrysohnSpace (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factJWXDRT3FWUFB : ¬(FirstCountableTopology (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factTOUTPWYLMWGJ : TopologyByExample.SequentiallyDiscreteSpace (spNZYAWW73CPLH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factM5UFPETHNGH5 Shared00.factO42ZVMWOG7OM («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factDKZ4X5AMKCHU : ¬(TopologyByExample.CountablyTightSpace (spNZYAWW73CPLH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factR32PHVBSIIRP : T1Space (spLSLO64VIGZOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW4GWKEEKABAF Shared00.factDLKAG24ENTED («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factNZ2T2EV6LJN2 : TopologyByExample.UniqueSequentialLimitsSpace (spLSLO64VIGZOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSX5TO6WAI4PI Shared00.fact3UA4PD7QY5GS («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factJOKKWM5ANZIM : ¬(TopologyByExample.KCSpace (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact3ZMJO2IGG4YD («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact65GSU4ZYVOAF : ¬(TopologyByExample.KCSquare (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPWJPCA7KV5XN («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factTN7ALNYT653E : ¬(T2Space (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQWEXSLR27UNP («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factBPLHFX27PCPT : CompactSpace (spLSLO64VIGZOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factV64C2AT5MJKR Shared00.factM7YDL52BGX7T («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact4FOQKF4U36VH : CountablyCompactSpace (spLSLO64VIGZOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZN2TIXAV66D2 Shared00.factI3WSELDQ2GES («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factPITKFPYEHFEL : ¬(TopologyByExample.AnticompactSpace (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factL6IAGEWTEG3R («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factBQYPPQGWRMH7 : LocallyCompactSpace (spLSLO64VIGZOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7QQ5HK5UAZSX Shared00.factEUP6TDRAMSBZ («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factO5CEIQPA25B6 : TopologyByExample.CoherentSpace (spLSLO64VIGZOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factI3BSUZY7OBM2 Shared00.factEYZ5PDFZILLW («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factAKBOHCADVDVW : ¬(SequentialSpace (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5ZWCRTQ3K75I («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact6KIYAYPC623M : ¬(FrechetUrysohnSpace (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPB23P7AA4FMT («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factPQW6422I7HCN : ¬(FirstCountableTopology (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMSFFISWBFGSQ («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact6KEBJQ2J62QQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spLSLO64VIGZOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHNFL4OAKPEWS («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact647BS6JVGGDS : ¬(TopologyByExample.CountablyTightSpace (spLSLO64VIGZOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMGKDNQX3R2NN («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem factV6DQLQDBC6C4 : T1Space (spBVL2VQYG4EKO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3I42ZXUZFZ4Q Shared00.factNXIRME2H4Y75 («conditional_rule.sum-t1» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factHJORRPNUJCCF : TopologyByExample.UniqueSequentialLimitsSpace (spBVL2VQYG4EKO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factA6MWFBSARZN3 Shared00.fact2VKJNVU7FH6G («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factYRH7K2NP4PHH : TopologyByExample.KCSpace (spBVL2VQYG4EKO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factWJPGPM6HKYUS Shared00.fact4CFCDJHFJDYE («conditional_rule.sum-kc-space» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factYIVU62DFWZE5 : ¬(TopologyByExample.KCSquare (spBVL2VQYG4EKO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSLOPJC4XDWAE («conditional_rule.sum-kc-square» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factNTUVBRVF3TW2 : ¬(T2Space (spBVL2VQYG4EKO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKFYERT5SGVZQ («conditional_rule.sum-t2» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact47TUVIABBJCW : ¬(CompactSpace (spBVL2VQYG4EKO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNKBKYF4Y34XQ («conditional_rule.sum-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factS4KO7DLOWGKB : CountablyCompactSpace (OnePoint ℚ) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factWMPNRVXQ2UIL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint ℚ)))
private theorem factKEN67FSSNVBD : CountablyCompactSpace (spBVL2VQYG4EKO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factABGKXZ6NJLP5 factS4KO7DLOWGKB («conditional_rule.sum-countably-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factIA5JIMB6V6NE : ¬(TopologyByExample.AnticompactSpace (spBVL2VQYG4EKO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLAAB4M5NH3U2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factLHNDMJ4TZGKV : ¬(LocallyCompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ Shared00.factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem factVZUAOLK3TOHR : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogicL35XBUOU4PSN _ _ _ _ _ _ _ _ _ _ factLHNDMJ4TZGKV («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem factCKJNSNVMG2UK : ¬(LocallyCompactSpace (spBVL2VQYG4EKO)) :=
  propLogicEORSNBC7IGRK _ _ _ factVZUAOLK3TOHR («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factA4LVZPM3IDNU : TopologyByExample.CoherentSpace (spBVL2VQYG4EKO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factP7LVBKPNKT5C Shared00.factNAJ63754SJRP («conditional_rule.sum-coherent» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factRLHJETWLMXKY : ¬(SequentialSpace (spBVL2VQYG4EKO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact2RHEEJ5ZYRP5 : ¬(FrechetUrysohnSpace (spBVL2VQYG4EKO)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factQ2IVBOZXM2NC : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact4LY6STXVSR4C : ¬(FirstCountableTopology (spBVL2VQYG4EKO)) :=
  propLogicEORSNBC7IGRK _ _ _ factQ2IVBOZXM2NC («conditional_rule.sum-first-countable» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact2N3QGMAP2MSB : ¬(TopologyByExample.SequentiallyDiscreteSpace (spBVL2VQYG4EKO)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4VIWA44QTOUY («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem factZDYSIN45UHYE : TopologyByExample.CountablyTightSpace (spBVL2VQYG4EKO) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYZ3IFGTO7E2 Shared00.factLBFDNB5H35SY («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact2OCEQGQUDYKE : T1Space (spICAU2OFI2ZNN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW4GWKEEKABAF Shared00.factOZEB4ZALXPJN («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factMSNI7X3GMQUL : TopologyByExample.UniqueSequentialLimitsSpace (spICAU2OFI2ZNN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSX5TO6WAI4PI Shared00.factPKGZP4EKUJ3T («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factP4FRQ4QXSNNB : TopologyByExample.KCSpace (spICAU2OFI2ZNN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTZBMATUQQ5D3 Shared00.factYQ7EF2LPRHJW («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factH3BY5XCDGWCC : ¬(TopologyByExample.KCSquare (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVTASVUE6QBZL («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factTOPSCA7ZS77R : ¬(T2Space (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factWBR4XTR3WA5S («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factGDQA6EWNCAKX : CompactSpace (spICAU2OFI2ZNN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factV64C2AT5MJKR Shared00.factPNMJGFQZ3ZAH («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact7A33LN5VJH2Y : CountablyCompactSpace (spICAU2OFI2ZNN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZN2TIXAV66D2 Shared00.factNJVATIHYWGES («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factPJPCV5HLDZDC : ¬(TopologyByExample.AnticompactSpace (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact7FW2KZBICWVF («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem fact2MIOK4FPFEUI : ¬(LocallyCompactSpace (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact7NVWATPJONUF («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factNEBS7ZDZKSGE : TopologyByExample.CoherentSpace (spICAU2OFI2ZNN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factI3BSUZY7OBM2 Shared00.factD2ODU3XFKLRT («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factL4LEVYVXXA5R : ¬(SequentialSpace (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXKB2XUS6IGI6 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factE5ULX3J3WNPQ : ¬(FrechetUrysohnSpace (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factAFF5CTJPGJEA («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factH56B4X4CXTZL : ¬(FirstCountableTopology (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact7D67PBWMZ47Q («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factLVDUXO7K7K4Q : ¬(TopologyByExample.SequentiallyDiscreteSpace (spICAU2OFI2ZNN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHNFL4OAKPEWS («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factFHUYNUQPOLGJ : ¬(TopologyByExample.CountablyTightSpace (spICAU2OFI2ZNN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factT6YRUZXJGXQE («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.CollapsedSpine.Compactification)))
private theorem factO5WN5EFDP6WY : T1Space (spWFSRCDY5HCMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.fact3I42ZXUZFZ4Q («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factHWTWX4ZIYYT6 : TopologyByExample.UniqueSequentialLimitsSpace (spWFSRCDY5HCMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.factA6MWFBSARZN3 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factZM3LFQLAQHWN : TopologyByExample.KCSpace (spWFSRCDY5HCMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRBBM5AYHLFVW Shared00.factWJPGPM6HKYUS («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factOCWFMOP72BI2 : TopologyByExample.KCSquare (spWFSRCDY5HCMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7TK52FT7RFS5 Shared00.factZCLDBZBPHG5J («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factLQYJNXLE64OU : T2Space (spWFSRCDY5HCMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJGEEAFF23WMM Shared00.factMJWM6GHROYKX («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factCRGDE3WJ3UUJ : ¬(CompactSpace (spWFSRCDY5HCMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factRBUIJXF7IZD6 : ¬(CountablyCompactSpace (spWFSRCDY5HCMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact6JZJGDPTLDKT : ¬(TopologyByExample.AnticompactSpace (spWFSRCDY5HCMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2N7TAQLFBC2R («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factQKLCWGTEQCPD : ¬(LocallyCompactSpace (spWFSRCDY5HCMU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNQ5B2AUHEBOT («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factLIVDFT2RATTB : TopologyByExample.CoherentSpace (spWFSRCDY5HCMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.factP7LVBKPNKT5C («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factLCJM3W26XA5L : ¬(SequentialSpace (spWFSRCDY5HCMU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factYZAYO2Q7M7CE : ¬(FrechetUrysohnSpace (spWFSRCDY5HCMU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factDGAEHPT6UUMW : ¬(FirstCountableTopology (spWFSRCDY5HCMU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXK6AW76TVXOC («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factILHAYXWRZTZ4 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spWFSRCDY5HCMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factUFUYVG5G6FPQ : TopologyByExample.CountablyTightSpace (spWFSRCDY5HCMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF Shared00.factAYZ3IFGTO7E2 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factAPDYJPFWI4LV : T1Space (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW4GWKEEKABAF Shared00.fact3I42ZXUZFZ4Q («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factZ3R6TFD3KPH3 : TopologyByExample.UniqueSequentialLimitsSpace (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSX5TO6WAI4PI Shared00.factA6MWFBSARZN3 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factVRW3USMJ4QDY : TopologyByExample.KCSpace (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTZBMATUQQ5D3 Shared00.factWJPGPM6HKYUS («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact7RSZQN2WM34W : TopologyByExample.KCSquare (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact27UGMAN2WHVB Shared00.factZCLDBZBPHG5J («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factMSL3LTTY5ESO : T2Space (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDOUG2WRTL3ZT Shared00.factMJWM6GHROYKX («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factPOT6W7HF3PUR : ¬(CompactSpace (spRPINBKSVZOIN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNKBKYF4Y34XQ («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factIXKFUBZIPIPL : CountablyCompactSpace (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZN2TIXAV66D2 Shared00.factABGKXZ6NJLP5 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factXDRGMSB4N3DO : ¬(TopologyByExample.AnticompactSpace (spRPINBKSVZOIN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factLGLNZM2AULND («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factUJIITBKSDUP4 : ¬(LocallyCompactSpace (spRPINBKSVZOIN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNQ5B2AUHEBOT («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factAOIFGNQWPXPK : TopologyByExample.CoherentSpace (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factI3BSUZY7OBM2 Shared00.factP7LVBKPNKT5C («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factOEXNKZIYAJSW : ¬(SequentialSpace (spRPINBKSVZOIN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP35M5BHVWM3G («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factH3PZESM2ZYGA : ¬(FrechetUrysohnSpace (spRPINBKSVZOIN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKGSOKZIRBZMG («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factO67B3MZLSKIE : ¬(FirstCountableTopology (spRPINBKSVZOIN)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXK6AW76TVXOC («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factCWOUGBECE6QZ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spRPINBKSVZOIN)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHNFL4OAKPEWS («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem factNPPOYWGW7UMR : TopologyByExample.CountablyTightSpace (spRPINBKSVZOIN) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5QYCSIQXLGQL Shared00.factAYZ3IFGTO7E2 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.TightNovak.Space)))
-- 000000000011001: sum(cross-fan, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factD7OSHJ4S2XAS, fact37CG4BZOOHEI, factMB2RKBJUJYUK, factHNVJM5J2KBOH, factGGXOK6IV7P3S, factVXXJZNBLGOSN, factQM4QLQCHYIJH, fact64IPA6A6Z44P, fact4DFOL5F64IPJ, factVGK3GIHMCDOF, fact6RE3OMXID4SH, factCDBHMQRULSLM, factCYBCG4S5PLBO, fact6ZABET4U5MRU, factVBEN4Z2GXO7U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19456 : Nat).testBit i.val) :=
  Core.mk_realises 19456 (dec_false factD7OSHJ4S2XAS) (dec_false fact37CG4BZOOHEI) (dec_false factMB2RKBJUJYUK) (dec_false factHNVJM5J2KBOH) (dec_false factGGXOK6IV7P3S) (dec_false factVXXJZNBLGOSN) (dec_false factQM4QLQCHYIJH) (dec_false fact64IPA6A6Z44P) (dec_false fact4DFOL5F64IPJ) (dec_false factVGK3GIHMCDOF) (dec_true fact6RE3OMXID4SH) (dec_true factCDBHMQRULSLM) (dec_false factCYBCG4S5PLBO) (dec_false fact6ZABET4U5MRU) (dec_true factVBEN4Z2GXO7U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19456 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises3⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19456 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factD7OSHJ4S2XAS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact37CG4BZOOHEI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factMB2RKBJUJYUK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factHNVJM5J2KBOH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factGGXOK6IV7P3S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factVXXJZNBLGOSN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factQM4QLQCHYIJH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact64IPA6A6Z44P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4DFOL5F64IPJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factVGK3GIHMCDOF)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact6RE3OMXID4SH)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factCDBHMQRULSLM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factCYBCG4S5PLBO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact6ZABET4U5MRU)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factVBEN4Z2GXO7U))
-- 000000100000001: sum(tight-novak, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(T1Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factOD5YBQZNZ6NG, factWVHPQCHGVS63, fact5BXQ5Q2D5RUH, factVFHBJ6VM64AO, fact3CJJHYMDES6R, factIIPOLZ5H33K5, factKFGE75XWF3V6, factBAMSKWUV2M52, factBTAEHVNP77IY, factQRS6MTA6S5ZT, factQUGZKPFLU4XK, factTRFO3ACIF3VI, factAI6PHFDYCJ4Z, factUR7P5V3LY7HT, factCZX456OCJMDJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (16448 : Nat).testBit i.val) :=
  Core.mk_realises 16448 (dec_false factOD5YBQZNZ6NG) (dec_false factWVHPQCHGVS63) (dec_false fact5BXQ5Q2D5RUH) (dec_false factVFHBJ6VM64AO) (dec_false fact3CJJHYMDES6R) (dec_false factIIPOLZ5H33K5) (dec_true factKFGE75XWF3V6) (dec_false factBAMSKWUV2M52) (dec_false factBTAEHVNP77IY) (dec_false factQRS6MTA6S5ZT) (dec_false factQUGZKPFLU4XK) (dec_false factTRFO3ACIF3VI) (dec_false factAI6PHFDYCJ4Z) (dec_false factUR7P5V3LY7HT) (dec_true factCZX456OCJMDJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16448 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises24⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 16448 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factOD5YBQZNZ6NG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factWVHPQCHGVS63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5BXQ5Q2D5RUH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factVFHBJ6VM64AO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact3CJJHYMDES6R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factIIPOLZ5H33K5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKFGE75XWF3V6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factBAMSKWUV2M52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factBTAEHVNP77IY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factQRS6MTA6S5ZT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factQUGZKPFLU4XK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTRFO3ACIF3VI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factAI6PHFDYCJ4Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factUR7P5V3LY7HT)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factCZX456OCJMDJ))
-- 000000100100001: sum(either-or, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨factH5IY5LEKR7CS, factH3RC2FPZGCDY, factEXV4NHQIVWMB, factIC6TBRXUIR43, factCP2UY6XPUXG5, factGTMOY54KZ2HB, factV23MP4SEDGBH, factAH4CTERVJKG6, fact24I2OQD2D6SE, factF2AV5BPXLJ5V, factOISC6VAGENF6, factTNJYCVGHT26J, factGORZB53YVHGK, fact5WK6Z3OWYB3O, factUVSI7R7H5ZJB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16960 : Nat).testBit i.val) :=
  Core.mk_realises 16960 (dec_false factH5IY5LEKR7CS) (dec_false factH3RC2FPZGCDY) (dec_false factEXV4NHQIVWMB) (dec_false factIC6TBRXUIR43) (dec_false factCP2UY6XPUXG5) (dec_false factGTMOY54KZ2HB) (dec_true factV23MP4SEDGBH) (dec_false factAH4CTERVJKG6) (dec_false fact24I2OQD2D6SE) (dec_true factF2AV5BPXLJ5V) (dec_false factOISC6VAGENF6) (dec_false factTNJYCVGHT26J) (dec_false factGORZB53YVHGK) (dec_false fact5WK6Z3OWYB3O) (dec_true factUVSI7R7H5ZJB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16960 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises29⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16960 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factH5IY5LEKR7CS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factH3RC2FPZGCDY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factEXV4NHQIVWMB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factIC6TBRXUIR43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factCP2UY6XPUXG5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factGTMOY54KZ2HB)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factV23MP4SEDGBH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factAH4CTERVJKG6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact24I2OQD2D6SE)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factF2AV5BPXLJ5V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factOISC6VAGENF6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTNJYCVGHT26J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factGORZB53YVHGK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact5WK6Z3OWYB3O)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factUVSI7R7H5ZJB))
-- 000000110100001: sum(tight-novak, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(T1Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(CompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (CountablyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(SequentialSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle))) := ⟨factKWSJH6O5F6EF, factNZPZ2MZ4MK3F, fact5U27WUZRTPFH, factAPGFGPU6T6MY, factBJP7YYTYYDCI, factUZVPFXQJCJXZ, factTJKLB47KY37I, factGXCBXQ7LUOPM, fact4MEHKCQAPIFS, factCJWGVEUY2UQM, factAT43VB6ZHX3J, factKY2UJHBGL7AP, fact6WKOQ5XZ7G7K, factNISZUSTFVJIT, factYQW5AAVN65KW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (17088 : Nat).testBit i.val) :=
  Core.mk_realises 17088 (dec_false factKWSJH6O5F6EF) (dec_false factNZPZ2MZ4MK3F) (dec_false fact5U27WUZRTPFH) (dec_false factAPGFGPU6T6MY) (dec_false factBJP7YYTYYDCI) (dec_false factUZVPFXQJCJXZ) (dec_true factTJKLB47KY37I) (dec_true factGXCBXQ7LUOPM) (dec_false fact4MEHKCQAPIFS) (dec_true factCJWGVEUY2UQM) (dec_false factAT43VB6ZHX3J) (dec_false factKY2UJHBGL7AP) (dec_false fact6WKOQ5XZ7G7K) (dec_false factNISZUSTFVJIT) (dec_true factYQW5AAVN65KW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17088 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, realises44⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, ?_⟩
    exact Core.mk_realises 17088 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factKWSJH6O5F6EF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factNZPZ2MZ4MK3F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5U27WUZRTPFH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factAPGFGPU6T6MY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factBJP7YYTYYDCI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factUZVPFXQJCJXZ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factTJKLB47KY37I)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factGXCBXQ7LUOPM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4MEHKCQAPIFS)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factCJWGVEUY2UQM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factAT43VB6ZHX3J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factKY2UJHBGL7AP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact6WKOQ5XZ7G7K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factNISZUSTFVJIT)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factYQW5AAVN65KW))
-- 000001100000000: sum(collapsed-spine, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(T1Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨factW5E4Q3BVVX75, factSNO2QZZTCYJB, factJDUDKT7PTVJ6, fact7RJYENWVVU3F, factRQNJDX7YUMKR, factJCDAOFUNZBUX, factG53RBF6XNCNA, factVRH6DB7BZGZN, factSI4IE4MUR64G, factEHT6UV5HQZOG, factU5O3ZZ2NU5YB, factH4X34NTKXKFV, fact6LRAWHMMUTOI, factIFN56IGNVEF4, factFAWH6CIPMJZU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (96 : Nat).testBit i.val) :=
  Core.mk_realises 96 (dec_false factW5E4Q3BVVX75) (dec_false factSNO2QZZTCYJB) (dec_false factJDUDKT7PTVJ6) (dec_false fact7RJYENWVVU3F) (dec_false factRQNJDX7YUMKR) (dec_true factJCDAOFUNZBUX) (dec_true factG53RBF6XNCNA) (dec_false factVRH6DB7BZGZN) (dec_false factSI4IE4MUR64G) (dec_false factEHT6UV5HQZOG) (dec_false factU5O3ZZ2NU5YB) (dec_false factH4X34NTKXKFV) (dec_false fact6LRAWHMMUTOI) (dec_false factIFN56IGNVEF4) (dec_false factFAWH6CIPMJZU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (96 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises45⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 96 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factW5E4Q3BVVX75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factSNO2QZZTCYJB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factJDUDKT7PTVJ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7RJYENWVVU3F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factRQNJDX7YUMKR)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factJCDAOFUNZBUX)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factG53RBF6XNCNA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factVRH6DB7BZGZN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factSI4IE4MUR64G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factEHT6UV5HQZOG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factU5O3ZZ2NU5YB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factH4X34NTKXKFV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact6LRAWHMMUTOI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factIFN56IGNVEF4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factFAWH6CIPMJZU))
-- 000001100100000: sum(either-or, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨factIYJWIPBBCQZW, fact7R7L5GWK5EGN, fact4FCMVG7OWWYU, factM5OVPYBKBTJP, factX4VA4LWKMKB6, factLNQKOBLEIKRU, fact6CUIDAZ5UEZQ, factJLC4IID6XI23, fact53E4F3FL4UPG, factCSJJ4MEEJEDK, factTDMAQM6LYMOI, factZD27E2LI2MWX, factEWGY4FZM2UHN, factVB42UJTIDYHM, factWI4PDB6JIJGE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (608 : Nat).testBit i.val) :=
  Core.mk_realises 608 (dec_false factIYJWIPBBCQZW) (dec_false fact7R7L5GWK5EGN) (dec_false fact4FCMVG7OWWYU) (dec_false factM5OVPYBKBTJP) (dec_false factX4VA4LWKMKB6) (dec_true factLNQKOBLEIKRU) (dec_true fact6CUIDAZ5UEZQ) (dec_false factJLC4IID6XI23) (dec_false fact53E4F3FL4UPG) (dec_true factCSJJ4MEEJEDK) (dec_false factTDMAQM6LYMOI) (dec_false factZD27E2LI2MWX) (dec_false factEWGY4FZM2UHN) (dec_false factVB42UJTIDYHM) (dec_false factWI4PDB6JIJGE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (608 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises50⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 608 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factIYJWIPBBCQZW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact7R7L5GWK5EGN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact4FCMVG7OWWYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factM5OVPYBKBTJP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factX4VA4LWKMKB6)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factLNQKOBLEIKRU)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6CUIDAZ5UEZQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factJLC4IID6XI23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact53E4F3FL4UPG)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factCSJJ4MEEJEDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factTDMAQM6LYMOI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factZD27E2LI2MWX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factEWGY4FZM2UHN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factVB42UJTIDYHM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factWI4PDB6JIJGE))
-- 110001100000010: sum(collapsed-spine, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (T1Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factXUOXWOYINFWQ, factWZCJY3ACCOKF, factMSQB2PNEVMXY, factLA3QOF4VGVHZ, factQNGJ3RFTPALR, fact6OJREXEKKINK, factPCYTCB7HEPWC, factQI45MDCKKR5X, factXOTIDSQYZ7NY, factQSLMPB46IWCD, fact4KP2CZ5PO4KG, factSBD5OWF2V4VG, factP3KMJ5XC4C5F, factDTECB5KBOVON, factI3V2BRQTTHPN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8291 : Nat).testBit i.val) :=
  Core.mk_realises 8291 (dec_true factXUOXWOYINFWQ) (dec_true factWZCJY3ACCOKF) (dec_false factMSQB2PNEVMXY) (dec_false factLA3QOF4VGVHZ) (dec_false factQNGJ3RFTPALR) (dec_true fact6OJREXEKKINK) (dec_true factPCYTCB7HEPWC) (dec_false factQI45MDCKKR5X) (dec_false factXOTIDSQYZ7NY) (dec_false factQSLMPB46IWCD) (dec_false fact4KP2CZ5PO4KG) (dec_false factSBD5OWF2V4VG) (dec_false factP3KMJ5XC4C5F) (dec_true factDTECB5KBOVON) (dec_false factI3V2BRQTTHPN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8291 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises148⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8291 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXUOXWOYINFWQ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factWZCJY3ACCOKF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factMSQB2PNEVMXY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factLA3QOF4VGVHZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factQNGJ3RFTPALR)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact6OJREXEKKINK)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factPCYTCB7HEPWC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factQI45MDCKKR5X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factXOTIDSQYZ7NY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factQSLMPB46IWCD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact4KP2CZ5PO4KG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factSBD5OWF2V4VG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factP3KMJ5XC4C5F)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factDTECB5KBOVON)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factI3V2BRQTTHPN))
-- 110001100100010: sum(collapsed-spine, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (T1Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (CountablyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨factGJ7BEBBRKRAO, fact4GB4H4SZL3QP, fact4A7KHI36E4UZ, factGXL3LC2V3KM5, factS5B6CPCVX7BH, fact7MYQJ45SYCOE, factRB4ATIEOZBF5, factXSEB3KOS2PTD, factFZXHQLQ3LFZP, factWYLMLZEQHPGX, factZQCQTFJYOLH5, factZOVNC7XO7VAA, factJWXDRT3FWUFB, factTOUTPWYLMWGJ, factDKZ4X5AMKCHU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8803 : Nat).testBit i.val) :=
  Core.mk_realises 8803 (dec_true factGJ7BEBBRKRAO) (dec_true fact4GB4H4SZL3QP) (dec_false fact4A7KHI36E4UZ) (dec_false factGXL3LC2V3KM5) (dec_false factS5B6CPCVX7BH) (dec_true fact7MYQJ45SYCOE) (dec_true factRB4ATIEOZBF5) (dec_false factXSEB3KOS2PTD) (dec_false factFZXHQLQ3LFZP) (dec_true factWYLMLZEQHPGX) (dec_false factZQCQTFJYOLH5) (dec_false factZOVNC7XO7VAA) (dec_false factJWXDRT3FWUFB) (dec_true factTOUTPWYLMWGJ) (dec_false factDKZ4X5AMKCHU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8803 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises151⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8803 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factGJ7BEBBRKRAO)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact4GB4H4SZL3QP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact4A7KHI36E4UZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factGXL3LC2V3KM5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factS5B6CPCVX7BH)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact7MYQJ45SYCOE)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factRB4ATIEOZBF5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXSEB3KOS2PTD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factFZXHQLQ3LFZP)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factWYLMLZEQHPGX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factZQCQTFJYOLH5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factZOVNC7XO7VAA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJWXDRT3FWUFB)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factTOUTPWYLMWGJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factDKZ4X5AMKCHU))
-- 110001101000010: double-ultrafilter
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (T1Space TopologyByExample.DoubleUltrafilter.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(T2Space TopologyByExample.DoubleUltrafilter.Space)) ∧ (CompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space)) := ⟨Shared00.factH4NWBPCWMPAW, Shared00.factHYMQSL4GJM5F, Shared00.factHNUVQXJBPR6U, Shared00.factMU3Z75X3HN4G, Shared00.factKNYI5WKVRBRH, Shared00.factY3EWVLQHESMA, Shared00.factTYHCER237IRE, Shared00.factQJJWJDAJZCJ2, Shared00.factUE36E6TTKEI2, Shared00.factQIVOUWLSPEUP, Shared00.factL57FTUEJIG7I, Shared00.fact4CQQHNNNQVZH, Shared00.factZU3Q6LKW7JMS, Shared00.factLGJZ64WWUPCK, Shared00.factON5SYXJG4UJH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (TopologyByExample.DoubleUltrafilter.Space) = (fun i ↦ (8547 : Nat).testBit i.val) :=
  Core.mk_realises 8547 (dec_true Shared00.factH4NWBPCWMPAW) (dec_true Shared00.factHYMQSL4GJM5F) (dec_false Shared00.factHNUVQXJBPR6U) (dec_false Shared00.factMU3Z75X3HN4G) (dec_false Shared00.factKNYI5WKVRBRH) (dec_true Shared00.factY3EWVLQHESMA) (dec_true Shared00.factTYHCER237IRE) (dec_false Shared00.factQJJWJDAJZCJ2) (dec_true Shared00.factUE36E6TTKEI2) (dec_false Shared00.factQIVOUWLSPEUP) (dec_false Shared00.factL57FTUEJIG7I) (dec_false Shared00.fact4CQQHNNNQVZH) (dec_false Shared00.factZU3Q6LKW7JMS) (dec_true Shared00.factLGJZ64WWUPCK) (dec_false Shared00.factON5SYXJG4UJH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8547 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, realises153⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleUltrafilter.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleUltrafilter.Space), inferInstance, ?_⟩
    exact Core.mk_realises 8547 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factH4NWBPCWMPAW)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factHYMQSL4GJM5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.factHNUVQXJBPR6U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.factMU3Z75X3HN4G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.factKNYI5WKVRBRH)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factY3EWVLQHESMA)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factTYHCER237IRE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factQJJWJDAJZCJ2)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factUE36E6TTKEI2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared00.factQIVOUWLSPEUP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.factL57FTUEJIG7I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact4CQQHNNNQVZH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.factZU3Q6LKW7JMS)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared00.factLGJZ64WWUPCK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared00.factON5SYXJG4UJH))
-- 110001101100000: sum(torus, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨factR32PHVBSIIRP, factNZ2T2EV6LJN2, factJOKKWM5ANZIM, fact65GSU4ZYVOAF, factTN7ALNYT653E, factBPLHFX27PCPT, fact4FOQKF4U36VH, factPITKFPYEHFEL, factBQYPPQGWRMH7, factO5CEIQPA25B6, factAKBOHCADVDVW, fact6KIYAYPC623M, factPQW6422I7HCN, fact6KEBJQ2J62QQ, fact647BS6JVGGDS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (867 : Nat).testBit i.val) :=
  Core.mk_realises 867 (dec_true factR32PHVBSIIRP) (dec_true factNZ2T2EV6LJN2) (dec_false factJOKKWM5ANZIM) (dec_false fact65GSU4ZYVOAF) (dec_false factTN7ALNYT653E) (dec_true factBPLHFX27PCPT) (dec_true fact4FOQKF4U36VH) (dec_false factPITKFPYEHFEL) (dec_true factBQYPPQGWRMH7) (dec_true factO5CEIQPA25B6) (dec_false factAKBOHCADVDVW) (dec_false fact6KIYAYPC623M) (dec_false factPQW6422I7HCN) (dec_false fact6KEBJQ2J62QQ) (dec_false fact647BS6JVGGDS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (867 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises154⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 867 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factR32PHVBSIIRP)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factNZ2T2EV6LJN2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factJOKKWM5ANZIM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact65GSU4ZYVOAF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factTN7ALNYT653E)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factBPLHFX27PCPT)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact4FOQKF4U36VH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factPITKFPYEHFEL)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factBQYPPQGWRMH7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factO5CEIQPA25B6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factAKBOHCADVDVW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact6KIYAYPC623M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factPQW6422I7HCN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact6KEBJQ2J62QQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact647BS6JVGGDS))
-- 111000100100001: sum(tight-novak, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (T1Space ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (CountablyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (¬(SequentialSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) := ⟨factV6DQLQDBC6C4, factHJORRPNUJCCF, factYRH7K2NP4PHH, factYIVU62DFWZE5, factNTUVBRVF3TW2, fact47TUVIABBJCW, factKEN67FSSNVBD, factIA5JIMB6V6NE, factCKJNSNVMG2UK, factA4LVZPM3IDNU, factRLHJETWLMXKY, fact2RHEEJ5ZYRP5, fact4LY6STXVSR4C, fact2N3QGMAP2MSB, factZDYSIN45UHYE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)) = (fun i ↦ (16967 : Nat).testBit i.val) :=
  Core.mk_realises 16967 (dec_true factV6DQLQDBC6C4) (dec_true factHJORRPNUJCCF) (dec_true factYRH7K2NP4PHH) (dec_false factYIVU62DFWZE5) (dec_false factNTUVBRVF3TW2) (dec_false fact47TUVIABBJCW) (dec_true factKEN67FSSNVBD) (dec_false factIA5JIMB6V6NE) (dec_false factCKJNSNVMG2UK) (dec_true factA4LVZPM3IDNU) (dec_false factRLHJETWLMXKY) (dec_false fact2RHEEJ5ZYRP5) (dec_false fact4LY6STXVSR4C) (dec_false fact2N3QGMAP2MSB) (dec_true factZDYSIN45UHYE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16967 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)), inferInstance, realises162⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 16967 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factV6DQLQDBC6C4)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHJORRPNUJCCF)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factYRH7K2NP4PHH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factYIVU62DFWZE5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factNTUVBRVF3TW2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact47TUVIABBJCW)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKEN67FSSNVBD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factIA5JIMB6V6NE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factCKJNSNVMG2UK)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factA4LVZPM3IDNU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRLHJETWLMXKY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact2RHEEJ5ZYRP5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact4LY6STXVSR4C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact2N3QGMAP2MSB)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factZDYSIN45UHYE))
-- 111001100100000: sum(torus, collapsed-spine)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)))) := ⟨fact2OCEQGQUDYKE, factMSNI7X3GMQUL, factP4FRQ4QXSNNB, factH3BY5XCDGWCC, factTOPSCA7ZS77R, factGDQA6EWNCAKX, fact7A33LN5VJH2Y, factPJPCV5HLDZDC, fact2MIOK4FPFEUI, factNEBS7ZDZKSGE, factL4LEVYVXXA5R, factE5ULX3J3WNPQ, factH56B4X4CXTZL, factLVDUXO7K7K4Q, factFHUYNUQPOLGJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)) = (fun i ↦ (615 : Nat).testBit i.val) :=
  Core.mk_realises 615 (dec_true fact2OCEQGQUDYKE) (dec_true factMSNI7X3GMQUL) (dec_true factP4FRQ4QXSNNB) (dec_false factH3BY5XCDGWCC) (dec_false factTOPSCA7ZS77R) (dec_true factGDQA6EWNCAKX) (dec_true fact7A33LN5VJH2Y) (dec_false factPJPCV5HLDZDC) (dec_false fact2MIOK4FPFEUI) (dec_true factNEBS7ZDZKSGE) (dec_false factL4LEVYVXXA5R) (dec_false factE5ULX3J3WNPQ) (dec_false factH56B4X4CXTZL) (dec_false factLVDUXO7K7K4Q) (dec_false factFHUYNUQPOLGJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (615 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, realises166⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.CollapsedSpine.Compactification)), inferInstance, ?_⟩
    exact Core.mk_realises 615 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2OCEQGQUDYKE)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factMSNI7X3GMQUL)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factP4FRQ4QXSNNB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factH3BY5XCDGWCC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factTOPSCA7ZS77R)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factGDQA6EWNCAKX)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact7A33LN5VJH2Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factPJPCV5HLDZDC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact2MIOK4FPFEUI)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factNEBS7ZDZKSGE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factL4LEVYVXXA5R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factE5ULX3J3WNPQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factH56B4X4CXTZL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factLVDUXO7K7K4Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factFHUYNUQPOLGJ))
-- 111110000100001: sum(plane, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨factO5WN5EFDP6WY, factHWTWX4ZIYYT6, factZM3LFQLAQHWN, factOCWFMOP72BI2, factLQYJNXLE64OU, factCRGDE3WJ3UUJ, factRBUIJXF7IZD6, fact6JZJGDPTLDKT, factQKLCWGTEQCPD, factLIVDFT2RATTB, factLCJM3W26XA5L, factYZAYO2Q7M7CE, factDGAEHPT6UUMW, factILHAYXWRZTZ4, factUFUYVG5G6FPQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16927 : Nat).testBit i.val) :=
  Core.mk_realises 16927 (dec_true factO5WN5EFDP6WY) (dec_true factHWTWX4ZIYYT6) (dec_true factZM3LFQLAQHWN) (dec_true factOCWFMOP72BI2) (dec_true factLQYJNXLE64OU) (dec_false factCRGDE3WJ3UUJ) (dec_false factRBUIJXF7IZD6) (dec_false fact6JZJGDPTLDKT) (dec_false factQKLCWGTEQCPD) (dec_true factLIVDFT2RATTB) (dec_false factLCJM3W26XA5L) (dec_false factYZAYO2Q7M7CE) (dec_false factDGAEHPT6UUMW) (dec_false factILHAYXWRZTZ4) (dec_true factUFUYVG5G6FPQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16927 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises186⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factO5WN5EFDP6WY)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factHWTWX4ZIYYT6)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factZM3LFQLAQHWN)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factOCWFMOP72BI2)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factLQYJNXLE64OU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factCRGDE3WJ3UUJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factRBUIJXF7IZD6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact6JZJGDPTLDKT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factQKLCWGTEQCPD)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factLIVDFT2RATTB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factLCJM3W26XA5L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factYZAYO2Q7M7CE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factDGAEHPT6UUMW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factILHAYXWRZTZ4)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factUFUYVG5G6FPQ))
-- 111110100100001: sum(torus, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (T2Space ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨factAPDYJPFWI4LV, factZ3R6TFD3KPH3, factVRW3USMJ4QDY, fact7RSZQN2WM34W, factMSL3LTTY5ESO, factPOT6W7HF3PUR, factIXKFUBZIPIPL, factXDRGMSB4N3DO, factUJIITBKSDUP4, factAOIFGNQWPXPK, factOEXNKZIYAJSW, factH3PZESM2ZYGA, factO67B3MZLSKIE, factCWOUGBECE6QZ, factNPPOYWGW7UMR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16991 : Nat).testBit i.val) :=
  Core.mk_realises 16991 (dec_true factAPDYJPFWI4LV) (dec_true factZ3R6TFD3KPH3) (dec_true factVRW3USMJ4QDY) (dec_true fact7RSZQN2WM34W) (dec_true factMSL3LTTY5ESO) (dec_false factPOT6W7HF3PUR) (dec_true factIXKFUBZIPIPL) (dec_false factXDRGMSB4N3DO) (dec_false factUJIITBKSDUP4) (dec_true factAOIFGNQWPXPK) (dec_false factOEXNKZIYAJSW) (dec_false factH3PZESM2ZYGA) (dec_false factO67B3MZLSKIE) (dec_false factCWOUGBECE6QZ) (dec_true factNPPOYWGW7UMR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16991 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises200⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factAPDYJPFWI4LV)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factZ3R6TFD3KPH3)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factVRW3USMJ4QDY)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact7RSZQN2WM34W)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factMSL3LTTY5ESO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factPOT6W7HF3PUR)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factIXKFUBZIPIPL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXDRGMSB4N3DO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factUJIITBKSDUP4)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factAOIFGNQWPXPK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factOEXNKZIYAJSW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factH3PZESM2ZYGA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factO67B3MZLSKIE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factCWOUGBECE6QZ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factNPPOYWGW7UMR))
end TopologyByExample.Slices.WeakSeparation.Witnesses
