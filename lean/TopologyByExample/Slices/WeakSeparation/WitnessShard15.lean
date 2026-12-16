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
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.StandardStoneHyper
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
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRetracts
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
import TopologyByExample.Theorems.Door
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
import TopologyByExample.Theorems.GDeltaProperties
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
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
private noncomputable abbrev spBK4L5BH7CF7X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev spKD7IBB476NVU := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev spRBF33KWUI6Y2 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spOPNSZXNNZBHV := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp43ZFGVWOIHAV := (TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev spEPVI4FJJ265O := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev spJNP5WX5HSIAX := (ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev spICMICNHHZDMU := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spHQZ5DPMU75A6 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev spD2RF22KCW3X2 := OnePoint TopologyByExample.OpenLongRay
private theorem factJNDVGA5VH7CX : ¬(T1Space (spJNP5WX5HSIAX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem factUIF7NTBFY4BG : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spJNP5WX5HSIAX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSCMXR2PX2JVO («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact2BZYX7W4QYGZ : ¬(TopologyByExample.KCSpace (spJNP5WX5HSIAX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5SYPHLUR7BIO («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem factJDO4QVLF4GQO : ¬(TopologyByExample.KCSquare (spJNP5WX5HSIAX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5KASPFVMCWP5 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact2VN54CWJGRVP : ¬(T2Space (spJNP5WX5HSIAX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLIX4SJUFHPHB («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact235W2U2AORSB : ¬(CompactSpace (spJNP5WX5HSIAX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact7O3TWDGVNH3W : ¬(CountablyCompactSpace (spJNP5WX5HSIAX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact56HDBYXZ7B2C : ¬(TopologyByExample.AnticompactSpace (spJNP5WX5HSIAX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLOYU2WM7R5RR («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem factLBPKOKEKX57I : LocallyCompactSpace (spJNP5WX5HSIAX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7Y4STOSGZM5 Shared01.factHLU6RL7CL7DB («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact2XUPBOFY2JRA : TopologyByExample.CoherentSpace (spJNP5WX5HSIAX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGMATBEDAX3GM Shared01.factIYMLB3YAZGSF («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem factN6CVQJVHZZCI : ¬(SequentialSpace (spJNP5WX5HSIAX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact7SOJGQVZ2ECQ : ¬(FrechetUrysohnSpace (spJNP5WX5HSIAX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem factYGFXGYQ3IDTN : ¬(FirstCountableTopology (spJNP5WX5HSIAX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem fact524QFAEYU4O4 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spJNP5WX5HSIAX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQ7GP24CUQXQL («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem factD4H3BL4QBWYY : ¬(TopologyByExample.CountablyTightSpace (spJNP5WX5HSIAX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (spD2RF22KCW3X2)))
private theorem factYDUSHZ5A2JOQ : ¬(T1Space (spRBF33KWUI6Y2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factZFGMJ2MZUE5E : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spRBF33KWUI6Y2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factWMWKA4FSFTR7 : ¬(TopologyByExample.KCSpace (spRBF33KWUI6Y2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factUZVKHA5IDIAA : ¬(TopologyByExample.KCSquare (spRBF33KWUI6Y2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factYVUZ5VSBAAGJ : ¬(T2Space (spRBF33KWUI6Y2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact23KQ66X33KRN : CompactSpace (spRBF33KWUI6Y2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7YDBE7P2X2UL Shared01.factENO5UV6IIRBU («conditional_rule.sum-compact» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factJKYD6MCPQXXX : CountablyCompactSpace (spRBF33KWUI6Y2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNBFTPUHCT7ZT Shared01.factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVZYCOOL5DZQ6 : ¬(TopologyByExample.AnticompactSpace (spRBF33KWUI6Y2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLOYU2WM7R5RR («conditional_rule.sum-anticompact» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factH74HFV2LSSCM : LocallyCompactSpace (spRBF33KWUI6Y2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHLU6RL7CL7DB Shared01.fact7WYZTZZPIAH3 («conditional_rule.sum-locally-compact» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6LP4WLYRAZUD : ¬(TopologyByExample.CoherentSpace (spRBF33KWUI6Y2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factTBJHJVCVBPHE : ¬(SequentialSpace (spRBF33KWUI6Y2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factNB6NUBVQ4WM2 : ¬(FrechetUrysohnSpace (spRBF33KWUI6Y2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factFM43YIJAPKFK : ¬(FirstCountableTopology (spRBF33KWUI6Y2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factOX2HJ4CXVLOO : ¬(TopologyByExample.SequentiallyDiscreteSpace (spRBF33KWUI6Y2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ7GP24CUQXQL («conditional_rule.sum-sequentially-discrete» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4YNKNYQWKVBP : ¬(TopologyByExample.CountablyTightSpace (spRBF33KWUI6Y2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (spD2RF22KCW3X2)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factY6U5U57OIK2O : ¬(T1Space (spOPNSZXNNZBHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factKW6ILFX7NK5W : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spOPNSZXNNZBHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOEUR6C4ODNLZ («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factI2HU7VRRDJ2A : ¬(TopologyByExample.KCSpace (spOPNSZXNNZBHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factO7L55NLPDEOZ : ¬(TopologyByExample.KCSquare (spOPNSZXNNZBHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTR74UBOZDQAB («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factAGLRRDFOBV4T : ¬(T2Space (spOPNSZXNNZBHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factEJVZRO5O2MNU : CompactSpace (spOPNSZXNNZBHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factENO5UV6IIRBU («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factALHFSY6VIZHK : CountablyCompactSpace (spOPNSZXNNZBHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUNHH6USWRCSQ Shared01.factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3LU5A4SQGV5L : ¬(TopologyByExample.AnticompactSpace (spOPNSZXNNZBHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factANHB3HTGJ2TV : LocallyCompactSpace (spOPNSZXNNZBHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factATETZAZUYSY6 Shared01.fact7WYZTZZPIAH3 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factCMHG5UTUH27X : ¬(TopologyByExample.CoherentSpace (spOPNSZXNNZBHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factXKJQHHLO6UY6 : SequentialSpace (spOPNSZXNNZBHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDCC4QNC222MC Shared01.fact5AAX7NDZRMMR («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factZQFT44P7IFAA : FrechetUrysohnSpace (spOPNSZXNNZBHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2F43EBUMJVVB Shared01.fact6GYLFOLZOLHY («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact55UJ5GBVCDBE : ¬(FirstCountableTopology (spOPNSZXNNZBHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQH3JIWKGCRZ4 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spOPNSZXNNZBHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHQKSDBC2YPBA : TopologyByExample.CountablyTightSpace (spOPNSZXNNZBHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factB5EROFDRKRVN Shared01.factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factBHHBPLPGZ6N7 : ¬(T1Space (spBK4L5BH7CF7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factKJPFIVXZ3EGI : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spBK4L5BH7CF7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factWGHKRKI5KOKF : ¬(TopologyByExample.KCSpace (spBK4L5BH7CF7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factVNLLO6TMTU5P : ¬(TopologyByExample.KCSquare (spBK4L5BH7CF7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem fact7COZILE5UWE5 : ¬(T2Space (spBK4L5BH7CF7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factQET4S4JVHQ7B : CompactSpace (spBK4L5BH7CF7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCWQN66X35RGP Shared01.fact7YDBE7P2X2UL («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem fact43CEP72GYZ6D : CountablyCompactSpace (spBK4L5BH7CF7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5BE3QQSJYVQQ Shared01.factNBFTPUHCT7ZT («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factJCRR3RVT63G6 : ¬(TopologyByExample.AnticompactSpace (spBK4L5BH7CF7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factZF54NZ4MTMXN : LocallyCompactSpace (spBK4L5BH7CF7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factHLU6RL7CL7DB («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factGOARY7JIPXBG : TopologyByExample.CoherentSpace (spBK4L5BH7CF7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFH7UPCXXE4IB Shared01.factIYMLB3YAZGSF («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factN6TUUXJMVJFK : ¬(SequentialSpace (spBK4L5BH7CF7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factOBOIE5E7NCP2 : ¬(FrechetUrysohnSpace (spBK4L5BH7CF7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factF3CIPSRT5PW5 : ¬(FirstCountableTopology (spBK4L5BH7CF7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factP7ICX5QLG5GW : ¬(TopologyByExample.SequentiallyDiscreteSpace (spBK4L5BH7CF7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factD2HFVDBNRUU2 : ¬(TopologyByExample.CountablyTightSpace (spBK4L5BH7CF7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spD2RF22KCW3X2)))
private theorem factUPNRLZHQMUT4 : ¬(T1Space (spKD7IBB476NVU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factNL3MHAV6DKQC : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spKD7IBB476NVU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factYNGZUWOJ7C3A : ¬(TopologyByExample.KCSpace (spKD7IBB476NVU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factMPWBT3N7HEGO : ¬(TopologyByExample.KCSquare (spKD7IBB476NVU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact2DJDJ6ZR24NE : ¬(T2Space (spKD7IBB476NVU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factC4OG5Y5WG45V : CompactSpace (spKD7IBB476NVU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCWQN66X35RGP Shared01.factM6I5SVIYE4CE («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factZATB7L2ULURF : CountablyCompactSpace (spKD7IBB476NVU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5BE3QQSJYVQQ Shared01.factJNUMWS4ACYTZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factAKMHAYSEQNAK : ¬(TopologyByExample.AnticompactSpace (spKD7IBB476NVU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factIF4HSOTGDDGW : LocallyCompactSpace (spKD7IBB476NVU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factVBDBNNSAJO4U («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factNHVRAO2MUI2R : TopologyByExample.CoherentSpace (spKD7IBB476NVU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFH7UPCXXE4IB Shared01.fact23B6WOW5W3JH («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factZDCCZGD5GXCU : ¬(SequentialSpace (spKD7IBB476NVU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factTKXW7ETNH3ZJ : ¬(FrechetUrysohnSpace (spKD7IBB476NVU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factSYWAKXZTK5TY : ¬(FirstCountableTopology (spKD7IBB476NVU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factEDM73DB5LFJG : ¬(TopologyByExample.SequentiallyDiscreteSpace (spKD7IBB476NVU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factFETDYYDB6F65 : TopologyByExample.CountablyTightSpace (spKD7IBB476NVU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4MXIWDIUEE4V Shared01.factVM3IHNA7RER4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factLES6KYYGXLCG : T1Space (sp43ZFGVWOIHAV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAYXJTH4IA6D4 Shared01.factD64NVSAAUUNU («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factR4OIV33L7SRC : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp43ZFGVWOIHAV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factNP65EEKDJPEM : ¬(TopologyByExample.KCSpace (sp43ZFGVWOIHAV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factH5IVW2VSJ6VU : ¬(TopologyByExample.KCSquare (sp43ZFGVWOIHAV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factV4NPO7TYDI5O : ¬(T2Space (sp43ZFGVWOIHAV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem fact3OTXUCHZCYUX : CompactSpace (sp43ZFGVWOIHAV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF2BCYRGBHY5T Shared01.fact7YDBE7P2X2UL («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factI34YPEADK576 : CountablyCompactSpace (sp43ZFGVWOIHAV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRL2Z4GLIPFLY Shared01.factNBFTPUHCT7ZT («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factH7JA3YD26XJG : ¬(TopologyByExample.AnticompactSpace (sp43ZFGVWOIHAV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLOYU2WM7R5RR («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factLDARLHEXMN3A : ¬(LocallyCompactSpace (sp43ZFGVWOIHAV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factIPQ2QAFSB4DW : ¬(TopologyByExample.CoherentSpace (sp43ZFGVWOIHAV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factLNTI22S43PVL : ¬(SequentialSpace (sp43ZFGVWOIHAV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factE763N4FKNJ4K («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factJGBMARLV6DSI : ¬(FrechetUrysohnSpace (sp43ZFGVWOIHAV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPKUXGHPLNBNU («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factBSHMNQOJBCOK : ¬(FirstCountableTopology (sp43ZFGVWOIHAV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNHUPBJ6KSZDK («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factKU5FZY6TSBJU : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp43ZFGVWOIHAV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQ7GP24CUQXQL («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem fact6DCKQERI4DPN : ¬(TopologyByExample.CountablyTightSpace (sp43ZFGVWOIHAV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU3GB6ULNG6PR («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (spD2RF22KCW3X2)))
private theorem factRMOI2CXHWQHZ : T1Space (spEPVI4FJJ265O) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAYXJTH4IA6D4 Shared01.fact6Z42ATX3NRRR («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact7V2BPR7MOQ3X : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact7MBCH64LFWTP : ¬(TopologyByExample.KCSpace (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factUXKNCE4TC3XZ : ¬(TopologyByExample.KCSquare (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factBQDSCTZPIYX5 : ¬(T2Space (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factDEYAPZVJ4QXL : CompactSpace (spEPVI4FJJ265O) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factF2BCYRGBHY5T Shared01.factM6I5SVIYE4CE («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factNRKHSDNJXG3T : CountablyCompactSpace (spEPVI4FJJ265O) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRL2Z4GLIPFLY Shared01.factJNUMWS4ACYTZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factHGUI63MSUK65 : ¬(TopologyByExample.AnticompactSpace (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOWOE3XQ2IAJK («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factPV6X2TSMO65J : ¬(LocallyCompactSpace (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact7NBQNLABMIR2 : ¬(TopologyByExample.CoherentSpace (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factZ3BDYGRMY2NI : ¬(SequentialSpace (spEPVI4FJJ265O)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factLQ6ETCQSXOF3 : ¬(FrechetUrysohnSpace (spEPVI4FJJ265O)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factXFEVBXTBYCBL : ¬(FirstCountableTopology (spEPVI4FJJ265O)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact6QODCQWHJLJH : ¬(TopologyByExample.SequentiallyDiscreteSpace (spEPVI4FJJ265O)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHFP3JZQ3GJ4B («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factZTQJTYQRGPMM : TopologyByExample.CountablyTightSpace (spEPVI4FJJ265O) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYOASZGDLHPCT Shared01.factVM3IHNA7RER4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact722ESA2ZWMBJ : T1Space (spICMICNHHZDMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAYXJTH4IA6D4 Shared01.factFQRKGSYNHZJO («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factRBMWB6J2F3GJ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spICMICNHHZDMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factCFMAVPBDS3B5 : ¬(TopologyByExample.KCSpace (spICMICNHHZDMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factTD4STSBADPSB : ¬(TopologyByExample.KCSquare (spICMICNHHZDMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXLV7FB4ZMA2F : ¬(T2Space (spICMICNHHZDMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDFE2R2GXSTQ4 : CompactSpace (spICMICNHHZDMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF2BCYRGBHY5T Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factA2A2DTDXIHMU : CountablyCompactSpace (spICMICNHHZDMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRL2Z4GLIPFLY Shared01.factUNHH6USWRCSQ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factFCDXFVSXYXOK : ¬(TopologyByExample.AnticompactSpace (spICMICNHHZDMU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factCGF2VPUAA4C2 : ¬(LocallyCompactSpace (spICMICNHHZDMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factRFOHISSAMIYB : ¬(TopologyByExample.CoherentSpace (spICMICNHHZDMU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factH2VA64FFQUQC : SequentialSpace (spICMICNHHZDMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3YFKN7UNXUZF Shared01.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDN6F2SUPL2LT : FrechetUrysohnSpace (spICMICNHHZDMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQHV3JTA7YOXH Shared01.fact2F43EBUMJVVB («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMKDUS6QKYMON : ¬(FirstCountableTopology (spICMICNHHZDMU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factPBGJ2K746TTZ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spICMICNHHZDMU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factC2L5VHP5LH33 : TopologyByExample.CountablyTightSpace (spICMICNHHZDMU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYOASZGDLHPCT Shared01.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2Y726P2DAOQN : T1Space (spHQZ5DPMU75A6) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
private theorem factCJ2KSDL267NJ : TopologyByExample.AnticompactSpace (spHQZ5DPMU75A6) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
private theorem factSQJKRCMURPL7 : TopologyByExample.KCSpace (spHQZ5DPMU75A6) :=
  propLogicB6XQEAJICZUX _ _ _ factCJ2KSDL267NJ fact2Y726P2DAOQN (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (spHQZ5DPMU75A6)))
private theorem factK6NWNEHPQQQY : TopologyByExample.UniqueSequentialLimitsSpace (spHQZ5DPMU75A6) :=
  propLogic2ONNXVYZFURY _ _ factSQJKRCMURPL7 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (spHQZ5DPMU75A6)))
private theorem factBPBKCLDMXING : TopologyByExample.KCSquare (spHQZ5DPMU75A6) :=
  propLogicILAKSUV5ZV37 _ _ _ fact2Y726P2DAOQN factCJ2KSDL267NJ (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (spHQZ5DPMU75A6)))
private theorem factSRC25KM2WOTK : ¬(TopologyByExample.ClosedRetracts (spHQZ5DPMU75A6)) := TopologyByExample.UltrafilterTopology.not_closedRetracts
private theorem factLHA2MBEIYFTI : ¬(T2Space (spHQZ5DPMU75A6)) :=
  propLogicBTI3WTX5LYSO _ _ factSRC25KM2WOTK (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (spHQZ5DPMU75A6)))
private theorem factWAKDRGDH3LX6 : ¬(WeaklyLocallyCompactSpace (spHQZ5DPMU75A6)) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
private theorem factTFKTKAGTJFRE : ¬(CompactSpace (spHQZ5DPMU75A6)) :=
  propLogicHSOW4744KAQM _ _ factWAKDRGDH3LX6 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (spHQZ5DPMU75A6)))
private theorem factWA3DVWK7R46Y : Countable (spHQZ5DPMU75A6) := inferInstance
private theorem fact5AHUYPOB5GDI : LindelofSpace (spHQZ5DPMU75A6) :=
  propLogic2ONNXVYZFURY _ _ factWA3DVWK7R46Y (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (spHQZ5DPMU75A6)))
private theorem factIEUXUYGQGS7O : ¬(CountablyCompactSpace (spHQZ5DPMU75A6)) :=
  propLogic7P4VMALEVM6E _ _ _ fact5AHUYPOB5GDI factTFKTKAGTJFRE (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (spHQZ5DPMU75A6)))
private theorem factSSMC3IDQHYXB : ¬(LocallyCompactSpace (spHQZ5DPMU75A6)) :=
  propLogicHSOW4744KAQM _ _ factWAKDRGDH3LX6 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (spHQZ5DPMU75A6)))
private theorem fact6F5VDUTSQTOG : TopologyByExample.CoherentSpace (spHQZ5DPMU75A6) :=
  propLogic2ONNXVYZFURY _ _ factCJ2KSDL267NJ (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (spHQZ5DPMU75A6)))
private theorem factBAD5PRSVZHWW : TopologyByExample.SequentiallyDiscreteSpace (spHQZ5DPMU75A6) :=
  propLogicB6XQEAJICZUX _ _ _ factCJ2KSDL267NJ fact2Y726P2DAOQN (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (spHQZ5DPMU75A6)))
private theorem fact4VAROYV3DAA4 : ¬(DiscreteTopology (spHQZ5DPMU75A6)) :=
  propLogicHSOW4744KAQM _ _ factWAKDRGDH3LX6 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (spHQZ5DPMU75A6)))
private theorem factVNYYN6UG2NXT : ¬(SequentialSpace (spHQZ5DPMU75A6)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBAD5PRSVZHWW fact4VAROYV3DAA4 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (spHQZ5DPMU75A6)))
private theorem factCMWXDFZ3N6AG : ¬(FrechetUrysohnSpace (spHQZ5DPMU75A6)) :=
  propLogic7P4VMALEVM6E _ _ _ factBAD5PRSVZHWW fact4VAROYV3DAA4 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (spHQZ5DPMU75A6)))
private theorem factL62A5E6VSABL : ¬(TopologyByExample.CountablePiCharacter (spHQZ5DPMU75A6)) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.free_piCharacter))
private theorem factTWDGKMLI7HJG : ¬(FirstCountableTopology (spHQZ5DPMU75A6)) :=
  propLogicBTI3WTX5LYSO _ _ factL62A5E6VSABL (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (spHQZ5DPMU75A6)))
private theorem factOE33SVRFDBQK : TopologyByExample.HereditarilySeparableSpace (spHQZ5DPMU75A6) :=
  propLogic2ONNXVYZFURY _ _ factWA3DVWK7R46Y (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (spHQZ5DPMU75A6)))
private theorem factH3UKT65DGZIB : TopologyByExample.CountablyTightSpace (spHQZ5DPMU75A6) :=
  propLogicOVQ5B3QYRHE2 _ _ factOE33SVRFDBQK (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (spHQZ5DPMU75A6)))
private theorem factFEDJ3AUGZU7A : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPYMMTAOSJD4X : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h275 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h274 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) factFEDJ3AUGZU7A h275
    exact h274
private theorem factGCEMSM67NJ3Q : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factPYMMTAOSJD4X (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factYEPFAUMJXVMC : TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factPYMMTAOSJD4X (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factBDES4MFSS46I : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic2ONNXVYZFURY _ _ factYEPFAUMJXVMC (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factQNQ72XRK3VRC : TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factPYMMTAOSJD4X (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factDX4ZITPYDVYV : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem factSBTSMYN7HFZ4 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factDX4ZITPYDVYV (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact3IR6LPZRSCBK : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem factORI54HR7FCY4 : ¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic7P4VMALEVM6E _ _ _ fact3IR6LPZRSCBK factSBTSMYN7HFZ4 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factIEFWY3URGBT3 : TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
private theorem fact4NVRIJNJDC6M : ¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factDX4ZITPYDVYV (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factFVIDHFQ5TCH5 : TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic2ONNXVYZFURY _ _ factIEFWY3URGBT3 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factYVO6QS3OZE2X : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic5WFBFOOQH3TN _ _ factIEFWY3URGBT3 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factROG765LQUN3K : ¬(AlexandrovDiscrete TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicHSOW4744KAQM _ _ fact4NVRIJNJDC6M (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factGHBSBIY77R22 : ¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicLMUS7MKDKOR4 _ _ _ factYVO6QS3OZE2X factROG765LQUN3K (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem factLKY4IC7MMYAW : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factGHBSBIY77R22 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact3ZIGNEWQJ2LS : TopologyByExample.PSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.pSpace
private theorem fact6WZSMD3ZKTPV : ¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3ZIGNEWQJ2LS fact4NVRIJNJDC6M (fun _ _ ↦ «conditional_rule.first-countable-p-space-implies-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factR4ALYU5ZCTNT : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicB6XQEAJICZUX _ _ _ factIEFWY3URGBT3 factGCEMSM67NJ3Q (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEWALXOWHFFJQ : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h305 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.LexicographicIntegerOmegaOne)
    have h304 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.LexicographicIntegerOmegaOne := propLogicOVQ5B3QYRHE2 (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.LexicographicIntegerOmegaOne) (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) factFEDJ3AUGZU7A h305
    exact h304
private theorem factHFFSEQ5BJSAW : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicNDFIW4KYMVYV _ _ _ factEWALXOWHFFJQ fact6WZSMD3ZKTPV (fun _ _ ↦ «conditional_rule.go-space-countable-tightness-implies-first-countable» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factDFBC6VVNNVOY : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
private theorem factY6J4IOC6DBAT : TopologyByExample.UniqueSequentialLimitsSpace (spD2RF22KCW3X2) :=
  propLogicDA662PRTXB2T _ _ factDFBC6VVNNVOY («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenLongRay)))
private theorem factDKR2ACZWJNJ2 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem factMYOXJE346TKI : TopologyByExample.KCSpace (spD2RF22KCW3X2) :=
  propLogic5Y3DNIZ7PJOH _ _ _ _ _ _ _ _ _ _ Shared01.factHRVL7DIBQ5TE factDKR2ACZWJNJ2 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem factSSSCJYWGMKME : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem factCPTUS6S7DHNH : T2Space (spD2RF22KCW3X2) :=
  propLogicEKXBWKHCEO2D _ _ _ Shared01.factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem factVQPGCVYLRCRH : TopologyByExample.KCSquare (spD2RF22KCW3X2) :=
  propLogicOVQ5B3QYRHE2 _ _ factCPTUS6S7DHNH (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (spD2RF22KCW3X2)))
private theorem factOUEST6CZUD25 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogicVXPYTCAQVOBL _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.fact5IWEQYX7BZJ7 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
private theorem factIVLTXHFEXM4G : T1Space Bool :=
  propLogic2ONNXVYZFURY _ _ factOUEST6CZUD25 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
private theorem factDUGMDW3KW3FB : TopologyByExample.AnticompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Bool)))
private theorem factKICY2AEOL2ST : TopologyByExample.CoherentSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDUGMDW3KW3FB (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (Bool)))
private theorem fact5HGB5JK5XPOU : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
private theorem factZ3ROQCLJ63DT : TotallyDisconnectedSpace Bool :=
  propLogicDPJCKFJ5PK3S _ _ _ _ Shared01.factDQORMFDCDOSA Shared01.factUALHLJXZ5F6V fact5HGB5JK5XPOU (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
private theorem factAKIVYKL2WKRC : TopologyByExample.UniqueSequentialLimitsSpace Bool :=
  propLogicVXPYTCAQVOBL _ _ _ factKICY2AEOL2ST factZ3ROQCLJ63DT (fun _ _ ↦ «conditional_rule.coherent-totally-disconnected-implies-unique-sequential-limits» (X := (Bool)))
private theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
private theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
private theorem factO3KBIPE6VF4B : TopologyByExample.KCSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factLKYBW25C66W2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
private theorem factUBZGWSIFJYQS : TopologyByExample.KCSquare Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factLKYBW25C66W2 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Bool)))
private theorem fact56TOTORODCPZ : TopologyByExample.SequentiallyDiscreteSpace Bool :=
  propLogicB6XQEAJICZUX _ _ _ factDUGMDW3KW3FB factIVLTXHFEXM4G (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (Bool)))
-- 000000001100000: sum(odd-even, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factJNDVGA5VH7CX, factUIF7NTBFY4BG, fact2BZYX7W4QYGZ, factJDO4QVLF4GQO, fact2VN54CWJGRVP, fact235W2U2AORSB, fact7O3TWDGVNH3W, fact56HDBYXZ7B2C, factLBPKOKEKX57I, fact2XUPBOFY2JRA, factN6CVQJVHZZCI, fact7SOJGQVZ2ECQ, factYGFXGYQ3IDTN, fact524QFAEYU4O4, factD4H3BL4QBWYY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (768 : Nat).testBit i.val) :=
  Core.mk_realises 768 (dec_false factJNDVGA5VH7CX) (dec_false factUIF7NTBFY4BG) (dec_false fact2BZYX7W4QYGZ) (dec_false factJDO4QVLF4GQO) (dec_false fact2VN54CWJGRVP) (dec_false fact235W2U2AORSB) (dec_false fact7O3TWDGVNH3W) (dec_false fact56HDBYXZ7B2C) (dec_true factLBPKOKEKX57I) (dec_true fact2XUPBOFY2JRA) (dec_false factN6CVQJVHZZCI) (dec_false fact7SOJGQVZ2ECQ) (dec_false factYGFXGYQ3IDTN) (dec_false fact524QFAEYU4O4) (dec_false factD4H3BL4QBWYY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (768 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises15⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 768 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factJNDVGA5VH7CX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factUIF7NTBFY4BG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2BZYX7W4QYGZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factJDO4QVLF4GQO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact2VN54CWJGRVP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact235W2U2AORSB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact7O3TWDGVNH3W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact56HDBYXZ7B2C)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factLBPKOKEKX57I)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact2XUPBOFY2JRA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factN6CVQJVHZZCI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact7SOJGQVZ2ECQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factYGFXGYQ3IDTN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact524QFAEYU4O4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factD4H3BL4QBWYY))
-- 000001101000000: sum(long-circle, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨factYDUSHZ5A2JOQ, factZFGMJ2MZUE5E, factWMWKA4FSFTR7, factUZVKHA5IDIAA, factYVUZ5VSBAAGJ, fact23KQ66X33KRN, factJKYD6MCPQXXX, factVZYCOOL5DZQ6, factH74HFV2LSSCM, fact6LP4WLYRAZUD, factTBJHJVCVBPHE, factNB6NUBVQ4WM2, factFM43YIJAPKFK, factOX2HJ4CXVLOO, fact4YNKNYQWKVBP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (352 : Nat).testBit i.val) :=
  Core.mk_realises 352 (dec_false factYDUSHZ5A2JOQ) (dec_false factZFGMJ2MZUE5E) (dec_false factWMWKA4FSFTR7) (dec_false factUZVKHA5IDIAA) (dec_false factYVUZ5VSBAAGJ) (dec_true fact23KQ66X33KRN) (dec_true factJKYD6MCPQXXX) (dec_false factVZYCOOL5DZQ6) (dec_true factH74HFV2LSSCM) (dec_false fact6LP4WLYRAZUD) (dec_false factTBJHJVCVBPHE) (dec_false factNB6NUBVQ4WM2) (dec_false factFM43YIJAPKFK) (dec_false factOX2HJ4CXVLOO) (dec_false fact4YNKNYQWKVBP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (352 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises55⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 352 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factYDUSHZ5A2JOQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factZFGMJ2MZUE5E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factWMWKA4FSFTR7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factUZVKHA5IDIAA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factYVUZ5VSBAAGJ)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact23KQ66X33KRN)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factJKYD6MCPQXXX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factVZYCOOL5DZQ6)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factH74HFV2LSSCM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact6LP4WLYRAZUD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factTBJHJVCVBPHE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factNB6NUBVQ4WM2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factFM43YIJAPKFK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOX2HJ4CXVLOO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact4YNKNYQWKVBP))
-- 000001101011001: sum(fort-two-to-c, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factY6U5U57OIK2O, factKW6ILFX7NK5W, factI2HU7VRRDJ2A, factO7L55NLPDEOZ, factAGLRRDFOBV4T, factEJVZRO5O2MNU, factALHFSY6VIZHK, fact3LU5A4SQGV5L, factANHB3HTGJ2TV, factCMHG5UTUH27X, factXKJQHHLO6UY6, factZQFT44P7IFAA, fact55UJ5GBVCDBE, factQH3JIWKGCRZ4, factHQKSDBC2YPBA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19808 : Nat).testBit i.val) :=
  Core.mk_realises 19808 (dec_false factY6U5U57OIK2O) (dec_false factKW6ILFX7NK5W) (dec_false factI2HU7VRRDJ2A) (dec_false factO7L55NLPDEOZ) (dec_false factAGLRRDFOBV4T) (dec_true factEJVZRO5O2MNU) (dec_true factALHFSY6VIZHK) (dec_false fact3LU5A4SQGV5L) (dec_true factANHB3HTGJ2TV) (dec_false factCMHG5UTUH27X) (dec_true factXKJQHHLO6UY6) (dec_true factZQFT44P7IFAA) (dec_false fact55UJ5GBVCDBE) (dec_false factQH3JIWKGCRZ4) (dec_true factHQKSDBC2YPBA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19808 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises58⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19808 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factY6U5U57OIK2O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factKW6ILFX7NK5W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factI2HU7VRRDJ2A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factO7L55NLPDEOZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factAGLRRDFOBV4T)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factEJVZRO5O2MNU)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factALHFSY6VIZHK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact3LU5A4SQGV5L)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factANHB3HTGJ2TV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factCMHG5UTUH27X)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factXKJQHHLO6UY6)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factZQFT44P7IFAA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact55UJ5GBVCDBE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factQH3JIWKGCRZ4)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factHQKSDBC2YPBA))
-- 000001101011101: poset-two-zeros
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(T1Space TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros)) ∧ (¬(T2Space TopologyByExample.PosetTwoZeros)) ∧ (CompactSpace TopologyByExample.PosetTwoZeros) ∧ (CountablyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros)) ∧ (LocallyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros)) ∧ (SequentialSpace TopologyByExample.PosetTwoZeros) ∧ (FrechetUrysohnSpace TopologyByExample.PosetTwoZeros) ∧ (FirstCountableTopology TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros) := ⟨Shared01.factMB3WB5KQLTY5, Shared01.factOEUR6C4ODNLZ, Shared01.factG5IHLEE3MM67, Shared01.factTR74UBOZDQAB, Shared01.factVW6BVQPANVWH, Shared01.factENO5UV6IIRBU, Shared01.factLZ4QVRZFXXHZ, Shared01.fact3K2VOVEFKPXC, Shared01.fact7WYZTZZPIAH3, Shared01.factPE7SUTDVBPIZ, Shared01.fact5AAX7NDZRMMR, Shared01.fact6GYLFOLZOLHY, Shared01.factDSXGKAI6K7DA, Shared01.factIISUDW4G635Y, Shared01.factRC7ERQAHPBDI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (TopologyByExample.PosetTwoZeros) = (fun i ↦ (23904 : Nat).testBit i.val) :=
  Core.mk_realises 23904 (dec_false Shared01.factMB3WB5KQLTY5) (dec_false Shared01.factOEUR6C4ODNLZ) (dec_false Shared01.factG5IHLEE3MM67) (dec_false Shared01.factTR74UBOZDQAB) (dec_false Shared01.factVW6BVQPANVWH) (dec_true Shared01.factENO5UV6IIRBU) (dec_true Shared01.factLZ4QVRZFXXHZ) (dec_false Shared01.fact3K2VOVEFKPXC) (dec_true Shared01.fact7WYZTZZPIAH3) (dec_false Shared01.factPE7SUTDVBPIZ) (dec_true Shared01.fact5AAX7NDZRMMR) (dec_true Shared01.fact6GYLFOLZOLHY) (dec_true Shared01.factDSXGKAI6K7DA) (dec_false Shared01.factIISUDW4G635Y) (dec_true Shared01.factRC7ERQAHPBDI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23904 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.PosetTwoZeros), inferInstance, realises59⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.PosetTwoZeros)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.PosetTwoZeros), inferInstance, ?_⟩
    exact Core.mk_realises 23904 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared01.factMB3WB5KQLTY5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.factOEUR6C4ODNLZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.factG5IHLEE3MM67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factTR74UBOZDQAB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factVW6BVQPANVWH)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factENO5UV6IIRBU)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factLZ4QVRZFXXHZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact3K2VOVEFKPXC)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact7WYZTZZPIAH3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared01.factPE7SUTDVBPIZ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact5AAX7NDZRMMR)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact6GYLFOLZOLHY)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.factDSXGKAI6K7DA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.factIISUDW4G635Y)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factRC7ERQAHPBDI))
-- 000001101100000: sum(either-or, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factBHHBPLPGZ6N7, factKJPFIVXZ3EGI, factWGHKRKI5KOKF, factVNLLO6TMTU5P, fact7COZILE5UWE5, factQET4S4JVHQ7B, fact43CEP72GYZ6D, factJCRR3RVT63G6, factZF54NZ4MTMXN, factGOARY7JIPXBG, factN6TUUXJMVJFK, factOBOIE5E7NCP2, factF3CIPSRT5PW5, factP7ICX5QLG5GW, factD2HFVDBNRUU2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (864 : Nat).testBit i.val) :=
  Core.mk_realises 864 (dec_false factBHHBPLPGZ6N7) (dec_false factKJPFIVXZ3EGI) (dec_false factWGHKRKI5KOKF) (dec_false factVNLLO6TMTU5P) (dec_false fact7COZILE5UWE5) (dec_true factQET4S4JVHQ7B) (dec_true fact43CEP72GYZ6D) (dec_false factJCRR3RVT63G6) (dec_true factZF54NZ4MTMXN) (dec_true factGOARY7JIPXBG) (dec_false factN6TUUXJMVJFK) (dec_false factOBOIE5E7NCP2) (dec_false factF3CIPSRT5PW5) (dec_false factP7ICX5QLG5GW) (dec_false factD2HFVDBNRUU2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (864 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises60⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 864 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factBHHBPLPGZ6N7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factKJPFIVXZ3EGI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factWGHKRKI5KOKF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factVNLLO6TMTU5P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7COZILE5UWE5)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factQET4S4JVHQ7B)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact43CEP72GYZ6D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factJCRR3RVT63G6)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factZF54NZ4MTMXN)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factGOARY7JIPXBG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factN6TUUXJMVJFK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factOBOIE5E7NCP2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factF3CIPSRT5PW5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factP7ICX5QLG5GW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factD2HFVDBNRUU2))
-- 000001101100001: sum(either-or, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨factUPNRLZHQMUT4, factNL3MHAV6DKQC, factYNGZUWOJ7C3A, factMPWBT3N7HEGO, fact2DJDJ6ZR24NE, factC4OG5Y5WG45V, factZATB7L2ULURF, factAKMHAYSEQNAK, factIF4HSOTGDDGW, factNHVRAO2MUI2R, factZDCCZGD5GXCU, factTKXW7ETNH3ZJ, factSYWAKXZTK5TY, factEDM73DB5LFJG, factFETDYYDB6F65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (17248 : Nat).testBit i.val) :=
  Core.mk_realises 17248 (dec_false factUPNRLZHQMUT4) (dec_false factNL3MHAV6DKQC) (dec_false factYNGZUWOJ7C3A) (dec_false factMPWBT3N7HEGO) (dec_false fact2DJDJ6ZR24NE) (dec_true factC4OG5Y5WG45V) (dec_true factZATB7L2ULURF) (dec_false factAKMHAYSEQNAK) (dec_true factIF4HSOTGDDGW) (dec_true factNHVRAO2MUI2R) (dec_false factZDCCZGD5GXCU) (dec_false factTKXW7ETNH3ZJ) (dec_false factSYWAKXZTK5TY) (dec_false factEDM73DB5LFJG) (dec_true factFETDYYDB6F65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17248 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises61⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17248 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factUPNRLZHQMUT4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factNL3MHAV6DKQC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factYNGZUWOJ7C3A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factMPWBT3N7HEGO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact2DJDJ6ZR24NE)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factC4OG5Y5WG45V)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factZATB7L2ULURF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factAKMHAYSEQNAK)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factIF4HSOTGDDGW)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factNHVRAO2MUI2R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factZDCCZGD5GXCU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTKXW7ETNH3ZJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factSYWAKXZTK5TY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factEDM73DB5LFJG)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factFETDYYDB6F65))
-- 100001100000000: sum(multi-fan, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (T1Space ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factLES6KYYGXLCG, factR4OIV33L7SRC, factNP65EEKDJPEM, factH5IVW2VSJ6VU, factV4NPO7TYDI5O, fact3OTXUCHZCYUX, factI34YPEADK576, factH7JA3YD26XJG, factLDARLHEXMN3A, factIPQ2QAFSB4DW, factLNTI22S43PVL, factJGBMARLV6DSI, factBSHMNQOJBCOK, factKU5FZY6TSBJU, fact6DCKQERI4DPN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (97 : Nat).testBit i.val) :=
  Core.mk_realises 97 (dec_true factLES6KYYGXLCG) (dec_false factR4OIV33L7SRC) (dec_false factNP65EEKDJPEM) (dec_false factH5IVW2VSJ6VU) (dec_false factV4NPO7TYDI5O) (dec_true fact3OTXUCHZCYUX) (dec_true factI34YPEADK576) (dec_false factH7JA3YD26XJG) (dec_false factLDARLHEXMN3A) (dec_false factIPQ2QAFSB4DW) (dec_false factLNTI22S43PVL) (dec_false factJGBMARLV6DSI) (dec_false factBSHMNQOJBCOK) (dec_false factKU5FZY6TSBJU) (dec_false fact6DCKQERI4DPN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (97 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises106⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 97 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factLES6KYYGXLCG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factR4OIV33L7SRC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factNP65EEKDJPEM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factH5IVW2VSJ6VU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factV4NPO7TYDI5O)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact3OTXUCHZCYUX)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factI34YPEADK576)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factH7JA3YD26XJG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factLDARLHEXMN3A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factIPQ2QAFSB4DW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factLNTI22S43PVL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factJGBMARLV6DSI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factBSHMNQOJBCOK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factKU5FZY6TSBJU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact6DCKQERI4DPN))
-- 100001100000001: sum(multi-fan, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨factRMOI2CXHWQHZ, fact7V2BPR7MOQ3X, fact7MBCH64LFWTP, factUXKNCE4TC3XZ, factBQDSCTZPIYX5, factDEYAPZVJ4QXL, factNRKHSDNJXG3T, factHGUI63MSUK65, factPV6X2TSMO65J, fact7NBQNLABMIR2, factZ3BDYGRMY2NI, factLQ6ETCQSXOF3, factXFEVBXTBYCBL, fact6QODCQWHJLJH, factZTQJTYQRGPMM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (16481 : Nat).testBit i.val) :=
  Core.mk_realises 16481 (dec_true factRMOI2CXHWQHZ) (dec_false fact7V2BPR7MOQ3X) (dec_false fact7MBCH64LFWTP) (dec_false factUXKNCE4TC3XZ) (dec_false factBQDSCTZPIYX5) (dec_true factDEYAPZVJ4QXL) (dec_true factNRKHSDNJXG3T) (dec_false factHGUI63MSUK65) (dec_false factPV6X2TSMO65J) (dec_false fact7NBQNLABMIR2) (dec_false factZ3BDYGRMY2NI) (dec_false factLQ6ETCQSXOF3) (dec_false factXFEVBXTBYCBL) (dec_false fact6QODCQWHJLJH) (dec_true factZTQJTYQRGPMM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16481 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises107⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16481 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factRMOI2CXHWQHZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact7V2BPR7MOQ3X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact7MBCH64LFWTP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factUXKNCE4TC3XZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factBQDSCTZPIYX5)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factDEYAPZVJ4QXL)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factNRKHSDNJXG3T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factHGUI63MSUK65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factPV6X2TSMO65J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact7NBQNLABMIR2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factZ3BDYGRMY2NI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factLQ6ETCQSXOF3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factXFEVBXTBYCBL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact6QODCQWHJLJH)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factZTQJTYQRGPMM))
-- 100001100011001: sum(multi-fan, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact722ESA2ZWMBJ, factRBMWB6J2F3GJ, factCFMAVPBDS3B5, factTD4STSBADPSB, factXLV7FB4ZMA2F, factDFE2R2GXSTQ4, factA2A2DTDXIHMU, factFCDXFVSXYXOK, factCGF2VPUAA4C2, factRFOHISSAMIYB, factH2VA64FFQUQC, factDN6F2SUPL2LT, factMKDUS6QKYMON, factPBGJ2K746TTZ, factC2L5VHP5LH33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (19553 : Nat).testBit i.val) :=
  Core.mk_realises 19553 (dec_true fact722ESA2ZWMBJ) (dec_false factRBMWB6J2F3GJ) (dec_false factCFMAVPBDS3B5) (dec_false factTD4STSBADPSB) (dec_false factXLV7FB4ZMA2F) (dec_true factDFE2R2GXSTQ4) (dec_true factA2A2DTDXIHMU) (dec_false factFCDXFVSXYXOK) (dec_false factCGF2VPUAA4C2) (dec_false factRFOHISSAMIYB) (dec_true factH2VA64FFQUQC) (dec_true factDN6F2SUPL2LT) (dec_false factMKDUS6QKYMON) (dec_false factPBGJ2K746TTZ) (dec_true factC2L5VHP5LH33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19553 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises109⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 19553 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact722ESA2ZWMBJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factRBMWB6J2F3GJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factCFMAVPBDS3B5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factTD4STSBADPSB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factXLV7FB4ZMA2F)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factDFE2R2GXSTQ4)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factA2A2DTDXIHMU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factFCDXFVSXYXOK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factCGF2VPUAA4C2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factRFOHISSAMIYB)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factH2VA64FFQUQC)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factDN6F2SUPL2LT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factMKDUS6QKYMON)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factPBGJ2K746TTZ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factC2L5VHP5LH33))
-- 111100010100011: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSquare (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := ⟨fact2Y726P2DAOQN, factK6NWNEHPQQQY, factSQJKRCMURPL7, factBPBKCLDMXING, factLHA2MBEIYFTI, factTFKTKAGTJFRE, factIEUXUYGQGS7O, factCJ2KSDL267NJ, factSSMC3IDQHYXB, fact6F5VDUTSQTOG, factVNYYN6UG2NXT, factCMWXDFZ3N6AG, factTWDGKMLI7HJG, factBAD5PRSVZHWW, factH3UKT65DGZIB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (25231 : Nat).testBit i.val) :=
  Core.mk_realises 25231 (dec_true fact2Y726P2DAOQN) (dec_true factK6NWNEHPQQQY) (dec_true factSQJKRCMURPL7) (dec_true factBPBKCLDMXING) (dec_false factLHA2MBEIYFTI) (dec_false factTFKTKAGTJFRE) (dec_false factIEUXUYGQGS7O) (dec_true factCJ2KSDL267NJ) (dec_false factSSMC3IDQHYXB) (dec_true fact6F5VDUTSQTOG) (dec_false factVNYYN6UG2NXT) (dec_false factCMWXDFZ3N6AG) (dec_false factTWDGKMLI7HJG) (dec_true factBAD5PRSVZHWW) (dec_true factH3UKT65DGZIB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25231 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, realises177⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 25231 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2Y726P2DAOQN)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factK6NWNEHPQQQY)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factSQJKRCMURPL7)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factBPBKCLDMXING)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factLHA2MBEIYFTI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factTFKTKAGTJFRE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factIEUXUYGQGS7O)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factCJ2KSDL267NJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factSSMC3IDQHYXB)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact6F5VDUTSQTOG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factVNYYN6UG2NXT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factCMWXDFZ3N6AG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factTWDGKMLI7HJG)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factBAD5PRSVZHWW)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factH3UKT65DGZIB))
-- 111110010100010: lexicographic-integer-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (T1Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne) ∧ (T2Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne)) := ⟨factGCEMSM67NJ3Q, factBDES4MFSS46I, factYEPFAUMJXVMC, factQNQ72XRK3VRC, factPYMMTAOSJD4X, factSBTSMYN7HFZ4, factORI54HR7FCY4, factIEFWY3URGBT3, fact4NVRIJNJDC6M, factFVIDHFQ5TCH5, factGHBSBIY77R22, factLKY4IC7MMYAW, fact6WZSMD3ZKTPV, factR4ALYU5ZCTNT, factHFFSEQ5BJSAW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow (TopologyByExample.LexicographicIntegerOmegaOne) = (fun i ↦ (8863 : Nat).testBit i.val) :=
  Core.mk_realises 8863 (dec_true factGCEMSM67NJ3Q) (dec_true factBDES4MFSS46I) (dec_true factYEPFAUMJXVMC) (dec_true factQNQ72XRK3VRC) (dec_true factPYMMTAOSJD4X) (dec_false factSBTSMYN7HFZ4) (dec_false factORI54HR7FCY4) (dec_true factIEFWY3URGBT3) (dec_false fact4NVRIJNJDC6M) (dec_true factFVIDHFQ5TCH5) (dec_false factGHBSBIY77R22) (dec_false factLKY4IC7MMYAW) (dec_false fact6WZSMD3ZKTPV) (dec_true factR4ALYU5ZCTNT) (dec_false factHFFSEQ5BJSAW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, realises196⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 8863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factGCEMSM67NJ3Q)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factBDES4MFSS46I)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factYEPFAUMJXVMC)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factQNQ72XRK3VRC)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factPYMMTAOSJD4X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factSBTSMYN7HFZ4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factORI54HR7FCY4)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factIEFWY3URGBT3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4NVRIJNJDC6M)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factFVIDHFQ5TCH5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factGHBSBIY77R22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factLKY4IC7MMYAW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact6WZSMD3ZKTPV)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factR4ALYU5ZCTNT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factHFFSEQ5BJSAW))
-- 111111101100000: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSquare (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) := ⟨Shared01.factD64NVSAAUUNU, factY6J4IOC6DBAT, factMYOXJE346TKI, factVQPGCVYLRCRH, factCPTUS6S7DHNH, Shared01.fact7YDBE7P2X2UL, Shared01.factNBFTPUHCT7ZT, Shared01.factLOYU2WM7R5RR, Shared01.factHLU6RL7CL7DB, Shared01.factIYMLB3YAZGSF, Shared01.factE763N4FKNJ4K, Shared01.factPKUXGHPLNBNU, Shared01.factNHUPBJ6KSZDK, Shared01.factQ7GP24CUQXQL, Shared01.factU3GB6ULNG6PR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (895 : Nat).testBit i.val) :=
  Core.mk_realises 895 (dec_true Shared01.factD64NVSAAUUNU) (dec_true factY6J4IOC6DBAT) (dec_true factMYOXJE346TKI) (dec_true factVQPGCVYLRCRH) (dec_true factCPTUS6S7DHNH) (dec_true Shared01.fact7YDBE7P2X2UL) (dec_true Shared01.factNBFTPUHCT7ZT) (dec_false Shared01.factLOYU2WM7R5RR) (dec_true Shared01.factHLU6RL7CL7DB) (dec_true Shared01.factIYMLB3YAZGSF) (dec_false Shared01.factE763N4FKNJ4K) (dec_false Shared01.factPKUXGHPLNBNU) (dec_false Shared01.factNHUPBJ6KSZDK) (dec_false Shared01.factQ7GP24CUQXQL) (dec_false Shared01.factU3GB6ULNG6PR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (895 : Nat).testBit i.val) := by
  first
  | exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, realises212⟩
  | let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.OpenLongRay)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (OnePoint TopologyByExample.OpenLongRay), inferInstance, ?_⟩
    exact Core.mk_realises 895 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factD64NVSAAUUNU)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factY6J4IOC6DBAT)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factMYOXJE346TKI)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factVQPGCVYLRCRH)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factCPTUS6S7DHNH)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact7YDBE7P2X2UL)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factNBFTPUHCT7ZT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factLOYU2WM7R5RR)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factHLU6RL7CL7DB)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factIYMLB3YAZGSF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.factE763N4FKNJ4K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.factPKUXGHPLNBNU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factNHUPBJ6KSZDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.factQ7GP24CUQXQL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.factU3GB6ULNG6PR))
-- 111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (T1Space Bool) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (TopologyByExample.KCSquare Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (CountablyCompactSpace Bool) ∧ (TopologyByExample.AnticompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (SequentialSpace Bool) ∧ (FrechetUrysohnSpace Bool) ∧ (FirstCountableTopology Bool) ∧ (TopologyByExample.SequentiallyDiscreteSpace Bool) ∧ (TopologyByExample.CountablyTightSpace Bool) := ⟨factIVLTXHFEXM4G, factAKIVYKL2WKRC, factO3KBIPE6VF4B, factUBZGWSIFJYQS, factLKYBW25C66W2, Shared01.factDQORMFDCDOSA, Shared01.fact4DDW7XSJ2FJN, factDUGMDW3KW3FB, Shared01.factVMBVCLNHS643, factKICY2AEOL2ST, Shared01.factAOF6QT7SNXS6, Shared01.factRV5FZAXZ52YJ, Shared01.factFTT4A2X52POO, fact56TOTORODCPZ, Shared01.factV5B3WBALOVH7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow (Bool) = (fun i ↦ (32767 : Nat).testBit i.val) :=
  Core.mk_realises 32767 (dec_true factIVLTXHFEXM4G) (dec_true factAKIVYKL2WKRC) (dec_true factO3KBIPE6VF4B) (dec_true factUBZGWSIFJYQS) (dec_true factLKYBW25C66W2) (dec_true Shared01.factDQORMFDCDOSA) (dec_true Shared01.fact4DDW7XSJ2FJN) (dec_true factDUGMDW3KW3FB) (dec_true Shared01.factVMBVCLNHS643) (dec_true factKICY2AEOL2ST) (dec_true Shared01.factAOF6QT7SNXS6) (dec_true Shared01.factRV5FZAXZ52YJ) (dec_true Shared01.factFTT4A2X52POO) (dec_true fact56TOTORODCPZ) (dec_true Shared01.factV5B3WBALOVH7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (32767 : Nat).testBit i.val) := by
  first
  | exact ⟨(Bool), inferInstance, realises217⟩
  | let smallEquiv := (equivShrink.{0} (Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Bool), inferInstance, ?_⟩
    exact Core.mk_realises 32767 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factIVLTXHFEXM4G)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factAKIVYKL2WKRC)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factO3KBIPE6VF4B)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factUBZGWSIFJYQS)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factLKYBW25C66W2)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factDQORMFDCDOSA)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact4DDW7XSJ2FJN)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr factDUGMDW3KW3FB)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factVMBVCLNHS643)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factKICY2AEOL2ST)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factAOF6QT7SNXS6)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factRV5FZAXZ52YJ)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.factFTT4A2X52POO)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact56TOTORODCPZ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factV5B3WBALOVH7))
end TopologyByExample.Slices.WeakSeparation.Witnesses
