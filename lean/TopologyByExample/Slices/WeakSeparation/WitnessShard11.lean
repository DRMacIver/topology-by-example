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
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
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
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.SequentialFan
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
import TopologyByExample.Theorems.MediumCluster10MainClosures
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev spYMPVSE77IVML := (TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev spDB3UQXW5RHV7 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev spDOKD7GMZRKWW := (TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev spJLPYH22VX5LO := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))
private noncomputable abbrev spDGAWPFOATSCT := (TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))
private noncomputable abbrev spID773QXZVR63 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev spG36KKUCDOH6A := (TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spLVUJPKLWCW7R := (TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev spXEID2KXMGJ6S := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev spTI2ZWJ6UW6UD := (TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spNBJOCY2GUEI3 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)
private theorem fact7FOUISHV5DPV : ¬(T1Space (spXEID2KXMGJ6S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZMDAKJ2SFR7 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factNKTPJTDB3M7R : ¬(T1Space (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7FOUISHV5DPV («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factPX6QMXIZDMEM : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.MediumCluster10.noetherianMAD_not_uniqueSequentialLimitsSpace
private theorem fact6PYXZF25ZFOF : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact7WKEQH5BIECL : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6PYXZF25ZFOF («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factAMFDDCFIPYOW : ¬(TopologyByExample.KCSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factPX6QMXIZDMEM (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factEZMU5P3V43WL : ¬(TopologyByExample.KCSpace (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact6QAPAZVMX7XK : ¬(TopologyByExample.KCSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factEZMU5P3V43WL («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factGO4G7K2WB5OE : ¬(TopologyByExample.KCSquare TopologyByExample.NoetherianMAD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factAMFDDCFIPYOW (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factQXEJFFUDH722 : ¬(TopologyByExample.KCSquare (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact7O3P7H7JLEV6 : ¬(TopologyByExample.KCSquare (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factQXEJFFUDH722 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factFSMVANKBUM3U : ¬(T2Space TopologyByExample.NoetherianMAD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factAMFDDCFIPYOW (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factOQDGXJSJ4BSJ : ¬(T2Space (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factRLFOLWTKW4PN : ¬(T2Space (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factOQDGXJSJ4BSJ («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem fact5TLSE6SJT5FN : ¬(CompactSpace (spXEID2KXMGJ6S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUMWJP3BC2PW6 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factAO7OTWOC7ZFI : ¬(CompactSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5TLSE6SJT5FN («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factF63NZN6KQBPX : ¬(CountablyCompactSpace (spXEID2KXMGJ6S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGL4EX5AGHYFY («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factYIKLTI74BCLQ : ¬(CountablyCompactSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factF63NZN6KQBPX («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factIXJ4MNC62Q3Z : ¬(TopologyByExample.AnticompactSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.fact6Z42ATX3NRRR factAMFDDCFIPYOW (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factSAGA62PFWOS2 : ¬(TopologyByExample.AnticompactSpace (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ factIXJ4MNC62Q3Z («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factNLFXG65FSBMN : ¬(TopologyByExample.AnticompactSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factSAGA62PFWOS2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factJMABTMUF7FX4 : LocallyCompactSpace (spXEID2KXMGJ6S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD7Y4STOSGZM5 Shared01.factVBDBNNSAJO4U («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factUBBODOJGIBPG : LocallyCompactSpace (spDGAWPFOATSCT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHN4NQ6N4QCF factJMABTMUF7FX4 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factCV7GLU3JTPRP : ¬(TopologyByExample.CoherentSpace (spDGAWPFOATSCT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factEYGP2RDUJLAD : ¬(SequentialSpace (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factJFTBHAGKGME4 : ¬(SequentialSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factEYGP2RDUJLAD («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem fact2FYPJC7GOHOD : ¬(FrechetUrysohnSpace (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factETPMLMA4C3JW : ¬(FrechetUrysohnSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ fact2FYPJC7GOHOD («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factZA2XLIB73GSW : ¬(FirstCountableTopology (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factJ2ZBUMLIJAPS : ¬(FirstCountableTopology (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factZA2XLIB73GSW («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factEN3ONB5FERMI : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factPX6QMXIZDMEM (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factUFN6P6UDRRIS : ¬(TopologyByExample.SequentiallyDiscreteSpace (spXEID2KXMGJ6S)) :=
  propLogicEORSNBC7IGRK _ _ _ factEN3ONB5FERMI («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factIX2NMSPZS3YQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (spDGAWPFOATSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ factUFN6P6UDRRIS («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem factZLFDZPIFF62Y : TopologyByExample.CountablyTightSpace (spXEID2KXMGJ6S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS74JABCRE3RR Shared01.factVM3IHNA7RER4 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factT4P4XTUWZSUU : TopologyByExample.CountablyTightSpace (spDGAWPFOATSCT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4S7L3SVLW4L3 factZLFDZPIFF62Y («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (spXEID2KXMGJ6S)))
private theorem fact3GCAHFTTAYTE : TopologyByExample.CoherentSpace (spXEID2KXMGJ6S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGMATBEDAX3GM Shared01.fact23B6WOW5W3JH («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factCZVTZJXF7WGI : ¬(T1Space (spYMPVSE77IVML)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factWZ53MWNUXZSQ («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factDW7QDQYZOGYX : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factTINZ6LLNEMII : ¬(TopologyByExample.KCSpace (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factLJFI4T4TQHSO : ¬(TopologyByExample.KCSquare (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factBN6SMMMMDC52 : ¬(T2Space (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factWH3BTMPVKNY4 : ¬(CompactSpace (spYMPVSE77IVML)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factLWZQLGOHYUFS («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factKO4FMOTMDMI4 : CountablyCompactSpace (spYMPVSE77IVML) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factJNUMWS4ACYTZ Shared01.factZUXQMYIA7EDK («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factU4XDZU3R3MVC : ¬(TopologyByExample.AnticompactSpace (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factIXJ4MNC62Q3Z («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact7EGKDVMIMSHZ : LocallyCompactSpace (spYMPVSE77IVML) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factVBDBNNSAJO4U Shared01.factRVQ4HQIU3CWW («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factTR4M2IIPSRNI : ¬(TopologyByExample.CoherentSpace (spYMPVSE77IVML)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact4QIEXKODIWHE («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact2WXEY737222C : ¬(SequentialSpace (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factR2WNIOWNFENW : ¬(FrechetUrysohnSpace (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factFLEMEGISZZXP : ¬(FirstCountableTopology (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factRX6EJIFMCZHL : ¬(TopologyByExample.SequentiallyDiscreteSpace (spYMPVSE77IVML)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factEN3ONB5FERMI («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factJCSREYR47YWW : TopologyByExample.CountablyTightSpace (spYMPVSE77IVML) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factVM3IHNA7RER4 Shared01.factR5D4CXZP3HJK («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact4A7533KHJCWD : ¬(T1Space (spDB3UQXW5RHV7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWZ53MWNUXZSQ («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factQAEILEI5FB4X : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spDB3UQXW5RHV7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSC3JAXL6DBWS («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factEJQIBYJJQLRC : ¬(TopologyByExample.KCSpace (spDB3UQXW5RHV7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3GBZ62KDRX3P («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factITV7M74SK7IJ : ¬(TopologyByExample.KCSquare (spDB3UQXW5RHV7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVI3BIUCNNBX3 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factEAMFF7WQYDZZ : ¬(T2Space (spDB3UQXW5RHV7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factG2U632ZDFXMF («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factUOGBBVKCWZCD : ¬(CompactSpace (spDB3UQXW5RHV7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLWZQLGOHYUFS («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factIFQGJSVPHYK6 : CountablyCompactSpace (spDB3UQXW5RHV7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUNHH6USWRCSQ Shared01.factZUXQMYIA7EDK («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factUCY7OHOENDLV : ¬(TopologyByExample.AnticompactSpace (spDB3UQXW5RHV7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factKBJ7BCTIBXGP : LocallyCompactSpace (spDB3UQXW5RHV7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATETZAZUYSY6 Shared01.factRVQ4HQIU3CWW («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factWKCRUG4QQGG7 : ¬(TopologyByExample.CoherentSpace (spDB3UQXW5RHV7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4QIEXKODIWHE («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factITEPFIOU3ISD : SequentialSpace (spDB3UQXW5RHV7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDCC4QNC222MC Shared01.fact66VIUS5OAGHO («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factABUWCORU3CRT : FrechetUrysohnSpace (spDB3UQXW5RHV7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2F43EBUMJVVB Shared01.factT6PYBNIZBI72 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factR3AIPWXBKDUZ : ¬(FirstCountableTopology (spDB3UQXW5RHV7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factUMO76AL2XAXB : ¬(TopologyByExample.SequentiallyDiscreteSpace (spDB3UQXW5RHV7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factIW2XITBLOIV4 : TopologyByExample.CountablyTightSpace (spDB3UQXW5RHV7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factB5EROFDRKRVN Shared01.factR5D4CXZP3HJK («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem factMY64DMXNZTZ2 : ¬(T1Space (spDOKD7GMZRKWW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDO5G524BZ4VD («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factGAUZJKIZASJF : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factVO3ZHQUF4SNU : ¬(TopologyByExample.KCSpace (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factUZH6IVKT5SY4 : ¬(TopologyByExample.KCSquare (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factEK3GDS3OATOC : ¬(T2Space (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factXTQNOZOAO3HN : ¬(CompactSpace (spDOKD7GMZRKWW)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7DEGA3BRQ3NN («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factM4PDCEHM3K2J : CountablyCompactSpace (spDOKD7GMZRKWW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJNUMWS4ACYTZ Shared01.factRSHESHJG2S35 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factSIPDNKFHF52A : ¬(TopologyByExample.AnticompactSpace (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIXJ4MNC62Q3Z («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact63CPVL3LIGBK : LocallyCompactSpace (spDOKD7GMZRKWW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVBDBNNSAJO4U Shared01.fact3MYQSE7MGCP2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact7ELNQCTLGDKU : TopologyByExample.CoherentSpace (spDOKD7GMZRKWW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact23B6WOW5W3JH Shared01.factU3NLG4FL45GI («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact5JKSQR6XSQ4Y : ¬(SequentialSpace (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factVSBYDC5EYB32 : ¬(FrechetUrysohnSpace (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factBWFDFV2RPQMA : ¬(FirstCountableTopology (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact5W4OWW7YEMLT : ¬(TopologyByExample.SequentiallyDiscreteSpace (spDOKD7GMZRKWW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEN3ONB5FERMI («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factOQZ2FSJ6ENOF : TopologyByExample.CountablyTightSpace (spDOKD7GMZRKWW) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVM3IHNA7RER4 Shared01.factOQB4GJUDLABA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem factH2VBEZSP3XTJ : ¬(T1Space (spG36KKUCDOH6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factBFJZMQQCAM6U : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6TO6KX7WKS6O : ¬(TopologyByExample.KCSpace (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factYIO3VB6KLKP6 : ¬(TopologyByExample.KCSquare (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact7CE6W7LKN4AF : ¬(T2Space (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factLQ3YY64KALNU : CompactSpace (spG36KKUCDOH6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factM6I5SVIYE4CE Shared01.factENO5UV6IIRBU («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHMSU4FHDXQYF : CountablyCompactSpace (spG36KKUCDOH6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJNUMWS4ACYTZ Shared01.factLZ4QVRZFXXHZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factR2GUADLQM3TL : ¬(TopologyByExample.AnticompactSpace (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factIXJ4MNC62Q3Z («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factGMPDLQBAZTDM : LocallyCompactSpace (spG36KKUCDOH6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVBDBNNSAJO4U Shared01.fact7WYZTZZPIAH3 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factKVZUX5S2GTA4 : ¬(TopologyByExample.CoherentSpace (spG36KKUCDOH6A)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6WEYZ33TCISG : ¬(SequentialSpace (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factZ3VZQHQCBGJ2 : ¬(FrechetUrysohnSpace (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factMCLR65TFSSXJ : ¬(FirstCountableTopology (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact55DLFPSYJB3L : ¬(TopologyByExample.SequentiallyDiscreteSpace (spG36KKUCDOH6A)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEN3ONB5FERMI («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factM2LBCFEUNOFT : TopologyByExample.CountablyTightSpace (spG36KKUCDOH6A) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVM3IHNA7RER4 Shared01.factRC7ERQAHPBDI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2GW7HIASMBKW : T1Space (spNBJOCY2GUEI3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factU54EA26I3X4O Shared01.factAYXJTH4IA6D4 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factIPBQWXEF56KW : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spNBJOCY2GUEI3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUO5JGNIRVP74 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factYKGBMHP7AULE : ¬(TopologyByExample.KCSpace (spNBJOCY2GUEI3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGXM6VI47M3TB («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact6EWLNKU4KN2I : ¬(TopologyByExample.KCSquare (spNBJOCY2GUEI3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHCRUBPPGOAH5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factFBYTP3WVCTD4 : ¬(T2Space (spNBJOCY2GUEI3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZJBGAOZGXVTN («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factV57TURLC4Z3Y : ¬(CompactSpace (spNBJOCY2GUEI3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact3CH5OP6JEVUO : CountablyCompactSpace (spNBJOCY2GUEI3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factV57I7D3BVCGR Shared01.factRL2Z4GLIPFLY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact2SNWWG2PGIIC : ¬(TopologyByExample.AnticompactSpace (spNBJOCY2GUEI3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAIFIQNAC3BXP («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factKYP52LQXWZS3 : ¬(LocallyCompactSpace (spNBJOCY2GUEI3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQZVQ47GSFBXK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factRE6SUE3VQ4L6 : ¬(TopologyByExample.CoherentSpace (spNBJOCY2GUEI3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXAM3DCKAGOBR («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factV57H2UO2X26U : SequentialSpace (spNBJOCY2GUEI3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYFQYRULYNLNE Shared01.fact3YFKN7UNXUZF («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factO6TZQ73PPOLC : FrechetUrysohnSpace (spNBJOCY2GUEI3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOFX6BM46PN5P Shared01.factQHV3JTA7YOXH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factE7SHYZB6IDOL : FirstCountableTopology (spNBJOCY2GUEI3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2ML4HJ65INST Shared01.factI4E6IIJ7ZKE5 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factJQHJXPZTZOCE : ¬(TopologyByExample.SequentiallyDiscreteSpace (spNBJOCY2GUEI3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factXH453XYMMPRM : TopologyByExample.CountablyTightSpace (spNBJOCY2GUEI3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFUCKOBNC3I65 Shared01.factYOASZGDLHPCT («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem factNSNXJMQ6MUSZ : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factU54EA26I3X4O Shared01.fact6Z42ATX3NRRR («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factMAFMT4CFN2PL : T1Space (spJLPYH22VX5LO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact7Q57PEG23H5F factNSNXJMQ6MUSZ («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factAOUUX7DIGSAA : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factXSNXI7X6P2HW : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factAOUUX7DIGSAA («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factCSGGHPHVXITQ : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factPJ5L3KCFPSQ7 : ¬(TopologyByExample.KCSpace (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factCSGGHPHVXITQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact77SC7BTMRDL6 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factWL5N5BUHGMZT : ¬(TopologyByExample.KCSquare (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact77SC7BTMRDL6 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factOKWUST2BMSWA : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factZA3ERS2SJBQJ : ¬(T2Space (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factOKWUST2BMSWA («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factSQPHAIVWHL5G : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factY2QT5SVWO3C7 : ¬(CompactSpace (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factSQPHAIVWHL5G («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factA2XG2EAHEBPA : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factV57I7D3BVCGR Shared01.factJNUMWS4ACYTZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factHIOZ2CRLYF5W : CountablyCompactSpace (spJLPYH22VX5LO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factWDB7CVTS5JNY factA2XG2EAHEBPA («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact2L7DF56I7CRW : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAIFIQNAC3BXP («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factSR56CVCGYPVU : ¬(TopologyByExample.AnticompactSpace (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact2L7DF56I7CRW («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factFI4U7NKN2CSJ : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAMM3WOYIQXUO Shared01.factVBDBNNSAJO4U («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factMEMC5ZTC5NCA : LocallyCompactSpace (spJLPYH22VX5LO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factGHN4NQ6N4QCF factFI4U7NKN2CSJ («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factMI3QX6V5C5HZ : ¬(TopologyByExample.CoherentSpace (spJLPYH22VX5LO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factBE2ZBOXA3MBF : ¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact3GOSAPBGB24U : ¬(SequentialSpace (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factBE2ZBOXA3MBF («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factQSSVYSBR3QHX : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factULSVXISHS73Z : ¬(FrechetUrysohnSpace (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factQSSVYSBR3QHX («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factHVGQMTHMS65Z : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factFDECTHAIXOAY : ¬(FirstCountableTopology (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factHVGQMTHMS65Z («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factHIK34UXA3WPA : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIREOCIXPX6NF («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factSQFEPDF5DCGO : ¬(TopologyByExample.SequentiallyDiscreteSpace (spJLPYH22VX5LO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factHIK34UXA3WPA («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact2IKDB2BFIDKS : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFUCKOBNC3I65 Shared01.factVM3IHNA7RER4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factGHKOPGTYTLBL : TopologyByExample.CountablyTightSpace (spJLPYH22VX5LO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact4S7L3SVLW4L3 fact2IKDB2BFIDKS («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem factSM3U24MNIIIP : T1Space (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factU54EA26I3X4O Shared01.factFQRKGSYNHZJO («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factEMJIGNLBBL33 : T1Space (spID773QXZVR63) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact7Q57PEG23H5F factSM3U24MNIIIP («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factBKKYJHPOBC4A : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spID773QXZVR63)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factKC6URO7TTYPP («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factTZXAZET2TIAT : ¬(TopologyByExample.KCSpace (spID773QXZVR63)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factJFVA2AC2SABG : ¬(TopologyByExample.KCSquare (spID773QXZVR63)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factAD2KJKMTTW7M («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factD2VBXUUVAJPW : ¬(T2Space (spID773QXZVR63)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact6SWG2XJ63KZB («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factIMQU7ANIE3LU : ¬(CompactSpace (spTI2ZWJ6UW6UD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJZCX3EA6GWHF : ¬(CompactSpace (spID773QXZVR63)) :=
  propLogicAHF5TYLWUN4T _ _ _ factIMQU7ANIE3LU («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factECS7YPWBHB3Y : CountablyCompactSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factV57I7D3BVCGR Shared01.factUNHH6USWRCSQ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5BPBYNTYMPXN : CountablyCompactSpace (spID773QXZVR63) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factWDB7CVTS5JNY factECS7YPWBHB3Y («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factMAMIMJ6ZJPXS : ¬(TopologyByExample.AnticompactSpace (spTI2ZWJ6UW6UD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZQANQICIIMAJ : ¬(TopologyByExample.AnticompactSpace (spID773QXZVR63)) :=
  propLogicAHF5TYLWUN4T _ _ _ factMAMIMJ6ZJPXS («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factMQS3QYHZUNKB : LocallyCompactSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAMM3WOYIQXUO Shared01.factATETZAZUYSY6 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDHB3G7JVAEDZ : LocallyCompactSpace (spID773QXZVR63) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factGHN4NQ6N4QCF factMQS3QYHZUNKB («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factC7CZULOFQELL : ¬(TopologyByExample.CoherentSpace (spID773QXZVR63)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem fact4TXMKH4FEIJA : SequentialSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYFQYRULYNLNE Shared01.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factOJWEQFZCKJI5 : SequentialSpace (spID773QXZVR63) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact3HTB7IGT3E5M fact4TXMKH4FEIJA («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factS7DCEHPY7JSV : FrechetUrysohnSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOFX6BM46PN5P Shared01.fact2F43EBUMJVVB («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factV4QE6NP5NPOG : FrechetUrysohnSpace (spID773QXZVR63) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factPNHK3FYS57ZE factS7DCEHPY7JSV («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem fact25WPUIE5PSIC : ¬(FirstCountableTopology (spTI2ZWJ6UW6UD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3BCVIURXACJR : ¬(FirstCountableTopology (spID773QXZVR63)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact25WPUIE5PSIC («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factQYZCC5LLB36U : ¬(TopologyByExample.SequentiallyDiscreteSpace (spTI2ZWJ6UW6UD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMHVDY7PTZJIA : ¬(TopologyByExample.SequentiallyDiscreteSpace (spID773QXZVR63)) :=
  propLogicAHF5TYLWUN4T _ _ _ factQYZCC5LLB36U («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem fact4B5NI4IWM5JX : TopologyByExample.CountablyTightSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFUCKOBNC3I65 Shared01.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2RA3AFWC2CXW : TopologyByExample.CountablyTightSpace (spID773QXZVR63) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact4S7L3SVLW4L3 fact4B5NI4IWM5JX («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (spTI2ZWJ6UW6UD)))
private theorem factYIEBVC7KXJCZ : T1Space (spLVUJPKLWCW7R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7Q57PEG23H5F Shared01.fact6Z42ATX3NRRR («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact2E7A2IUYXRE4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factMAKUMDXTEFLL : ¬(TopologyByExample.KCSpace (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factX33NV4V5OGJT : ¬(TopologyByExample.KCSquare (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factAACJLNV2JV22 : ¬(T2Space (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factA7QM5H7A6NV2 : CompactSpace (spLVUJPKLWCW7R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUF4TNMEGZRYT Shared01.factM6I5SVIYE4CE («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factNNI3PNW7MZQB : CountablyCompactSpace (spLVUJPKLWCW7R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWDB7CVTS5JNY Shared01.factJNUMWS4ACYTZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factMQIUVJNJJPCP : ¬(TopologyByExample.AnticompactSpace (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ factIXJ4MNC62Q3Z («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factQDB2LUPMOCA5 : LocallyCompactSpace (spLVUJPKLWCW7R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factVBDBNNSAJO4U («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factE5LSVNGDRN4X : ¬(TopologyByExample.CoherentSpace (spLVUJPKLWCW7R)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVQ5GIDJ6W5ZE («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factUSLPNIQQJ2I2 : ¬(SequentialSpace (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factY3G27MXI5OMG : ¬(FrechetUrysohnSpace (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factFYRATGE34X2F : ¬(FirstCountableTopology (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact7IYONTTSYQM2 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spLVUJPKLWCW7R)) :=
  propLogicEORSNBC7IGRK _ _ _ factEN3ONB5FERMI («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factGGKWS5QWJ3EA : TopologyByExample.CountablyTightSpace (spLVUJPKLWCW7R) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4S7L3SVLW4L3 Shared01.factVM3IHNA7RER4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factMF6EQCEUB3QW : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem factH2LNTTYFUR5P : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factMF6EQCEUB3QW (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact3IX6WUVIN7O3 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factH2LNTTYFUR5P (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem factHMLZTZY5GFCQ : R0Space TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact3IX6WUVIN7O3 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem factE6GN5GQETROK : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem factBEOICNMQFU6I : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact3XCXCCKWKDTF : T0Space TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factBEOICNMQFU6I (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem factNVZP3ZB6GH7B : T1Space TopologyByExample.SequentialFan :=
  propLogicVXPYTCAQVOBL _ _ _ factHMLZTZY5GFCQ fact3XCXCCKWKDTF (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem factYOTXNGBWS3DH : CompletelyNormalSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.SequentialFan)))
private theorem factKDCRV3TUHVF6 : TopologyByExample.CoherentSpace TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factYOTXNGBWS3DH (fun _ ↦ «conditional_rule.completely-normal-implies-coherent» (X := (TopologyByExample.SequentialFan)))
private theorem factZLO4HKBOPLB2 : TotallySeparatedSpace TopologyByExample.SequentialFan :=
  propLogicILAKSUV5ZV37 _ _ _ factMF6EQCEUB3QW fact3XCXCCKWKDTF (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SequentialFan)))
private theorem factSVVDGMGQAJTY : TotallyDisconnectedSpace TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factZLO4HKBOPLB2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SequentialFan)))
private theorem factTHUO7WDFF7MC : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SequentialFan :=
  propLogicVXPYTCAQVOBL _ _ _ factKDCRV3TUHVF6 factSVVDGMGQAJTY (fun _ _ ↦ «conditional_rule.coherent-totally-disconnected-implies-unique-sequential-limits» (X := (TopologyByExample.SequentialFan)))
private theorem factWBCLIFD4FE5X : T25Space TopologyByExample.SequentialFan :=
  propLogicIRMZMUXRMMDI _ _ _ fact3XCXCCKWKDTF fact3IX6WUVIN7O3 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem factUP4V4GCCRDL3 : T2Space TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factWBCLIFD4FE5X (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem factQZM47CB6CK7Z : TopologyByExample.KCSpace TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factUP4V4GCCRDL3 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.SequentialFan)))
private theorem factMDBAUXIFVAOK : TopologyByExample.KCSquare TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factUP4V4GCCRDL3 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.SequentialFan)))
private theorem factAUKOIR2JRCIU : Countable TopologyByExample.SequentialFan := inferInstance
private theorem factPPGAQVVLF7OB : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factAUKOIR2JRCIU (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem factW2IDBT7DEVDX : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogicILAKSUV5ZV37 _ _ _ fact3IX6WUVIN7O3 factPPGAQVVLF7OB (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem factJCWRB6YLN6OK : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem factPRNSELYFIYEP : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factW2IDBT7DEVDX factJCWRB6YLN6OK (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem factUBBNF2VH2MDH : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogicHSOW4744KAQM _ _ factPRNSELYFIYEP (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact25UNDKMIT3NF : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem factU6R3Z2XHIKCE : SequentialSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ fact25UNDKMIT3NF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SequentialFan)))
private theorem factJ5GDXNAKCCFM : ¬(AlexandrovDiscrete TopologyByExample.SequentialFan) :=
  propLogicHSOW4744KAQM _ _ factJCWRB6YLN6OK (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact7PBI5GGMXFDW : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SequentialFan :=
  propLogicX473YDSLEZCU _ _ _ factU6R3Z2XHIKCE factJ5GDXNAKCCFM (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.SequentialFan)) (h2 := h2))
private theorem factVTCYIE4QOWC5 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.SequentialFan) :=
  propLogic2LID34P6SCUI _ _ fact7PBI5GGMXFDW (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.SequentialFan)))
private theorem factFIX3RFSFMTHW : TopologyByExample.DoorSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-door» (X := (TopologyByExample.SequentialFan)))
private theorem fact3UGRX3NPBY7Z : TopologyByExample.WellFilteredSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factFIX3RFSFMTHW (fun _ ↦ «conditional_rule.door-implies-well-filtered» (X := (TopologyByExample.SequentialFan)))
private theorem factSYMHWZRBI6QK : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogicJ54KLJ3CLPXU _ _ _ _ factAUKOIR2JRCIU fact3UGRX3NPBY7Z factJCWRB6YLN6OK (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem factXYJF4BDGUGK2 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic5WFBFOOQH3TN _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem factFRIHUPFCH5AV : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SequentialFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact25UNDKMIT3NF factXYJF4BDGUGK2 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact7KX2BUDAKSXQ : TopologyByExample.CountablyTightSpace TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factU6R3Z2XHIKCE (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SequentialFan)))
private theorem factKQHSMP6C33RD : TopologyByExample.UniqueSequentialLimitsSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSPENSDOJV2B5 Shared01.factMJG6TEXBS6CD («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factIRPDFJLD5CDS : TopologyByExample.KCSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6L4W33OSCQNR Shared01.factABUYPPR4VQML («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factWWKEK45U7CZX : TopologyByExample.KCSquare (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUWCMYJVNFZRN Shared01.fact6W7KAJ5CYZNV («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factGM3FAG5SWOTZ : T2Space (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJ2FL5GYVFVZF Shared01.factCYRCHJDVSCFT («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7WTINF6LIY2P : TopologyByExample.CoherentSpace (spTI2ZWJ6UW6UD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYEZA6BJT2KIO Shared01.factRUUOG2ZQSKRU («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
-- 000000001000001: sum(telophase, sum(odd-even, noetherian-mad))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) := ⟨factNKTPJTDB3M7R, fact7WKEQH5BIECL, fact6QAPAZVMX7XK, fact7O3P7H7JLEV6, factRLFOLWTKW4PN, factAO7OTWOC7ZFI, factYIKLTI74BCLQ, factNLFXG65FSBMN, factUBBODOJGIBPG, factCV7GLU3JTPRP, factJFTBHAGKGME4, factETPMLMA4C3JW, factJ2ZBUMLIJAPS, factIX2NMSPZS3YQ, factT4P4XTUWZSUU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) = (fun i ↦ (16640 : Nat).testBit i.val) :=
  Core.mk_realises 16640 (dec_false factNKTPJTDB3M7R) (dec_false fact7WKEQH5BIECL) (dec_false fact6QAPAZVMX7XK) (dec_false fact7O3P7H7JLEV6) (dec_false factRLFOLWTKW4PN) (dec_false factAO7OTWOC7ZFI) (dec_false factYIKLTI74BCLQ) (dec_false factNLFXG65FSBMN) (dec_true factUBBODOJGIBPG) (dec_false factCV7GLU3JTPRP) (dec_false factJFTBHAGKGME4) (dec_false factETPMLMA4C3JW) (dec_false factJ2ZBUMLIJAPS) (dec_false factIX2NMSPZS3YQ) (dec_true factT4P4XTUWZSUU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16640 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, realises11⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 16640 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factNKTPJTDB3M7R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact7WKEQH5BIECL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact6QAPAZVMX7XK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7O3P7H7JLEV6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factRLFOLWTKW4PN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factAO7OTWOC7ZFI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factYIKLTI74BCLQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factNLFXG65FSBMN)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factUBBODOJGIBPG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factCV7GLU3JTPRP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factJFTBHAGKGME4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factETPMLMA4C3JW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJ2ZBUMLIJAPS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factIX2NMSPZS3YQ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factT4P4XTUWZSUU))
-- 000000001100001: sum(odd-even, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨fact7FOUISHV5DPV, fact6PYXZF25ZFOF, factEZMU5P3V43WL, factQXEJFFUDH722, factOQDGXJSJ4BSJ, fact5TLSE6SJT5FN, factF63NZN6KQBPX, factSAGA62PFWOS2, factJMABTMUF7FX4, fact3GCAHFTTAYTE, factEYGP2RDUJLAD, fact2FYPJC7GOHOD, factZA2XLIB73GSW, factUFN6P6UDRRIS, factZLFDZPIFF62Y⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (17152 : Nat).testBit i.val) :=
  Core.mk_realises 17152 (dec_false fact7FOUISHV5DPV) (dec_false fact6PYXZF25ZFOF) (dec_false factEZMU5P3V43WL) (dec_false factQXEJFFUDH722) (dec_false factOQDGXJSJ4BSJ) (dec_false fact5TLSE6SJT5FN) (dec_false factF63NZN6KQBPX) (dec_false factSAGA62PFWOS2) (dec_true factJMABTMUF7FX4) (dec_true fact3GCAHFTTAYTE) (dec_false factEYGP2RDUJLAD) (dec_false fact2FYPJC7GOHOD) (dec_false factZA2XLIB73GSW) (dec_false factUFN6P6UDRRIS) (dec_true factZLFDZPIFF62Y)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17152 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises16⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17152 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact7FOUISHV5DPV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact6PYXZF25ZFOF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factEZMU5P3V43WL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factQXEJFFUDH722)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factOQDGXJSJ4BSJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5TLSE6SJT5FN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factF63NZN6KQBPX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factSAGA62PFWOS2)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factJMABTMUF7FX4)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact3GCAHFTTAYTE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factEYGP2RDUJLAD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact2FYPJC7GOHOD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factZA2XLIB73GSW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factUFN6P6UDRRIS)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factZLFDZPIFF62Y))
-- 000000101000001: sum(noetherian-mad, sum(long-ray, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨factCZVTZJXF7WGI, factDW7QDQYZOGYX, factTINZ6LLNEMII, factLJFI4T4TQHSO, factBN6SMMMMDC52, factWH3BTMPVKNY4, factKO4FMOTMDMI4, factU4XDZU3R3MVC, fact7EGKDVMIMSHZ, factTR4M2IIPSRNI, fact2WXEY737222C, factR2WNIOWNFENW, factFLEMEGISZZXP, factRX6EJIFMCZHL, factJCSREYR47YWW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (16704 : Nat).testBit i.val) :=
  Core.mk_realises 16704 (dec_false factCZVTZJXF7WGI) (dec_false factDW7QDQYZOGYX) (dec_false factTINZ6LLNEMII) (dec_false factLJFI4T4TQHSO) (dec_false factBN6SMMMMDC52) (dec_false factWH3BTMPVKNY4) (dec_true factKO4FMOTMDMI4) (dec_false factU4XDZU3R3MVC) (dec_true fact7EGKDVMIMSHZ) (dec_false factTR4M2IIPSRNI) (dec_false fact2WXEY737222C) (dec_false factR2WNIOWNFENW) (dec_false factFLEMEGISZZXP) (dec_false factRX6EJIFMCZHL) (dec_true factJCSREYR47YWW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16704 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, realises34⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, ?_⟩
    exact Core.mk_realises 16704 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factCZVTZJXF7WGI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factDW7QDQYZOGYX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factTINZ6LLNEMII)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factLJFI4T4TQHSO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factBN6SMMMMDC52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factWH3BTMPVKNY4)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKO4FMOTMDMI4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factU4XDZU3R3MVC)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact7EGKDVMIMSHZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factTR4M2IIPSRNI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact2WXEY737222C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factR2WNIOWNFENW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factFLEMEGISZZXP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factRX6EJIFMCZHL)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factJCSREYR47YWW))
-- 000000101011001: sum(fort-two-to-c, sum(long-ray, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact4A7533KHJCWD, factQAEILEI5FB4X, factEJQIBYJJQLRC, factITV7M74SK7IJ, factEAMFF7WQYDZZ, factUOGBBVKCWZCD, factIFQGJSVPHYK6, factUCY7OHOENDLV, factKBJ7BCTIBXGP, factWKCRUG4QQGG7, factITEPFIOU3ISD, factABUWCORU3CRT, factR3AIPWXBKDUZ, factUMO76AL2XAXB, factIW2XITBLOIV4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (19776 : Nat).testBit i.val) :=
  Core.mk_realises 19776 (dec_false fact4A7533KHJCWD) (dec_false factQAEILEI5FB4X) (dec_false factEJQIBYJJQLRC) (dec_false factITV7M74SK7IJ) (dec_false factEAMFF7WQYDZZ) (dec_false factUOGBBVKCWZCD) (dec_true factIFQGJSVPHYK6) (dec_false factUCY7OHOENDLV) (dec_true factKBJ7BCTIBXGP) (dec_false factWKCRUG4QQGG7) (dec_true factITEPFIOU3ISD) (dec_true factABUWCORU3CRT) (dec_false factR3AIPWXBKDUZ) (dec_false factUMO76AL2XAXB) (dec_true factIW2XITBLOIV4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19776 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, realises36⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, ?_⟩
    exact Core.mk_realises 19776 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact4A7533KHJCWD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factQAEILEI5FB4X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factEJQIBYJJQLRC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factITV7M74SK7IJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factEAMFF7WQYDZZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factUOGBBVKCWZCD)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factIFQGJSVPHYK6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUCY7OHOENDLV)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factKBJ7BCTIBXGP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factWKCRUG4QQGG7)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factITEPFIOU3ISD)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factABUWCORU3CRT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factR3AIPWXBKDUZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factUMO76AL2XAXB)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factIW2XITBLOIV4))
-- 000000101100001: sum(noetherian-mad, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨factMY64DMXNZTZ2, factGAUZJKIZASJF, factVO3ZHQUF4SNU, factUZH6IVKT5SY4, factEK3GDS3OATOC, factXTQNOZOAO3HN, factM4PDCEHM3K2J, factSIPDNKFHF52A, fact63CPVL3LIGBK, fact7ELNQCTLGDKU, fact5JKSQR6XSQ4Y, factVSBYDC5EYB32, factBWFDFV2RPQMA, fact5W4OWW7YEMLT, factOQZ2FSJ6ENOF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (17216 : Nat).testBit i.val) :=
  Core.mk_realises 17216 (dec_false factMY64DMXNZTZ2) (dec_false factGAUZJKIZASJF) (dec_false factVO3ZHQUF4SNU) (dec_false factUZH6IVKT5SY4) (dec_false factEK3GDS3OATOC) (dec_false factXTQNOZOAO3HN) (dec_true factM4PDCEHM3K2J) (dec_false factSIPDNKFHF52A) (dec_true fact63CPVL3LIGBK) (dec_true fact7ELNQCTLGDKU) (dec_false fact5JKSQR6XSQ4Y) (dec_false factVSBYDC5EYB32) (dec_false factBWFDFV2RPQMA) (dec_false fact5W4OWW7YEMLT) (dec_true factOQZ2FSJ6ENOF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17216 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises39⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 17216 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factMY64DMXNZTZ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factGAUZJKIZASJF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factVO3ZHQUF4SNU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factUZH6IVKT5SY4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factEK3GDS3OATOC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factXTQNOZOAO3HN)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factM4PDCEHM3K2J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factSIPDNKFHF52A)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact63CPVL3LIGBK)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact7ELNQCTLGDKU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact5JKSQR6XSQ4Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factVSBYDC5EYB32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factBWFDFV2RPQMA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact5W4OWW7YEMLT)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factOQZ2FSJ6ENOF))
-- 000001101000001: sum(noetherian-mad, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factH2VBEZSP3XTJ, factBFJZMQQCAM6U, fact6TO6KX7WKS6O, factYIO3VB6KLKP6, fact7CE6W7LKN4AF, factLQ3YY64KALNU, factHMSU4FHDXQYF, factR2GUADLQM3TL, factGMPDLQBAZTDM, factKVZUX5S2GTA4, fact6WEYZ33TCISG, factZ3VZQHQCBGJ2, factMCLR65TFSSXJ, fact55DLFPSYJB3L, factM2LBCFEUNOFT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (16736 : Nat).testBit i.val) :=
  Core.mk_realises 16736 (dec_false factH2VBEZSP3XTJ) (dec_false factBFJZMQQCAM6U) (dec_false fact6TO6KX7WKS6O) (dec_false factYIO3VB6KLKP6) (dec_false fact7CE6W7LKN4AF) (dec_true factLQ3YY64KALNU) (dec_true factHMSU4FHDXQYF) (dec_false factR2GUADLQM3TL) (dec_true factGMPDLQBAZTDM) (dec_false factKVZUX5S2GTA4) (dec_false fact6WEYZ33TCISG) (dec_false factZ3VZQHQCBGJ2) (dec_false factMCLR65TFSSXJ) (dec_false fact55DLFPSYJB3L) (dec_true factM2LBCFEUNOFT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16736 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises56⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 16736 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factH2VBEZSP3XTJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factBFJZMQQCAM6U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact6TO6KX7WKS6O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factYIO3VB6KLKP6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7CE6W7LKN4AF)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factLQ3YY64KALNU)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factHMSU4FHDXQYF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factR2GUADLQM3TL)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factGMPDLQBAZTDM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factKVZUX5S2GTA4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact6WEYZ33TCISG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factZ3VZQHQCBGJ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factMCLR65TFSSXJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact55DLFPSYJB3L)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factM2LBCFEUNOFT))
-- 100000100011101: sum(long-ray, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) := ⟨fact2GW7HIASMBKW, factIPBQWXEF56KW, factYKGBMHP7AULE, fact6EWLNKU4KN2I, factFBYTP3WVCTD4, factV57TURLC4Z3Y, fact3CH5OP6JEVUO, fact2SNWWG2PGIIC, factKYP52LQXWZS3, factRE6SUE3VQ4L6, factV57H2UO2X26U, factO6TZQ73PPOLC, factE7SHYZB6IDOL, factJQHJXPZTZOCE, factXH453XYMMPRM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (23617 : Nat).testBit i.val) :=
  Core.mk_realises 23617 (dec_true fact2GW7HIASMBKW) (dec_false factIPBQWXEF56KW) (dec_false factYKGBMHP7AULE) (dec_false fact6EWLNKU4KN2I) (dec_false factFBYTP3WVCTD4) (dec_false factV57TURLC4Z3Y) (dec_true fact3CH5OP6JEVUO) (dec_false fact2SNWWG2PGIIC) (dec_false factKYP52LQXWZS3) (dec_false factRE6SUE3VQ4L6) (dec_true factV57H2UO2X26U) (dec_true factO6TZQ73PPOLC) (dec_true factE7SHYZB6IDOL) (dec_false factJQHJXPZTZOCE) (dec_true factXH453XYMMPRM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23617 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises90⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 23617 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact2GW7HIASMBKW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factIPBQWXEF56KW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factYKGBMHP7AULE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6EWLNKU4KN2I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factFBYTP3WVCTD4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factV57TURLC4Z3Y)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact3CH5OP6JEVUO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact2SNWWG2PGIIC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factKYP52LQXWZS3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factRE6SUE3VQ4L6)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factV57H2UO2X26U)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factO6TZQ73PPOLC)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factE7SHYZB6IDOL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJQHJXPZTZOCE)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factXH453XYMMPRM))
-- 100000101000001: sum(telophase, sum(long-ray, noetherian-mad))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) := ⟨factMAFMT4CFN2PL, factXSNXI7X6P2HW, factPJ5L3KCFPSQ7, factWL5N5BUHGMZT, factZA3ERS2SJBQJ, factY2QT5SVWO3C7, factHIOZ2CRLYF5W, factSR56CVCGYPVU, factMEMC5ZTC5NCA, factMI3QX6V5C5HZ, fact3GOSAPBGB24U, factULSVXISHS73Z, factFDECTHAIXOAY, factSQFEPDF5DCGO, factGHKOPGTYTLBL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) = (fun i ↦ (16705 : Nat).testBit i.val) :=
  Core.mk_realises 16705 (dec_true factMAFMT4CFN2PL) (dec_false factXSNXI7X6P2HW) (dec_false factPJ5L3KCFPSQ7) (dec_false factWL5N5BUHGMZT) (dec_false factZA3ERS2SJBQJ) (dec_false factY2QT5SVWO3C7) (dec_true factHIOZ2CRLYF5W) (dec_false factSR56CVCGYPVU) (dec_true factMEMC5ZTC5NCA) (dec_false factMI3QX6V5C5HZ) (dec_false fact3GOSAPBGB24U) (dec_false factULSVXISHS73Z) (dec_false factFDECTHAIXOAY) (dec_false factSQFEPDF5DCGO) (dec_true factGHKOPGTYTLBL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16705 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, realises97⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 16705 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factMAFMT4CFN2PL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factXSNXI7X6P2HW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factPJ5L3KCFPSQ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factWL5N5BUHGMZT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factZA3ERS2SJBQJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factY2QT5SVWO3C7)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factHIOZ2CRLYF5W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factSR56CVCGYPVU)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factMEMC5ZTC5NCA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factMI3QX6V5C5HZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact3GOSAPBGB24U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factULSVXISHS73Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factFDECTHAIXOAY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factSQFEPDF5DCGO)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factGHKOPGTYTLBL))
-- 100000101011001: sum(telophase, sum(long-ray, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨factEMJIGNLBBL33, factBKKYJHPOBC4A, factTZXAZET2TIAT, factJFVA2AC2SABG, factD2VBXUUVAJPW, factJZCX3EA6GWHF, fact5BPBYNTYMPXN, factZQANQICIIMAJ, factDHB3G7JVAEDZ, factC7CZULOFQELL, factOJWEQFZCKJI5, factV4QE6NP5NPOG, fact3BCVIURXACJR, factMHVDY7PTZJIA, fact2RA3AFWC2CXW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (19777 : Nat).testBit i.val) :=
  Core.mk_realises 19777 (dec_true factEMJIGNLBBL33) (dec_false factBKKYJHPOBC4A) (dec_false factTZXAZET2TIAT) (dec_false factJFVA2AC2SABG) (dec_false factD2VBXUUVAJPW) (dec_false factJZCX3EA6GWHF) (dec_true fact5BPBYNTYMPXN) (dec_false factZQANQICIIMAJ) (dec_true factDHB3G7JVAEDZ) (dec_false factC7CZULOFQELL) (dec_true factOJWEQFZCKJI5) (dec_true factV4QE6NP5NPOG) (dec_false fact3BCVIURXACJR) (dec_false factMHVDY7PTZJIA) (dec_true fact2RA3AFWC2CXW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19777 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))), inferInstance, realises99⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 19777 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factEMJIGNLBBL33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factBKKYJHPOBC4A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factTZXAZET2TIAT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factJFVA2AC2SABG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factD2VBXUUVAJPW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factJZCX3EA6GWHF)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact5BPBYNTYMPXN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factZQANQICIIMAJ)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factDHB3G7JVAEDZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factC7CZULOFQELL)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factOJWEQFZCKJI5)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factV4QE6NP5NPOG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact3BCVIURXACJR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factMHVDY7PTZJIA)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact2RA3AFWC2CXW))
-- 100001101000001: sum(telophase, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨factYIEBVC7KXJCZ, fact2E7A2IUYXRE4, factMAKUMDXTEFLL, factX33NV4V5OGJT, factAACJLNV2JV22, factA7QM5H7A6NV2, factNNI3PNW7MZQB, factMQIUVJNJJPCP, factQDB2LUPMOCA5, factE5LSVNGDRN4X, factUSLPNIQQJ2I2, factY3G27MXI5OMG, factFYRATGE34X2F, fact7IYONTTSYQM2, factGGKWS5QWJ3EA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (16737 : Nat).testBit i.val) :=
  Core.mk_realises 16737 (dec_true factYIEBVC7KXJCZ) (dec_false fact2E7A2IUYXRE4) (dec_false factMAKUMDXTEFLL) (dec_false factX33NV4V5OGJT) (dec_false factAACJLNV2JV22) (dec_true factA7QM5H7A6NV2) (dec_true factNNI3PNW7MZQB) (dec_false factMQIUVJNJJPCP) (dec_true factQDB2LUPMOCA5) (dec_false factE5LSVNGDRN4X) (dec_false factUSLPNIQQJ2I2) (dec_false factY3G27MXI5OMG) (dec_false factFYRATGE34X2F) (dec_false fact7IYONTTSYQM2) (dec_true factGGKWS5QWJ3EA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16737 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises117⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16737 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factYIEBVC7KXJCZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact2E7A2IUYXRE4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factMAKUMDXTEFLL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factX33NV4V5OGJT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factAACJLNV2JV22)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factA7QM5H7A6NV2)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factNNI3PNW7MZQB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factMQIUVJNJJPCP)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factQDB2LUPMOCA5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factE5LSVNGDRN4X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factUSLPNIQQJ2I2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factY3G27MXI5OMG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factFYRATGE34X2F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact7IYONTTSYQM2)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factGGKWS5QWJ3EA))
-- 111110000111001: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (T1Space TopologyByExample.SequentialFan) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SequentialFan) ∧ (TopologyByExample.KCSpace TopologyByExample.SequentialFan) ∧ (TopologyByExample.KCSquare TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(CountablyCompactSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SequentialFan) ∧ (SequentialSpace TopologyByExample.SequentialFan) ∧ (FrechetUrysohnSpace TopologyByExample.SequentialFan) ∧ (¬(FirstCountableTopology TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.SequentialFan) := ⟨factNVZP3ZB6GH7B, factTHUO7WDFF7MC, factQZM47CB6CK7Z, factMDBAUXIFVAOK, factUP4V4GCCRDL3, factUBBNF2VH2MDH, factPRNSELYFIYEP, factVTCYIE4QOWC5, factSYMHWZRBI6QK, factKDCRV3TUHVF6, factU6R3Z2XHIKCE, fact25UNDKMIT3NF, factJCWRB6YLN6OK, factFRIHUPFCH5AV, fact7KX2BUDAKSXQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (19999 : Nat).testBit i.val) :=
  Core.mk_realises 19999 (dec_true factNVZP3ZB6GH7B) (dec_true factTHUO7WDFF7MC) (dec_true factQZM47CB6CK7Z) (dec_true factMDBAUXIFVAOK) (dec_true factUP4V4GCCRDL3) (dec_false factUBBNF2VH2MDH) (dec_false factPRNSELYFIYEP) (dec_false factVTCYIE4QOWC5) (dec_false factSYMHWZRBI6QK) (dec_true factKDCRV3TUHVF6) (dec_true factU6R3Z2XHIKCE) (dec_true fact25UNDKMIT3NF) (dec_false factJCWRB6YLN6OK) (dec_false factFRIHUPFCH5AV) (dec_true fact7KX2BUDAKSXQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19999 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SequentialFan), inferInstance, realises189⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SequentialFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SequentialFan), inferInstance, ?_⟩
    exact Core.mk_realises 19999 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factNVZP3ZB6GH7B)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factTHUO7WDFF7MC)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factQZM47CB6CK7Z)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factMDBAUXIFVAOK)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factUP4V4GCCRDL3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factUBBNF2VH2MDH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factPRNSELYFIYEP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factVTCYIE4QOWC5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factSYMHWZRBI6QK)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factKDCRV3TUHVF6)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factU6R3Z2XHIKCE)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact25UNDKMIT3NF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factJCWRB6YLN6OK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factFRIHUPFCH5AV)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact7KX2BUDAKSXQ))
-- 111110101111001: sum(long-ray, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨factSM3U24MNIIIP, factKQHSMP6C33RD, factIRPDFJLD5CDS, factWWKEK45U7CZX, factGM3FAG5SWOTZ, factIMQU7ANIE3LU, factECS7YPWBHB3Y, factMAMIMJ6ZJPXS, factMQS3QYHZUNKB, fact7WTINF6LIY2P, fact4TXMKH4FEIJA, factS7DCEHPY7JSV, fact25WPUIE5PSIC, factQYZCC5LLB36U, fact4B5NI4IWM5JX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (20319 : Nat).testBit i.val) :=
  Core.mk_realises 20319 (dec_true factSM3U24MNIIIP) (dec_true factKQHSMP6C33RD) (dec_true factIRPDFJLD5CDS) (dec_true factWWKEK45U7CZX) (dec_true factGM3FAG5SWOTZ) (dec_false factIMQU7ANIE3LU) (dec_true factECS7YPWBHB3Y) (dec_false factMAMIMJ6ZJPXS) (dec_true factMQS3QYHZUNKB) (dec_true fact7WTINF6LIY2P) (dec_true fact4TXMKH4FEIJA) (dec_true factS7DCEHPY7JSV) (dec_false fact25WPUIE5PSIC) (dec_false factQYZCC5LLB36U) (dec_true fact4B5NI4IWM5JX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20319 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises208⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 20319 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factSM3U24MNIIIP)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factKQHSMP6C33RD)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factIRPDFJLD5CDS)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factWWKEK45U7CZX)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factGM3FAG5SWOTZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factIMQU7ANIE3LU)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factECS7YPWBHB3Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factMAMIMJ6ZJPXS)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factMQS3QYHZUNKB)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact7WTINF6LIY2P)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact4TXMKH4FEIJA)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factS7DCEHPY7JSV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact25WPUIE5PSIC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factQYZCC5LLB36U)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact4B5NI4IWM5JX))
-- 111111101111001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space)) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) := ⟨Shared01.factFQRKGSYNHZJO, Shared01.factMJG6TEXBS6CD, Shared01.factABUYPPR4VQML, Shared01.fact6W7KAJ5CYZNV, Shared01.factCYRCHJDVSCFT, Shared01.fact4WJLSJXGPYTC, Shared01.factUNHH6USWRCSQ, Shared01.factRZ5MTFH6UWSC, Shared01.factATETZAZUYSY6, Shared01.factRUUOG2ZQSKRU, Shared01.factDCC4QNC222MC, Shared01.fact2F43EBUMJVVB, Shared01.factDTVAOUG7MAUL, Shared01.fact44XH3O3ZOPJ4, Shared01.factB5EROFDRKRVN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (20351 : Nat).testBit i.val) :=
  Core.mk_realises 20351 (dec_true Shared01.factFQRKGSYNHZJO) (dec_true Shared01.factMJG6TEXBS6CD) (dec_true Shared01.factABUYPPR4VQML) (dec_true Shared01.fact6W7KAJ5CYZNV) (dec_true Shared01.factCYRCHJDVSCFT) (dec_true Shared01.fact4WJLSJXGPYTC) (dec_true Shared01.factUNHH6USWRCSQ) (dec_false Shared01.factRZ5MTFH6UWSC) (dec_true Shared01.factATETZAZUYSY6) (dec_true Shared01.factRUUOG2ZQSKRU) (dec_true Shared01.factDCC4QNC222MC) (dec_true Shared01.fact2F43EBUMJVVB) (dec_false Shared01.factDTVAOUG7MAUL) (dec_false Shared01.fact44XH3O3ZOPJ4) (dec_true Shared01.factB5EROFDRKRVN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20351 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, realises215⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FortTwoToC.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FortTwoToC.Space), inferInstance, ?_⟩
    exact Core.mk_realises 20351 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factFQRKGSYNHZJO)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factMJG6TEXBS6CD)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.factABUYPPR4VQML)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.fact6W7KAJ5CYZNV)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.factCYRCHJDVSCFT)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact4WJLSJXGPYTC)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factUNHH6USWRCSQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factRZ5MTFH6UWSC)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factATETZAZUYSY6)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factRUUOG2ZQSKRU)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factDCC4QNC222MC)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact2F43EBUMJVVB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factDTVAOUG7MAUL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact44XH3O3ZOPJ4)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factB5EROFDRKRVN))
end TopologyByExample.Slices.WeakSeparation.Witnesses
