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
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WeakPPointDeletion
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp7KH43YXTK7O4 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev spQ6GZ44TCMB4R := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)
private noncomputable abbrev spFUUQI2IFUJS7 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp7YX6UARVDUS5 := (TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)
private noncomputable abbrev spGVS6YSFS6QRH := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spG5WSHL2CNAP4 := TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
private noncomputable abbrev spE5IPSTEOKKDC := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spQFEHYNWYNQAW := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp6RYLYCSDI42I := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spRZMXCCEIF2TZ := (TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev spRLQTJOSVOV75 := (TopologyByExample.Appert) ⊕ (OnePoint ℚ)
private theorem factDGWHZBVOIGSX : ¬(T1Space (spFUUQI2IFUJS7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factUTMAG3BL76IM : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spFUUQI2IFUJS7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factJ3ITLK4IM7VB : ¬(TopologyByExample.KCSpace (spFUUQI2IFUJS7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factN7UDA5QXTFU7 : ¬(TopologyByExample.KCSquare (spFUUQI2IFUJS7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact2BHBTAIBNTLA : ¬(T2Space (spFUUQI2IFUJS7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factXDII2OGKKVB4 : ¬(CompactSpace (spFUUQI2IFUJS7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factCKGPPIRQKIKL : ¬(CountablyCompactSpace (spFUUQI2IFUJS7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factO4AMU7YUZVWS («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factQXKJGXGEFXYR : ¬(TopologyByExample.AnticompactSpace (spFUUQI2IFUJS7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factIWMEFWPL4MGZ : ¬(LocallyCompactSpace (spFUUQI2IFUJS7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5QYJZ75K2N2W («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factYBSZXQSBBJI7 : TopologyByExample.CoherentSpace (spFUUQI2IFUJS7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFH7UPCXXE4IB Shared00.factXS5QADBTJSRP («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factCMTBJMU2QHZV : ¬(SequentialSpace (spFUUQI2IFUJS7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNCZFTD7IN7GN («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact7HWYVAK5ZJ2T : ¬(FrechetUrysohnSpace (spFUUQI2IFUJS7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOPCPJD5PXXDK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factS6HUKCAVVSTE : ¬(FirstCountableTopology (spFUUQI2IFUJS7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDPHU4IORFAVP («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact2S3PJ3WVE3ZK : ¬(TopologyByExample.SequentiallyDiscreteSpace (spFUUQI2IFUJS7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact65Q7MOKJAGYV : TopologyByExample.CountablyTightSpace (spFUUQI2IFUJS7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.factXNSCWGK4IAEH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem factI3RYW2N2GKTE : ¬(T1Space (spRZMXCCEIF2TZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact34CCXNAA3QFB («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2UN7UODF5BI3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spRZMXCCEIF2TZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOVN5V5KTVPOC («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factYX24D6QTN6AD : ¬(TopologyByExample.KCSpace (spRZMXCCEIF2TZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMGTF6IEM324M («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factKDI75QZP2YSA : ¬(TopologyByExample.KCSquare (spRZMXCCEIF2TZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factILOPTXO4UQJP («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factHQC2H62N3WT3 : ¬(T2Space (spRZMXCCEIF2TZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJSIYQN4TR6J5 («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2A2QI6GTOEEZ : ¬(CompactSpace (spRZMXCCEIF2TZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact7TIJHZNXO4J4 : ¬(CountablyCompactSpace (spRZMXCCEIF2TZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factO4AMU7YUZVWS («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factS535AFVKKZ7M : TopologyByExample.AnticompactSpace (spRZMXCCEIF2TZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMVDSMBMKGH2F Shared00.factOML3ZEI3A7EC («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact5KJIAADICIT7 : ¬(LocallyCompactSpace (spRZMXCCEIF2TZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5QYJZ75K2N2W («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factBYA5WESVUX4O : TopologyByExample.CoherentSpace (spRZMXCCEIF2TZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXS5QADBTJSRP Shared00.factXTBV43ODHIBJ («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factPUYWBCYWM5JW : ¬(SequentialSpace (spRZMXCCEIF2TZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNCZFTD7IN7GN («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factE4XZPO7WPE63 : ¬(FrechetUrysohnSpace (spRZMXCCEIF2TZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOPCPJD5PXXDK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factVA7CY4VCPCLB : ¬(FirstCountableTopology (spRZMXCCEIF2TZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDPHU4IORFAVP («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factDFGLVQUZKRCH : ¬(TopologyByExample.SequentiallyDiscreteSpace (spRZMXCCEIF2TZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUZ2TBF6LYRQM («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factLSRV77IL3GYJ : TopologyByExample.CountablyTightSpace (spRZMXCCEIF2TZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXNSCWGK4IAEH Shared00.fact3OKG3GXUB6BT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact7E55AHX6UGPU : ¬(T1Space (spQ6GZ44TCMB4R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factGYJYE6DAOKON : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spQ6GZ44TCMB4R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factP6VAOPR7INZD : ¬(TopologyByExample.KCSpace (spQ6GZ44TCMB4R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factA3HXJH7EKPX6 : ¬(TopologyByExample.KCSquare (spQ6GZ44TCMB4R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factYRWXKOU736ZN : ¬(T2Space (spQ6GZ44TCMB4R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factP5EWQA2CI2GB : ¬(CompactSpace (spQ6GZ44TCMB4R)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factETJRB76AHZ7C («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factL6ASTZAJSSYX : CountablyCompactSpace (spQ6GZ44TCMB4R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.factEYFSPIRRB4SN («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factFXZIVIUPKWGA : ¬(TopologyByExample.AnticompactSpace (spQ6GZ44TCMB4R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact4U5D43ZUIOXU : ¬(LocallyCompactSpace (spQ6GZ44TCMB4R)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5TW2LXR4VGLY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factUM5XPI63MXBH : TopologyByExample.CoherentSpace (spQ6GZ44TCMB4R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFH7UPCXXE4IB Shared00.factMBGCNFSPFXSM («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factNPLUCX2M4Y4T : SequentialSpace (spQ6GZ44TCMB4R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXALJ3UCS54XK Shared00.factPU5EFGJUYX6X («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factGVKGCG2QQDFA : FrechetUrysohnSpace (spQ6GZ44TCMB4R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5CYEVUA4MEYJ Shared00.factOK3RPM5D3DET («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factBIIZB6QIZDDA : ¬(FirstCountableTopology (spQ6GZ44TCMB4R)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factH44D5WZ7NNFZ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factOKM46FK6NI3N : ¬(TopologyByExample.SequentiallyDiscreteSpace (spQ6GZ44TCMB4R)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact5KMU2SPLTQEF : TopologyByExample.CountablyTightSpace (spQ6GZ44TCMB4R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.fact45UATW2GSFK4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem factKC2X6MQO3EDY : ¬(T1Space (spQFEHYNWYNQAW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact34CCXNAA3QFB («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factSCHHICMOVNLC : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spQFEHYNWYNQAW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOVN5V5KTVPOC («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factW6LVXFSHJ7ZE : ¬(TopologyByExample.KCSpace (spQFEHYNWYNQAW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMGTF6IEM324M («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact6RWQ4JAZ62GH : ¬(TopologyByExample.KCSquare (spQFEHYNWYNQAW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factILOPTXO4UQJP («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factDDDPHH2264SW : ¬(T2Space (spQFEHYNWYNQAW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJSIYQN4TR6J5 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factO3QAC2R6QARN : ¬(CompactSpace (spQFEHYNWYNQAW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact4KFA7U7LJBXV : CountablyCompactSpace (spQFEHYNWYNQAW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXUETBPPR5ZK4 Shared00.factV5GT5Z5MUQ4I («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factMQ5VCMGYUIYM : TopologyByExample.AnticompactSpace (spQFEHYNWYNQAW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6WPDGSTOH6XN Shared00.factOML3ZEI3A7EC («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factSTXS2T3AA6GW : ¬(LocallyCompactSpace (spQFEHYNWYNQAW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factAJX6JLNRPCHX : TopologyByExample.CoherentSpace (spQFEHYNWYNQAW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4XLDXFVAOWJZ Shared00.factXTBV43ODHIBJ («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factKVQWVMADHNFJ : ¬(SequentialSpace (spQFEHYNWYNQAW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5T5CQYE5CMMU («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factLQIQSXAMMQ2Y : ¬(FrechetUrysohnSpace (spQFEHYNWYNQAW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDBAOQKYJF2O5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factRLGIFCLLALG3 : ¬(FirstCountableTopology (spQFEHYNWYNQAW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQ2VH4N27JPK3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factXFLJORNEZGYO : ¬(TopologyByExample.SequentiallyDiscreteSpace (spQFEHYNWYNQAW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUZ2TBF6LYRQM («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factRE5GTOWKJXGF : ¬(TopologyByExample.CountablyTightSpace (spQFEHYNWYNQAW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factER6MPWL3VQ5M («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.Pseudocircle)))
private theorem factAXPCJSPFVRPW : ¬(T1Space (sp7KH43YXTK7O4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factE7ASOISL2EBB : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7KH43YXTK7O4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factWJ4MAIGIMSE6 : ¬(TopologyByExample.KCSpace (sp7KH43YXTK7O4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factBATHORUVOF2D : ¬(TopologyByExample.KCSquare (sp7KH43YXTK7O4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factM3JNWSGE6STF : ¬(T2Space (sp7KH43YXTK7O4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factB4KG6P3MRILD : CompactSpace (sp7KH43YXTK7O4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCWQN66X35RGP Shared00.fact3BYZGSOEQPHH («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factKUG6LSULX2NG : CountablyCompactSpace (sp7KH43YXTK7O4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5BE3QQSJYVQQ Shared00.factG25TEKBQA6DZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factHCDABUKASJXS : ¬(TopologyByExample.AnticompactSpace (sp7KH43YXTK7O4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem fact32SH6EBSAD5A : ¬(LocallyCompactSpace (sp7KH43YXTK7O4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factI6ZUBV5OFMAV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factJQUQFZTDKA3D : TopologyByExample.CoherentSpace (sp7KH43YXTK7O4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFH7UPCXXE4IB Shared00.factVXNXKYLLHBUO («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factUCMBWIMEPUIE : SequentialSpace (sp7KH43YXTK7O4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXALJ3UCS54XK Shared00.factMIQLCXVXCXCU («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factG77WTL6L5T3C : FrechetUrysohnSpace (sp7KH43YXTK7O4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5CYEVUA4MEYJ Shared00.factFZYUR4D55NQC («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem fact5XW7L6VP3RZC : ¬(FirstCountableTopology (sp7KH43YXTK7O4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact53G775BMZWZO («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factB3QD4S4YNH6G : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7KH43YXTK7O4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factCVKU6HRNELND : TopologyByExample.CountablyTightSpace (sp7KH43YXTK7O4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4MXIWDIUEE4V Shared00.factVAM5EEI4ANUB («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spG5WSHL2CNAP4)))
private theorem factNKECEUL7MDL7 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact7BGIUMWKOD75 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem factPKPADI3YFGIT : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact7BGIUMWKOD75 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem factSGAIIIG2DBPH : FrechetUrysohnSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ factPKPADI3YFGIT (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Pseudocircle)))
private theorem factXCGMEEFKXSDH : T1Space (sp6RYLYCSDI42I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFASTWX2SKCV5 Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factHMMBLUN6HQ6R : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6RYLYCSDI42I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factAJYDTH35G2M3 : ¬(TopologyByExample.KCSpace (sp6RYLYCSDI42I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4XLQQZ5SSUOY : ¬(TopologyByExample.KCSquare (sp6RYLYCSDI42I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factBROCP2H5QKZR : ¬(T2Space (sp6RYLYCSDI42I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factENAXN3M6J5FD : ¬(CompactSpace (sp6RYLYCSDI42I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factETJRB76AHZ7C («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factOMIRGV5RPRUI : CountablyCompactSpace (sp6RYLYCSDI42I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEYFSPIRRB4SN Shared00.factMBCZSGOIIIFH («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factG222B3CDGI4P : ¬(TopologyByExample.AnticompactSpace (sp6RYLYCSDI42I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factUYWTP47SIYTJ : ¬(LocallyCompactSpace (sp6RYLYCSDI42I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factJBOUM4ZZU2IE : TopologyByExample.CoherentSpace (sp6RYLYCSDI42I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factMBGCNFSPFXSM Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact3NBHJYWVL3PE : SequentialSpace (sp6RYLYCSDI42I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPU5EFGJUYX6X Shared00.fact42QTYMPYIJMW («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factJBFF3UXYSIC7 : FrechetUrysohnSpace (sp6RYLYCSDI42I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOK3RPM5D3DET Shared00.factA7V66IHYQSDG («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factBFEEMYJ7S7GZ : ¬(FirstCountableTopology (sp6RYLYCSDI42I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factH44D5WZ7NNFZ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact7DJVKVVBGFJF : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6RYLYCSDI42I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem factRSZD4LMGZE26 : TopologyByExample.CountablyTightSpace (sp6RYLYCSDI42I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact45UATW2GSFK4 Shared00.factSO5ZIGTEFCC2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4L4GB6VKD5KI : T1Space (spE5IPSTEOKKDC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFASTWX2SKCV5 Shared00.factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factOUNP5MG3HBZX : TopologyByExample.UniqueSequentialLimitsSpace (spE5IPSTEOKKDC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAGBXYDNZFEMH Shared00.factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factW5GVCMOJ2SSE : ¬(TopologyByExample.KCSpace (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGHCRFAUPAQFX : ¬(TopologyByExample.KCSquare (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factP5T2MIODX7EC : ¬(T2Space (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factCXOWYEJI6UM3 : ¬(CompactSpace (spE5IPSTEOKKDC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factETJRB76AHZ7C («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factKGHBI2LGGFQP : CountablyCompactSpace (spE5IPSTEOKKDC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEYFSPIRRB4SN Shared00.factTYHCER237IRE («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factBEZJ4QDDUMIY : ¬(TopologyByExample.AnticompactSpace (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factUZH3VKJOIW2D : ¬(LocallyCompactSpace (spE5IPSTEOKKDC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5TW2LXR4VGLY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQ3U3EFC6AIOM : ¬(TopologyByExample.CoherentSpace (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factXT27RNPSPZY3 : ¬(SequentialSpace (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factOQHWCK7UBFOD : ¬(FrechetUrysohnSpace (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factTOFQ5GMCDZU2 : ¬(FirstCountableTopology (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factJVTRPLYRF5BH : ¬(TopologyByExample.SequentiallyDiscreteSpace (spE5IPSTEOKKDC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNWY22D6A4AW3 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3L3BRQNLVS5J : ¬(TopologyByExample.CountablyTightSpace (spE5IPSTEOKKDC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factUL3HWVDZUVJE : T1Space (spGVS6YSFS6QRH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQSXSVQL6BMAJ Shared00.factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6C7QQE5FJ3T2 : TopologyByExample.UniqueSequentialLimitsSpace (spGVS6YSFS6QRH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPRB4KIMGKBWB Shared00.factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factPE76OYUKHV4G : ¬(TopologyByExample.KCSpace (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3JA2CXTVLBKK : ¬(TopologyByExample.KCSquare (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact22TDWIT4ZPXM : ¬(T2Space (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factZZQHV4PVPAHX : ¬(CompactSpace (spGVS6YSFS6QRH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWLNEIK6VD3PR («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factPA5HA5HSF4OR : CountablyCompactSpace (spGVS6YSFS6QRH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXUETBPPR5ZK4 Shared00.factTYHCER237IRE («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGNDW64BZVXDO : ¬(TopologyByExample.AnticompactSpace (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factBFSV5SCSKA5P : ¬(LocallyCompactSpace (spGVS6YSFS6QRH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXSM2ICWFVGOG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factEAWOPIIOO6RE : ¬(TopologyByExample.CoherentSpace (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factKL6YSCW6V53C : ¬(SequentialSpace (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factKCVGJOJ2HL5L : ¬(FrechetUrysohnSpace (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factLVYOAGXP6QEK : ¬(FirstCountableTopology (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGMTPFM5REUPQ : TopologyByExample.SequentiallyDiscreteSpace (spGVS6YSFS6QRH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6JIB6S4MMBAL Shared00.factLGJZ64WWUPCK («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factEKELNQXOP7BI : ¬(TopologyByExample.CountablyTightSpace (spGVS6YSFS6QRH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4DPMWHLJBMND : T1Space (sp7YX6UARVDUS5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factH4NWBPCWMPAW Shared00.fact2LXMHJJELKX3 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factXRUVO3RW2XB5 : TopologyByExample.UniqueSequentialLimitsSpace (sp7YX6UARVDUS5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHYMQSL4GJM5F Shared00.factBV7YQ4QO5ZAD («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factQKDSHI2BONMX : ¬(TopologyByExample.KCSpace (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factFIN5FTIZDTWE : ¬(TopologyByExample.KCSquare (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factJYCBKKAQZ6KG : ¬(T2Space (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factLGJH3TEDHQDA : ¬(CompactSpace (sp7YX6UARVDUS5)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZUEX2OAEWYEH («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factDV72LB52BIYJ : CountablyCompactSpace (sp7YX6UARVDUS5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTYHCER237IRE Shared00.factZB4NPVOTQ4UT («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factCVJ7MY7SJJPF : ¬(TopologyByExample.AnticompactSpace (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factGPLOBX7OD7X7 : LocallyCompactSpace (sp7YX6UARVDUS5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUE36E6TTKEI2 Shared00.factZWUUHRV2KPNY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factT3GIK7LM5S4I : ¬(TopologyByExample.CoherentSpace (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factRF42GMGOAZVS : ¬(SequentialSpace (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factR7O4RZD6NIF3 : ¬(FrechetUrysohnSpace (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factMVC7CJMQ47NV : ¬(FirstCountableTopology (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factEOCHRPBGI3FN : TopologyByExample.SequentiallyDiscreteSpace (sp7YX6UARVDUS5) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLGJZ64WWUPCK Shared00.factOMPQCHB3MMDF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem factY33DOYRC7KVQ : ¬(TopologyByExample.CountablyTightSpace (sp7YX6UARVDUS5)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.WeakPPointDeletion)))
private theorem fact5EMJDL4EIDLA : T1Space (spRLQTJOSVOV75) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3XCEXMARS2QN Shared00.factNXIRME2H4Y75 («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factLHVJKFA2SPL5 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
private theorem factAQXOI2DJWGQT : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert :=
  propLogicVXPYTCAQVOBL _ _ _ Shared00.factXS5QADBTJSRP factLHVJKFA2SPL5 (fun _ _ ↦ «conditional_rule.coherent-totally-disconnected-implies-unique-sequential-limits» (X := (TopologyByExample.Appert)))
private theorem factDQPJJ7B6SDTO : TopologyByExample.UniqueSequentialLimitsSpace (spRLQTJOSVOV75) :=
  propLogicWZFWVUAVDWQS _ _ _ factAQXOI2DJWGQT Shared00.fact2VKJNVU7FH6G («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact55KRJGVOT7VJ : TopologyByExample.KCSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factG2RMWR4NNPVS (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Appert)))
private theorem factNCRXRURYQ6PN : TopologyByExample.KCSpace (spRLQTJOSVOV75) :=
  propLogicWZFWVUAVDWQS _ _ _ fact55KRJGVOT7VJ Shared00.fact4CFCDJHFJDYE («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factSZ7R6DDCQ7DZ : ¬(TopologyByExample.KCSquare (spRLQTJOSVOV75)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSLOPJC4XDWAE («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factPV6ZHG25E6IG : ¬(T2Space (spRLQTJOSVOV75)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKFYERT5SGVZQ («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factVJBLI4CVSWII : ¬(CompactSpace (spRLQTJOSVOV75)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact3MUDLJTFZWJI : ¬(CountablyCompactSpace (spRLQTJOSVOV75)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factO4AMU7YUZVWS («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact3KKEU6VOGVWS : ¬(TopologyByExample.AnticompactSpace (spRLQTJOSVOV75)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLAAB4M5NH3U2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factL7TKOOANPBCF : ¬(LocallyCompactSpace (spRLQTJOSVOV75)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5QYJZ75K2N2W («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factA4U3DLTPTUQN : TopologyByExample.CoherentSpace (spRLQTJOSVOV75) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXS5QADBTJSRP Shared00.factNAJ63754SJRP («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factOROS6KQL3JKU : ¬(SequentialSpace (spRLQTJOSVOV75)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNCZFTD7IN7GN («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factVL34NU66ZUEU : ¬(FrechetUrysohnSpace (spRLQTJOSVOV75)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factOPCPJD5PXXDK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factWE7TMYMTB5FA : ¬(FirstCountableTopology (spRLQTJOSVOV75)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDPHU4IORFAVP («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factSRAYEYLEAMCE : ¬(TopologyByExample.SequentiallyDiscreteSpace (spRLQTJOSVOV75)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4VIWA44QTOUY («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factM7XS5W777VCQ : TopologyByExample.CountablyTightSpace (spRLQTJOSVOV75) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXNSCWGK4IAEH Shared00.factLBFDNB5H35SY («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem factSDNKHIGHAZXJ : WeaklyLocallyCompactSpace (spG5WSHL2CNAP4) :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact3BYZGSOEQPHH (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (spG5WSHL2CNAP4)))
private theorem factZ3NICMCVBGTU : ¬(AlexandrovDiscrete (spG5WSHL2CNAP4)) :=
  propLogicHSOW4744KAQM _ _ Shared00.fact53G775BMZWZO (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (spG5WSHL2CNAP4)))
private theorem factBDBIVUUVIPOA : ¬(TopologyByExample.AnticompactSpace (spG5WSHL2CNAP4)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSDNKHIGHAZXJ factZ3NICMCVBGTU (fun _ _ ↦ «conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» (X := (spG5WSHL2CNAP4)))
private theorem factZ4BTILUISBNZ : ¬(TopologicalSpace.MetrizableSpace (spG5WSHL2CNAP4)) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.fact53G775BMZWZO (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (spG5WSHL2CNAP4)))
private theorem factGB2DLUXEEOYG : ¬(DiscreteTopology (spG5WSHL2CNAP4)) :=
  propLogicHSOW4744KAQM _ _ factZ4BTILUISBNZ (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (spG5WSHL2CNAP4)))
private theorem fact6V3AAFLMV4Z3 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spG5WSHL2CNAP4)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared00.factFZYUR4D55NQC factGB2DLUXEEOYG (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (spG5WSHL2CNAP4)))
private theorem factF2SSGG5EBMDE : TopologyByExample.KCSquare TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factG2RMWR4NNPVS (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.Appert)))
private theorem factKSDF7MW5DVBN : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factMVDSMBMKGH2F Shared00.fact3XCEXMARS2QN (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
-- 000000000100001: sum(either-or, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))) := ⟨factDGWHZBVOIGSX, factUTMAG3BL76IM, factJ3ITLK4IM7VB, factN7UDA5QXTFU7, fact2BHBTAIBNTLA, factXDII2OGKKVB4, factCKGPPIRQKIKL, factQXKJGXGEFXYR, factIWMEFWPL4MGZ, factYBSZXQSBBJI7, factCMTBJMU2QHZV, fact7HWYVAK5ZJ2T, factS6HUKCAVVSTE, fact2S3PJ3WVE3ZK, fact65Q7MOKJAGYV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (16896 : Nat).testBit i.val) :=
  Core.mk_realises 16896 (dec_false factDGWHZBVOIGSX) (dec_false factUTMAG3BL76IM) (dec_false factJ3ITLK4IM7VB) (dec_false factN7UDA5QXTFU7) (dec_false fact2BHBTAIBNTLA) (dec_false factXDII2OGKKVB4) (dec_false factCKGPPIRQKIKL) (dec_false factQXKJGXGEFXYR) (dec_false factIWMEFWPL4MGZ) (dec_true factYBSZXQSBBJI7) (dec_false factCMTBJMU2QHZV) (dec_false fact7HWYVAK5ZJ2T) (dec_false factS6HUKCAVVSTE) (dec_false fact2S3PJ3WVE3ZK) (dec_true fact65Q7MOKJAGYV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16896 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)), inferInstance, realises6⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)), inferInstance, ?_⟩
    exact Core.mk_realises 16896 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factDGWHZBVOIGSX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factUTMAG3BL76IM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factJ3ITLK4IM7VB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factN7UDA5QXTFU7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact2BHBTAIBNTLA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factXDII2OGKKVB4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factCKGPPIRQKIKL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factQXKJGXGEFXYR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factIWMEFWPL4MGZ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factYBSZXQSBBJI7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factCMTBJMU2QHZV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact7HWYVAK5ZJ2T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factS6HUKCAVVSTE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact2S3PJ3WVE3ZK)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact65Q7MOKJAGYV))
-- 000000010100001: sum(appert-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))) := ⟨factI3RYW2N2GKTE, fact2UN7UODF5BI3, factYX24D6QTN6AD, factKDI75QZP2YSA, factHQC2H62N3WT3, fact2A2QI6GTOEEZ, fact7TIJHZNXO4J4, factS535AFVKKZ7M, fact5KJIAADICIT7, factBYA5WESVUX4O, factPUYWBCYWM5JW, factE4XZPO7WPE63, factVA7CY4VCPCLB, factDFGLVQUZKRCH, factLSRV77IL3GYJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (17024 : Nat).testBit i.val) :=
  Core.mk_realises 17024 (dec_false factI3RYW2N2GKTE) (dec_false fact2UN7UODF5BI3) (dec_false factYX24D6QTN6AD) (dec_false factKDI75QZP2YSA) (dec_false factHQC2H62N3WT3) (dec_false fact2A2QI6GTOEEZ) (dec_false fact7TIJHZNXO4J4) (dec_true factS535AFVKKZ7M) (dec_false fact5KJIAADICIT7) (dec_true factBYA5WESVUX4O) (dec_false factPUYWBCYWM5JW) (dec_false factE4XZPO7WPE63) (dec_false factVA7CY4VCPCLB) (dec_false factDFGLVQUZKRCH) (dec_true factLSRV77IL3GYJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17024 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, realises21⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, ?_⟩
    exact Core.mk_realises 17024 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factI3RYW2N2GKTE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact2UN7UODF5BI3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factYX24D6QTN6AD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factKDI75QZP2YSA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factHQC2H62N3WT3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact2A2QI6GTOEEZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact7TIJHZNXO4J4)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factS535AFVKKZ7M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact5KJIAADICIT7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factBYA5WESVUX4O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factPUYWBCYWM5JW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factE4XZPO7WPE63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factVA7CY4VCPCLB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factDFGLVQUZKRCH)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factLSRV77IL3GYJ))
-- 000000100111001: sum(either-or, ordinal-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) := ⟨fact7E55AHX6UGPU, factGYJYE6DAOKON, factP6VAOPR7INZD, factA3HXJH7EKPX6, factYRWXKOU736ZN, factP5EWQA2CI2GB, factL6ASTZAJSSYX, factFXZIVIUPKWGA, fact4U5D43ZUIOXU, factUM5XPI63MXBH, factNPLUCX2M4Y4T, factGVKGCG2QQDFA, factBIIZB6QIZDDA, factOKM46FK6NI3N, fact5KMU2SPLTQEF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)) = (fun i ↦ (20032 : Nat).testBit i.val) :=
  Core.mk_realises 20032 (dec_false fact7E55AHX6UGPU) (dec_false factGYJYE6DAOKON) (dec_false factP6VAOPR7INZD) (dec_false factA3HXJH7EKPX6) (dec_false factYRWXKOU736ZN) (dec_false factP5EWQA2CI2GB) (dec_true factL6ASTZAJSSYX) (dec_false factFXZIVIUPKWGA) (dec_false fact4U5D43ZUIOXU) (dec_true factUM5XPI63MXBH) (dec_true factNPLUCX2M4Y4T) (dec_true factGVKGCG2QQDFA) (dec_false factBIIZB6QIZDDA) (dec_false factOKM46FK6NI3N) (dec_true fact5KMU2SPLTQEF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20032 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, realises31⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, ?_⟩
    exact Core.mk_realises 20032 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact7E55AHX6UGPU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factGYJYE6DAOKON)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factP6VAOPR7INZD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factA3HXJH7EKPX6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factYRWXKOU736ZN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factP5EWQA2CI2GB)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factL6ASTZAJSSYX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factFXZIVIUPKWGA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4U5D43ZUIOXU)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factUM5XPI63MXBH)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factNPLUCX2M4Y4T)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factGVKGCG2QQDFA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factBIIZB6QIZDDA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOKM46FK6NI3N)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact5KMU2SPLTQEF))
-- 000000110100000: sum(novak-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)))) := ⟨factKC2X6MQO3EDY, factSCHHICMOVNLC, factW6LVXFSHJ7ZE, fact6RWQ4JAZ62GH, factDDDPHH2264SW, factO3QAC2R6QARN, fact4KFA7U7LJBXV, factMQ5VCMGYUIYM, factSTXS2T3AA6GW, factAJX6JLNRPCHX, factKVQWVMADHNFJ, factLQIQSXAMMQ2Y, factRLGIFCLLALG3, factXFLJORNEZGYO, factRE5GTOWKJXGF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (704 : Nat).testBit i.val) :=
  Core.mk_realises 704 (dec_false factKC2X6MQO3EDY) (dec_false factSCHHICMOVNLC) (dec_false factW6LVXFSHJ7ZE) (dec_false fact6RWQ4JAZ62GH) (dec_false factDDDPHH2264SW) (dec_false factO3QAC2R6QARN) (dec_true fact4KFA7U7LJBXV) (dec_true factMQ5VCMGYUIYM) (dec_false factSTXS2T3AA6GW) (dec_true factAJX6JLNRPCHX) (dec_false factKVQWVMADHNFJ) (dec_false factLQIQSXAMMQ2Y) (dec_false factRLGIFCLLALG3) (dec_false factXFLJORNEZGYO) (dec_false factRE5GTOWKJXGF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (704 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, realises43⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, ?_⟩
    exact Core.mk_realises 704 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factKC2X6MQO3EDY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factSCHHICMOVNLC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factW6LVXFSHJ7ZE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6RWQ4JAZ62GH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factDDDPHH2264SW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factO3QAC2R6QARN)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact4KFA7U7LJBXV)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factMQ5VCMGYUIYM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factSTXS2T3AA6GW)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factAJX6JLNRPCHX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factKVQWVMADHNFJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factLQIQSXAMMQ2Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factRLGIFCLLALG3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factXFLJORNEZGYO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factRE5GTOWKJXGF))
-- 000001100111001: sum(either-or, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨factAXPCJSPFVRPW, factE7ASOISL2EBB, factWJ4MAIGIMSE6, factBATHORUVOF2D, factM3JNWSGE6STF, factB4KG6P3MRILD, factKUG6LSULX2NG, factHCDABUKASJXS, fact32SH6EBSAD5A, factJQUQFZTDKA3D, factUCMBWIMEPUIE, factG77WTL6L5T3C, fact5XW7L6VP3RZC, factB3QD4S4YNH6G, factCVKU6HRNELND⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (20064 : Nat).testBit i.val) :=
  Core.mk_realises 20064 (dec_false factAXPCJSPFVRPW) (dec_false factE7ASOISL2EBB) (dec_false factWJ4MAIGIMSE6) (dec_false factBATHORUVOF2D) (dec_false factM3JNWSGE6STF) (dec_true factB4KG6P3MRILD) (dec_true factKUG6LSULX2NG) (dec_false factHCDABUKASJXS) (dec_false fact32SH6EBSAD5A) (dec_true factJQUQFZTDKA3D) (dec_true factUCMBWIMEPUIE) (dec_true factG77WTL6L5T3C) (dec_false fact5XW7L6VP3RZC) (dec_false factB3QD4S4YNH6G) (dec_true factCVKU6HRNELND)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20064 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises53⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 20064 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factAXPCJSPFVRPW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factE7ASOISL2EBB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factWJ4MAIGIMSE6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factBATHORUVOF2D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factM3JNWSGE6STF)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factB4KG6P3MRILD)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKUG6LSULX2NG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factHCDABUKASJXS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact32SH6EBSAD5A)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factJQUQFZTDKA3D)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factUCMBWIMEPUIE)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factG77WTL6L5T3C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact5XW7L6VP3RZC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factB3QD4S4YNH6G)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factCVKU6HRNELND))
-- 000001111111101: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (CountablyCompactSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (SequentialSpace TopologyByExample.Pseudocircle) ∧ (FrechetUrysohnSpace TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Pseudocircle) := ⟨Shared00.fact34CCXNAA3QFB, Shared00.factOVN5V5KTVPOC, Shared00.factMGTF6IEM324M, Shared00.factILOPTXO4UQJP, Shared00.factJSIYQN4TR6J5, Shared00.fact6ZH7T7DNAPMG, Shared00.factV5GT5Z5MUQ4I, Shared00.factOML3ZEI3A7EC, factNKECEUL7MDL7, Shared00.factXTBV43ODHIBJ, Shared00.factTP6TFTRQAUD6, factSGAIIIG2DBPH, factPKPADI3YFGIT, Shared00.factUZ2TBF6LYRQM, Shared00.fact3OKG3GXUB6BT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (24544 : Nat).testBit i.val) :=
  Core.mk_realises 24544 (dec_false Shared00.fact34CCXNAA3QFB) (dec_false Shared00.factOVN5V5KTVPOC) (dec_false Shared00.factMGTF6IEM324M) (dec_false Shared00.factILOPTXO4UQJP) (dec_false Shared00.factJSIYQN4TR6J5) (dec_true Shared00.fact6ZH7T7DNAPMG) (dec_true Shared00.factV5GT5Z5MUQ4I) (dec_true Shared00.factOML3ZEI3A7EC) (dec_true factNKECEUL7MDL7) (dec_true Shared00.factXTBV43ODHIBJ) (dec_true Shared00.factTP6TFTRQAUD6) (dec_true factSGAIIIG2DBPH) (dec_true factPKPADI3YFGIT) (dec_false Shared00.factUZ2TBF6LYRQM) (dec_true Shared00.fact3OKG3GXUB6BT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24544 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Pseudocircle), inferInstance, realises65⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Pseudocircle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Pseudocircle), inferInstance, ?_⟩
    exact Core.mk_realises 24544 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared00.fact34CCXNAA3QFB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared00.factOVN5V5KTVPOC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.factMGTF6IEM324M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.factILOPTXO4UQJP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.factJSIYQN4TR6J5)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6ZH7T7DNAPMG)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factV5GT5Z5MUQ4I)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factOML3ZEI3A7EC)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factNKECEUL7MDL7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.factXTBV43ODHIBJ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.factTP6TFTRQAUD6)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factSGAIIIG2DBPH)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factPKPADI3YFGIT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.factUZ2TBF6LYRQM)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact3OKG3GXUB6BT))
-- 100000100111001: sum(ordinal-fan, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) := ⟨factXCGMEEFKXSDH, factHMMBLUN6HQ6R, factAJYDTH35G2M3, fact4XLQQZ5SSUOY, factBROCP2H5QKZR, factENAXN3M6J5FD, factOMIRGV5RPRUI, factG222B3CDGI4P, factUYWTP47SIYTJ, factJBOUM4ZZU2IE, fact3NBHJYWVL3PE, factJBFF3UXYSIC7, factBFEEMYJ7S7GZ, fact7DJVKVVBGFJF, factRSZD4LMGZE26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (20033 : Nat).testBit i.val) :=
  Core.mk_realises 20033 (dec_true factXCGMEEFKXSDH) (dec_false factHMMBLUN6HQ6R) (dec_false factAJYDTH35G2M3) (dec_false fact4XLQQZ5SSUOY) (dec_false factBROCP2H5QKZR) (dec_false factENAXN3M6J5FD) (dec_true factOMIRGV5RPRUI) (dec_false factG222B3CDGI4P) (dec_false factUYWTP47SIYTJ) (dec_true factJBOUM4ZZU2IE) (dec_true fact3NBHJYWVL3PE) (dec_true factJBFF3UXYSIC7) (dec_false factBFEEMYJ7S7GZ) (dec_false fact7DJVKVVBGFJF) (dec_true factRSZD4LMGZE26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20033 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises94⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 20033 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXCGMEEFKXSDH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factHMMBLUN6HQ6R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factAJYDTH35G2M3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact4XLQQZ5SSUOY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factBROCP2H5QKZR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factENAXN3M6J5FD)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factOMIRGV5RPRUI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factG222B3CDGI4P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factUYWTP47SIYTJ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factJBOUM4ZZU2IE)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact3NBHJYWVL3PE)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factJBFF3UXYSIC7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factBFEEMYJ7S7GZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact7DJVKVVBGFJF)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factRSZD4LMGZE26))
-- 110000100000000: sum(ordinal-fan, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact4L4GB6VKD5KI, factOUNP5MG3HBZX, factW5GVCMOJ2SSE, factGHCRFAUPAQFX, factP5T2MIODX7EC, factCXOWYEJI6UM3, factKGHBI2LGGFQP, factBEZJ4QDDUMIY, factUZH3VKJOIW2D, factQ3U3EFC6AIOM, factXT27RNPSPZY3, factOQHWCK7UBFOD, factTOFQ5GMCDZU2, factJVTRPLYRF5BH, fact3L3BRQNLVS5J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (67 : Nat).testBit i.val) :=
  Core.mk_realises 67 (dec_true fact4L4GB6VKD5KI) (dec_true factOUNP5MG3HBZX) (dec_false factW5GVCMOJ2SSE) (dec_false factGHCRFAUPAQFX) (dec_false factP5T2MIODX7EC) (dec_false factCXOWYEJI6UM3) (dec_true factKGHBI2LGGFQP) (dec_false factBEZJ4QDDUMIY) (dec_false factUZH3VKJOIW2D) (dec_false factQ3U3EFC6AIOM) (dec_false factXT27RNPSPZY3) (dec_false factOQHWCK7UBFOD) (dec_false factTOFQ5GMCDZU2) (dec_false factJVTRPLYRF5BH) (dec_false fact3L3BRQNLVS5J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (67 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises136⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 67 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact4L4GB6VKD5KI)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factOUNP5MG3HBZX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factW5GVCMOJ2SSE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factGHCRFAUPAQFX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factP5T2MIODX7EC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factCXOWYEJI6UM3)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKGHBI2LGGFQP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factBEZJ4QDDUMIY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factUZH3VKJOIW2D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factQ3U3EFC6AIOM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factXT27RNPSPZY3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factOQHWCK7UBFOD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factTOFQ5GMCDZU2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJVTRPLYRF5BH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact3L3BRQNLVS5J))
-- 110000100000010: sum(novak-space, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factUL3HWVDZUVJE, fact6C7QQE5FJ3T2, factPE76OYUKHV4G, fact3JA2CXTVLBKK, fact22TDWIT4ZPXM, factZZQHV4PVPAHX, factPA5HA5HSF4OR, factGNDW64BZVXDO, factBFSV5SCSKA5P, factEAWOPIIOO6RE, factKL6YSCW6V53C, factKCVGJOJ2HL5L, factLVYOAGXP6QEK, factGMTPFM5REUPQ, factEKELNQXOP7BI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8259 : Nat).testBit i.val) :=
  Core.mk_realises 8259 (dec_true factUL3HWVDZUVJE) (dec_true fact6C7QQE5FJ3T2) (dec_false factPE76OYUKHV4G) (dec_false fact3JA2CXTVLBKK) (dec_false fact22TDWIT4ZPXM) (dec_false factZZQHV4PVPAHX) (dec_true factPA5HA5HSF4OR) (dec_false factGNDW64BZVXDO) (dec_false factBFSV5SCSKA5P) (dec_false factEAWOPIIOO6RE) (dec_false factKL6YSCW6V53C) (dec_false factKCVGJOJ2HL5L) (dec_false factLVYOAGXP6QEK) (dec_true factGMTPFM5REUPQ) (dec_false factEKELNQXOP7BI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8259 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises138⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8259 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factUL3HWVDZUVJE)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact6C7QQE5FJ3T2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factPE76OYUKHV4G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3JA2CXTVLBKK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact22TDWIT4ZPXM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factZZQHV4PVPAHX)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factPA5HA5HSF4OR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGNDW64BZVXDO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factBFSV5SCSKA5P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factEAWOPIIOO6RE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factKL6YSCW6V53C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factKCVGJOJ2HL5L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factLVYOAGXP6QEK)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factGMTPFM5REUPQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factEKELNQXOP7BI))
-- 110000101000010: sum(double-ultrafilter, weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (T1Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)))) := ⟨fact4DPMWHLJBMND, factXRUVO3RW2XB5, factQKDSHI2BONMX, factFIN5FTIZDTWE, factJYCBKKAQZ6KG, factLGJH3TEDHQDA, factDV72LB52BIYJ, factCVJ7MY7SJJPF, factGPLOBX7OD7X7, factT3GIK7LM5S4I, factRF42GMGOAZVS, factR7O4RZD6NIF3, factMVC7CJMQ47NV, factEOCHRPBGI3FN, factY33DOYRC7KVQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)) = (fun i ↦ (8515 : Nat).testBit i.val) :=
  Core.mk_realises 8515 (dec_true fact4DPMWHLJBMND) (dec_true factXRUVO3RW2XB5) (dec_false factQKDSHI2BONMX) (dec_false factFIN5FTIZDTWE) (dec_false factJYCBKKAQZ6KG) (dec_false factLGJH3TEDHQDA) (dec_true factDV72LB52BIYJ) (dec_false factCVJ7MY7SJJPF) (dec_true factGPLOBX7OD7X7) (dec_false factT3GIK7LM5S4I) (dec_false factRF42GMGOAZVS) (dec_false factR7O4RZD6NIF3) (dec_false factMVC7CJMQ47NV) (dec_true factEOCHRPBGI3FN) (dec_false factY33DOYRC7KVQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8515 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, realises143⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.WeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8515 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact4DPMWHLJBMND)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factXRUVO3RW2XB5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factQKDSHI2BONMX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factFIN5FTIZDTWE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factJYCBKKAQZ6KG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factLGJH3TEDHQDA)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factDV72LB52BIYJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factCVJ7MY7SJJPF)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factGPLOBX7OD7X7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factT3GIK7LM5S4I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRF42GMGOAZVS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factR7O4RZD6NIF3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factMVC7CJMQ47NV)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factEOCHRPBGI3FN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factY33DOYRC7KVQ))
-- 111000000100001: sum(appert-space, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (T1Space ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) := ⟨fact5EMJDL4EIDLA, factDQPJJ7B6SDTO, factNCRXRURYQ6PN, factSZ7R6DDCQ7DZ, factPV6ZHG25E6IG, factVJBLI4CVSWII, fact3MUDLJTFZWJI, fact3KKEU6VOGVWS, factL7TKOOANPBCF, factA4U3DLTPTUQN, factOROS6KQL3JKU, factVL34NU66ZUEU, factWE7TMYMTB5FA, factSRAYEYLEAMCE, factM7XS5W777VCQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)) = (fun i ↦ (16903 : Nat).testBit i.val) :=
  Core.mk_realises 16903 (dec_true fact5EMJDL4EIDLA) (dec_true factDQPJJ7B6SDTO) (dec_true factNCRXRURYQ6PN) (dec_false factSZ7R6DDCQ7DZ) (dec_false factPV6ZHG25E6IG) (dec_false factVJBLI4CVSWII) (dec_false fact3MUDLJTFZWJI) (dec_false fact3KKEU6VOGVWS) (dec_false factL7TKOOANPBCF) (dec_true factA4U3DLTPTUQN) (dec_false factOROS6KQL3JKU) (dec_false factVL34NU66ZUEU) (dec_false factWE7TMYMTB5FA) (dec_false factSRAYEYLEAMCE) (dec_true factM7XS5W777VCQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16903 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (OnePoint ℚ)), inferInstance, realises157⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 16903 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact5EMJDL4EIDLA)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factDQPJJ7B6SDTO)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factNCRXRURYQ6PN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factSZ7R6DDCQ7DZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factPV6ZHG25E6IG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factVJBLI4CVSWII)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact3MUDLJTFZWJI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact3KKEU6VOGVWS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factL7TKOOANPBCF)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factA4U3DLTPTUQN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factOROS6KQL3JKU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factVL34NU66ZUEU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factWE7TMYMTB5FA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factSRAYEYLEAMCE)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factM7XS5W777VCQ))
-- 111001100111001: van-douwen-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := ⟨Shared00.factOHPPNJCKJJY3, Shared00.fact64AZ5WRI2RQJ, Shared00.factLNVMMNJCPAWS, Shared00.factIBBGONEQIV7D, Shared00.factRPHTBQANZUE3, Shared00.fact3BYZGSOEQPHH, Shared00.factG25TEKBQA6DZ, factBDBIVUUVIPOA, Shared00.factI6ZUBV5OFMAV, Shared00.factVXNXKYLLHBUO, Shared00.factMIQLCXVXCXCU, Shared00.factFZYUR4D55NQC, Shared00.fact53G775BMZWZO, fact6V3AAFLMV4Z3, Shared00.factVAM5EEI4ANUB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) = (fun i ↦ (20071 : Nat).testBit i.val) :=
  Core.mk_realises 20071 (dec_true Shared00.factOHPPNJCKJJY3) (dec_true Shared00.fact64AZ5WRI2RQJ) (dec_true Shared00.factLNVMMNJCPAWS) (dec_false Shared00.factIBBGONEQIV7D) (dec_false Shared00.factRPHTBQANZUE3) (dec_true Shared00.fact3BYZGSOEQPHH) (dec_true Shared00.factG25TEKBQA6DZ) (dec_false factBDBIVUUVIPOA) (dec_false Shared00.factI6ZUBV5OFMAV) (dec_true Shared00.factVXNXKYLLHBUO) (dec_true Shared00.factMIQLCXVXCXCU) (dec_true Shared00.factFZYUR4D55NQC) (dec_false Shared00.fact53G775BMZWZO) (dec_false fact6V3AAFLMV4Z3) (dec_true Shared00.factVAM5EEI4ANUB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20071 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, realises170⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, ?_⟩
    exact Core.mk_realises 20071 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factOHPPNJCKJJY3)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact64AZ5WRI2RQJ)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.factLNVMMNJCPAWS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.factIBBGONEQIV7D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.factRPHTBQANZUE3)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact3BYZGSOEQPHH)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factG25TEKBQA6DZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factBDBIVUUVIPOA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factI6ZUBV5OFMAV)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.factVXNXKYLLHBUO)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.factMIQLCXVXCXCU)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.factFZYUR4D55NQC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact53G775BMZWZO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact6V3AAFLMV4Z3)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.factVAM5EEI4ANUB))
-- 111110010100011: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (T1Space TopologyByExample.Appert) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert) ∧ (TopologyByExample.KCSpace TopologyByExample.Appert) ∧ (TopologyByExample.KCSquare TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(CountablyCompactSpace TopologyByExample.Appert)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.Appert) ∧ (¬(LocallyCompactSpace TopologyByExample.Appert)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Appert) ∧ (¬(SequentialSpace TopologyByExample.Appert)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.Appert)) ∧ (¬(FirstCountableTopology TopologyByExample.Appert)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Appert) := ⟨Shared00.fact3XCEXMARS2QN, factAQXOI2DJWGQT, fact55KRJGVOT7VJ, factF2SSGG5EBMDE, Shared00.factG2RMWR4NNPVS, Shared00.factVQXT77SLGWHF, Shared00.factO4AMU7YUZVWS, Shared00.factMVDSMBMKGH2F, Shared00.fact5QYJZ75K2N2W, Shared00.factXS5QADBTJSRP, Shared00.factNCZFTD7IN7GN, Shared00.factOPCPJD5PXXDK, Shared00.factDPHU4IORFAVP, factKSDF7MW5DVBN, Shared00.factXNSCWGK4IAEH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (25247 : Nat).testBit i.val) :=
  Core.mk_realises 25247 (dec_true Shared00.fact3XCEXMARS2QN) (dec_true factAQXOI2DJWGQT) (dec_true fact55KRJGVOT7VJ) (dec_true factF2SSGG5EBMDE) (dec_true Shared00.factG2RMWR4NNPVS) (dec_false Shared00.factVQXT77SLGWHF) (dec_false Shared00.factO4AMU7YUZVWS) (dec_true Shared00.factMVDSMBMKGH2F) (dec_false Shared00.fact5QYJZ75K2N2W) (dec_true Shared00.factXS5QADBTJSRP) (dec_false Shared00.factNCZFTD7IN7GN) (dec_false Shared00.factOPCPJD5PXXDK) (dec_false Shared00.factDPHU4IORFAVP) (dec_true factKSDF7MW5DVBN) (dec_true Shared00.factXNSCWGK4IAEH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25247 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Appert), inferInstance, realises197⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Appert)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Appert), inferInstance, ?_⟩
    exact Core.mk_realises 25247 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact3XCEXMARS2QN)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factAQXOI2DJWGQT)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact55KRJGVOT7VJ)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factF2SSGG5EBMDE)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.factG2RMWR4NNPVS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factVQXT77SLGWHF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factO4AMU7YUZVWS)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factMVDSMBMKGH2F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact5QYJZ75K2N2W)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.factXS5QADBTJSRP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.factNCZFTD7IN7GN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.factOPCPJD5PXXDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.factDPHU4IORFAVP)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factKSDF7MW5DVBN)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.factXNSCWGK4IAEH))
-- 111110110100010: novak-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (T1Space TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier) ∧ (T2Space TopologyByExample.NovakSpace.Carrier) ∧ (¬(CompactSpace TopologyByExample.NovakSpace.Carrier)) ∧ (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier) ∧ (¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier) ∧ (¬(SequentialSpace TopologyByExample.NovakSpace.Carrier)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier)) ∧ (¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier)) := ⟨Shared00.factQSXSVQL6BMAJ, Shared00.factPRB4KIMGKBWB, Shared00.factNDFQR2IQAQEK, Shared00.factM6EHMKDC7VNU, Shared00.factMCJOADYL7PFF, Shared00.factWLNEIK6VD3PR, Shared00.factXUETBPPR5ZK4, Shared00.fact6WPDGSTOH6XN, Shared00.factXSM2ICWFVGOG, Shared00.fact4XLDXFVAOWJZ, Shared00.fact5T5CQYE5CMMU, Shared00.factDBAOQKYJF2O5, Shared00.factQ2VH4N27JPK3, Shared00.fact6JIB6S4MMBAL, Shared00.factER6MPWL3VQ5M⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow (TopologyByExample.NovakSpace.Carrier) = (fun i ↦ (8927 : Nat).testBit i.val) :=
  Core.mk_realises 8927 (dec_true Shared00.factQSXSVQL6BMAJ) (dec_true Shared00.factPRB4KIMGKBWB) (dec_true Shared00.factNDFQR2IQAQEK) (dec_true Shared00.factM6EHMKDC7VNU) (dec_true Shared00.factMCJOADYL7PFF) (dec_false Shared00.factWLNEIK6VD3PR) (dec_true Shared00.factXUETBPPR5ZK4) (dec_true Shared00.fact6WPDGSTOH6XN) (dec_false Shared00.factXSM2ICWFVGOG) (dec_true Shared00.fact4XLDXFVAOWJZ) (dec_false Shared00.fact5T5CQYE5CMMU) (dec_false Shared00.factDBAOQKYJF2O5) (dec_false Shared00.factQ2VH4N27JPK3) (dec_true Shared00.fact6JIB6S4MMBAL) (dec_false Shared00.factER6MPWL3VQ5M)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8927 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, realises210⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.NovakSpace.Carrier)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.NovakSpace.Carrier), inferInstance, ?_⟩
    exact Core.mk_realises 8927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.factQSXSVQL6BMAJ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factPRB4KIMGKBWB)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.factNDFQR2IQAQEK)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.factM6EHMKDC7VNU)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.factMCJOADYL7PFF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factWLNEIK6VD3PR)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.factXUETBPPR5ZK4)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6WPDGSTOH6XN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.factXSM2ICWFVGOG)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact4XLDXFVAOWJZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact5T5CQYE5CMMU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.factDBAOQKYJF2O5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.factQ2VH4N27JPK3)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6JIB6S4MMBAL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared00.factER6MPWL3VQ5M))
end TopologyByExample.Slices.WeakSeparation.Witnesses
