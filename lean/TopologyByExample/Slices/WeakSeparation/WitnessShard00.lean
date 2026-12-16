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
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.StandardOrdinals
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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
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
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryMainClosures
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FamilyMainClosures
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
import TopologyByExample.Theorems.PiBases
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp6XYYIK2NVXAZ := (TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev spW7BLJ72F7ICH := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev spJ62MXHCXSHRM := (TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev spC7XIVB273OJS := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)
private noncomputable abbrev spB2L642WJU5M5 := (TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev spTROOGB4SEY3V := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev spDUUFPACXGQ2U := (CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)
private noncomputable abbrev sp5RZYIJ6BJXSM := (TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spFQQKS4OB4GGL := (ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp2HBE2LTNDPZJ := (ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spHNOZ52KN6JHH := (ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)
private noncomputable abbrev spSJJEFOSMXSQM := (ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev spJT7L57JDYDFU := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private theorem factTZERQLTAPYQ4 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
private theorem factESQ6OKGHXQFP : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogicBTI3WTX5LYSO _ _ factTZERQLTAPYQ4 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factM6BO7ECDMNF6 : ¬(T1Space (spW7BLJ72F7ICH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factESQ6OKGHXQFP («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factO2MN7VIQCGSB : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
private theorem factCCBQSPITB2GL : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
private theorem fact6U6UJZSCOKZC : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ factO2MN7VIQCGSB factCCBQSPITB2GL (fun _ _ ↦ «conditional_rule.countable-unique-sequential-limits-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factJWS3DOUB6BXX : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spW7BLJ72F7ICH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact6U6UJZSCOKZC («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factOKCHTFGORDGN : ¬(TopologyByExample.KCSpace (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4DVLH6QJEOVT : ¬(TopologyByExample.KCSquare (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factDEHJVZ2BBUYU : ¬(T2Space (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factTNA35KU7XCZP : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
private theorem factLZXP6CJ4GSTE : ¬(CompactSpace (spW7BLJ72F7ICH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factTNA35KU7XCZP («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factOO4ZYLV3YPKV : ¬(∀ s : Set TopologyByExample.JohnstoneDcpoSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.johnstoneDcpoSpace_not_limitPointCompact
private theorem factAP47SETHFXWD : ¬(CountablyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogicHSOW4744KAQM _ _ factOO4ZYLV3YPKV (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4VGNBGM4PDDK : ¬(CountablyCompactSpace (spW7BLJ72F7ICH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factAP47SETHFXWD («conditional_rule.sum-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factA2W2KCVLC2NN : ¬(TopologyByExample.AnticompactSpace (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factNX6IYV3S3XOU : ¬(WeaklyLocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpoSpace_not_weaklyLocallyCompactSpace
private theorem factM6H4KXO73YFG : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogicHSOW4744KAQM _ _ factNX6IYV3S3XOU (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factCG27B73YH2DB : ¬(LocallyCompactSpace (spW7BLJ72F7ICH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factM6H4KXO73YFG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factXI5GD3P6ZBGK : ¬(TopologyByExample.CoherentSpace (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact2GSVPAJK3VCS : ¬(SequentialSpace (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factOQEMCUFFWIJ7 : ¬(FrechetUrysohnSpace (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factVRB54PGAQMJI : ¬(FirstCountableTopology (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factIGWMIFTDCVLA : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogicHSOW4744KAQM _ _ fact6U6UJZSCOKZC (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factJ6DCK3LDT6EA : ¬(TopologyByExample.SequentiallyDiscreteSpace (spW7BLJ72F7ICH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIGWMIFTDCVLA («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factZZFHQEUJYIIM : ¬(TopologyByExample.CountablyTightSpace (spW7BLJ72F7ICH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factPRO4QIWUIW3P : TotallySeparatedSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace
private theorem factTZMYJT3NZYIA : T2Space TopologyByExample.DeletedTychonoffPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factPRO4QIWUIW3P (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factA3IBLWLOY5JQ : T1Space TopologyByExample.DeletedTychonoffPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factTZMYJT3NZYIA (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factJEKBCVFZBN4K : T1Space (spC7XIVB273OJS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKHL7KR6KH3NS factA3IBLWLOY5JQ («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factJBJZ2VOZRQFL : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spC7XIVB273OJS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factABWGFMDJQX7F : ¬(TopologyByExample.KCSpace (spC7XIVB273OJS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact55AREGFJMBL3 : ¬(TopologyByExample.KCSquare (spC7XIVB273OJS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factRM2LESQN7XWS : ¬(T2Space (spC7XIVB273OJS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factHFHNLA63D3AA : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace
private theorem factQGNUL4MHNJB3 : ¬(CountablyCompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogicHSOW4744KAQM _ _ factHFHNLA63D3AA (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact735VOXRO6PZG : ¬(CompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogicHSOW4744KAQM _ _ factQGNUL4MHNJB3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factDOY6XWPDAUYU : ¬(CompactSpace (spC7XIVB273OJS)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact735VOXRO6PZG («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factXP666R2O5XKN : ¬(CountablyCompactSpace (spC7XIVB273OJS)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQGNUL4MHNJB3 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factRU5HOHPYR2YX : ¬(TopologyByExample.AnticompactSpace (spC7XIVB273OJS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact2GZMEULCMWV4 : ¬(LocallyCompactSpace (spC7XIVB273OJS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factCUT5ZQT4IQKV : WeaklyLocallyCompactSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace
private theorem factG4RFIY6XTIMI : RegularSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogicNA4FZDH3CX7X _ _ _ factTZMYJT3NZYIA factCUT5ZQT4IQKV (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factXVLR47FRJRFP : TopologyByExample.CoherentSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factG4RFIY6XTIMI (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factQ7A4DSVB6AOG : TopologyByExample.CoherentSpace (spC7XIVB273OJS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDBFPBHBWNY2Z factXVLR47FRJRFP («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factJKTSIU3EQARO : ¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace
private theorem factBB25VSYPC2SG : ¬(SequentialSpace (spC7XIVB273OJS)) :=
  propLogicFV2LFWBCLOWO _ _ _ factJKTSIU3EQARO («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factTDJ34RPCALYS : ¬(FrechetUrysohnSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogicHSOW4744KAQM _ _ factJKTSIU3EQARO (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factRMUXWI5UFGGO : ¬(FrechetUrysohnSpace (spC7XIVB273OJS)) :=
  propLogicFV2LFWBCLOWO _ _ _ factTDJ34RPCALYS («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factPN33ZEHXN7RL : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DeletedTychonoffPlank) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_deletedTychonoffPlank))
private theorem factL265BVV76TJQ : ¬(FirstCountableTopology TopologyByExample.DeletedTychonoffPlank) :=
  propLogicBTI3WTX5LYSO _ _ factPN33ZEHXN7RL (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factM5NY4VIDB325 : ¬(FirstCountableTopology (spC7XIVB273OJS)) :=
  propLogicFV2LFWBCLOWO _ _ _ factL265BVV76TJQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factUJERXDJPN7ET : ¬(TopologyByExample.SequentiallyDiscreteSpace (spC7XIVB273OJS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factX4WXHEA7FXHW : TopologyByExample.ScatteredSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.DeletedTychonoffPlank.scatteredSpace
private theorem factZK7DGBYZOPXW : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic7P4VMALEVM6E _ _ _ factX4WXHEA7FXHW factPN33ZEHXN7RL (fun _ _ ↦ «conditional_rule.scattered-tightness-pi-character» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factGK7IJTJZF4WN : ¬(TopologyByExample.CountablyTightSpace (spC7XIVB273OJS)) :=
  propLogicFV2LFWBCLOWO _ _ _ factZK7DGBYZOPXW («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factTE37BNZGG5KO : T1Space (sp5RZYIJ6BJXSM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3XCEXMARS2QN Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact6LAKWDCJC3WV : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5RZYIJ6BJXSM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factOA5TWOHPT2RC : ¬(TopologyByExample.KCSpace (sp5RZYIJ6BJXSM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact5C2U5ZDY2CPV : ¬(TopologyByExample.KCSquare (sp5RZYIJ6BJXSM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factEO7U6LQZARPR : ¬(T2Space (sp5RZYIJ6BJXSM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factMVSZDOOATY5Q : ¬(CompactSpace (sp5RZYIJ6BJXSM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact4TELG4UGCW6H : ¬(CountablyCompactSpace (sp5RZYIJ6BJXSM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factO4AMU7YUZVWS («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factXMHBYCIAQEYV : ¬(TopologyByExample.AnticompactSpace (sp5RZYIJ6BJXSM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factYNWGZZ6EMNBO : ¬(LocallyCompactSpace (sp5RZYIJ6BJXSM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5QYJZ75K2N2W («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factZN24JFNY3PCP : TopologyByExample.CoherentSpace (sp5RZYIJ6BJXSM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXS5QADBTJSRP Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact5SGRJTJ4VSCW : ¬(SequentialSpace (sp5RZYIJ6BJXSM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNCZFTD7IN7GN («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factWNXVYP4GG5X2 : ¬(FrechetUrysohnSpace (sp5RZYIJ6BJXSM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOPCPJD5PXXDK («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factTCAZ6MZA36LR : ¬(FirstCountableTopology (sp5RZYIJ6BJXSM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDPHU4IORFAVP («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factLFQH4ZK5MJWX : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5RZYIJ6BJXSM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factAM3JX5OHS6SE : TopologyByExample.CountablyTightSpace (sp5RZYIJ6BJXSM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXNSCWGK4IAEH Shared00.factSO5ZIGTEFCC2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem factHKYRDOZS3FUG : T1Space (spSJJEFOSMXSQM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factKHL7KR6KH3NS («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factM23AMPPGKNLJ : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spSJJEFOSMXSQM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factZ7JG2GR6OOHK : ¬(TopologyByExample.KCSpace (spSJJEFOSMXSQM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factXTUEOTVGU4RH : ¬(TopologyByExample.KCSquare (spSJJEFOSMXSQM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factSBEWZM4USHHH : ¬(T2Space (spSJJEFOSMXSQM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact563O5ZTUTBJZ : ¬(CompactSpace (spSJJEFOSMXSQM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factWU7SM5IY6W5R : ¬(CountablyCompactSpace (spSJJEFOSMXSQM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factSIE5S73VIWWH : ¬(TopologyByExample.AnticompactSpace (spSJJEFOSMXSQM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factADJSEWTXLKZK : ¬(LocallyCompactSpace (spSJJEFOSMXSQM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factT2U6DBZ5VIZ2 : TopologyByExample.CoherentSpace (spSJJEFOSMXSQM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.factDBFPBHBWNY2Z («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factJH2RRZSESEUI : SequentialSpace (spSJJEFOSMXSQM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPSKDHTQJSOP2 Shared00.fact42QTYMPYIJMW («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factJBAOKCYXBEED : FrechetUrysohnSpace (spSJJEFOSMXSQM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJE4TLVUAISST Shared00.factA7V66IHYQSDG («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factNLH66UECCYTO : FirstCountableTopology (spSJJEFOSMXSQM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact52SMZN62O4WC Shared00.factPAF2CRPVSRU4 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact6R3S3XKQMMHT : ¬(TopologyByExample.SequentiallyDiscreteSpace (spSJJEFOSMXSQM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem factRQ3W64CAUD7L : TopologyByExample.CountablyTightSpace (spSJJEFOSMXSQM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF Shared00.factSO5ZIGTEFCC2 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact3VXDTSFHJJO3 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact4TP4FX4WMRWK : T1Space (spDUUFPACXGQ2U) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3VXDTSFHJJO3 factA3IBLWLOY5JQ («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact3ML3TVITQTFI : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  have h154 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h154
  (by
    let X := ℕ
    let h_infinite := h154
    exact (TopologyByExample.FamilyMainClosures.cofinite_not_uniqueSequentialLimitsSpace))
private theorem factBQRTZLILP3KA : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spDUUFPACXGQ2U)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factAXJBHG4YVC52 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact3ML3TVITQTFI (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
private theorem factC6BWGCZTSI5G : ¬(TopologyByExample.KCSpace (spDUUFPACXGQ2U)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factVBONXKV6KFI6 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem factFJR63YRR3QDS : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h164 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h164
  (by
    let X := ℕ
    let h_infinite := h164
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
private theorem factM463FZZ3YZIS : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factVBONXKV6KFI6 factFJR63YRR3QDS (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact7VCBLDJCUR4R : ¬(TopologyByExample.KCSquare (spDUUFPACXGQ2U)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact6PYIFSH3CBVW : ¬(T2Space (spDUUFPACXGQ2U)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact53I2WQZGRL7X : ¬(CompactSpace (spDUUFPACXGQ2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact735VOXRO6PZG («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact2UMGCTJTHOBO : ¬(CountablyCompactSpace (spDUUFPACXGQ2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQGNUL4MHNJB3 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factRDLYFJWASDVR : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
private theorem factG65YQHG2Z7SZ : ¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factRDLYFJWASDVR (fun _ ↦ «conditional_rule.anticompact-implies-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem factBT3I3TWHC2TK : ¬(TopologyByExample.AnticompactSpace (spDUUFPACXGQ2U)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact6HUNH5NNEVKC : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
private theorem factDOXHY52KHNS6 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6HUNH5NNEVKC (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem factNJH7ZYBPV7CA : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factDOXHY52KHNS6 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact6OZEMAD5PXKQ : LocallyCompactSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogicNA4FZDH3CX7X _ _ _ factG4RFIY6XTIMI factCUT5ZQT4IQKV (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factCU2LJYCHTNX5 : LocallyCompactSpace (spDUUFPACXGQ2U) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factNJH7ZYBPV7CA fact6OZEMAD5PXKQ («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factBJ47GC5MPJOY : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6HUNH5NNEVKC (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
private theorem factASY6ALDLOYJS : TopologyByExample.CoherentSpace (spDUUFPACXGQ2U) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBJ47GC5MPJOY factXVLR47FRJRFP («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact7YRUKCYTGVLN : ¬(SequentialSpace (spDUUFPACXGQ2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ factJKTSIU3EQARO («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact2KYGPQFMVAI5 : ¬(FrechetUrysohnSpace (spDUUFPACXGQ2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ factTDJ34RPCALYS («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factACX3ZNQPHMX2 : ¬(FirstCountableTopology (spDUUFPACXGQ2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ factL265BVV76TJQ («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact44P2UKX6CT3N : ¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact3ML3TVITQTFI (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
private theorem factNSIZHQEDKO2G : ¬(TopologyByExample.SequentiallyDiscreteSpace (spDUUFPACXGQ2U)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factOYNY7KOIQE2I : ¬(TopologyByExample.CountablyTightSpace (spDUUFPACXGQ2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ factZK7DGBYZOPXW («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factRHGV2KES6T5D : T1Space (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factGH5FAP5NXNTY : T1Space (spB2L642WJU5M5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6Z42ATX3NRRR factRHGV2KES6T5D («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factPX6QMXIZDMEM : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.MediumCluster10.noetherianMAD_not_uniqueSequentialLimitsSpace
private theorem fact6OKZMVUKUHDP : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factAMFDDCFIPYOW : ¬(TopologyByExample.KCSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factPX6QMXIZDMEM (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factTO2NYZWJ6GW2 : ¬(TopologyByExample.KCSpace (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factGO4G7K2WB5OE : ¬(TopologyByExample.KCSquare TopologyByExample.NoetherianMAD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factAMFDDCFIPYOW (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factSA4Z2TBL44JB : ¬(TopologyByExample.KCSquare (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factFSMVANKBUM3U : ¬(T2Space TopologyByExample.NoetherianMAD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factAMFDDCFIPYOW (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact3OLR7K6HJAE2 : ¬(T2Space (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factKVY5QBYSXIUF : ¬(CompactSpace (spJT7L57JDYDFU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factIFXW2MXR3CMW : ¬(CompactSpace (spB2L642WJU5M5)) :=
  propLogicEORSNBC7IGRK _ _ _ factKVY5QBYSXIUF («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factA72B67UTS4DX : ¬(CountablyCompactSpace (spJT7L57JDYDFU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact5RAHQWY7MYCI : ¬(CountablyCompactSpace (spB2L642WJU5M5)) :=
  propLogicEORSNBC7IGRK _ _ _ factA72B67UTS4DX («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factIXJ4MNC62Q3Z : ¬(TopologyByExample.AnticompactSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.fact6Z42ATX3NRRR factAMFDDCFIPYOW (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact5U73XJYES5GI : ¬(TopologyByExample.AnticompactSpace (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIXJ4MNC62Q3Z («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factHKZSSVAMQ2O7 : LocallyCompactSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKNL3O56T6ZYZ factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factG4MJDCJTTL4A : LocallyCompactSpace (spB2L642WJU5M5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVBDBNNSAJO4U factHKZSSVAMQ2O7 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem fact23B6WOW5W3JH : TopologyByExample.CoherentSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factTUBW6C6GHV7H (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factXQH52SUI4CSW : TopologyByExample.CoherentSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factO6NZHDZCGM6I : TopologyByExample.CoherentSpace (spB2L642WJU5M5) :=
  propLogicWZFWVUAVDWQS _ _ _ fact23B6WOW5W3JH factXQH52SUI4CSW («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factD4PSHBLRDQKS : ¬(SequentialSpace (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factVKDNR2WL3XQ3 : ¬(FrechetUrysohnSpace (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem fact33ZOE7RXQV7A : ¬(FirstCountableTopology (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factEN3ONB5FERMI : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factPX6QMXIZDMEM (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factGINASZMVODY3 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spB2L642WJU5M5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEN3ONB5FERMI («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factOY5T6T3OIK6K : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace))
private theorem factXVL5B4YGOJWQ : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factOY5T6T3OIK6K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
private theorem factBJHHYKRQOXFP : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factXVL5B4YGOJWQ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
private theorem factCUIMPMOXXUTR : TopologyByExample.CountablyTightSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF factBJHHYKRQOXFP («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factEFM5LM3KTITN : TopologyByExample.CountablyTightSpace (spB2L642WJU5M5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVM3IHNA7RER4 factCUIMPMOXXUTR («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factVZBJR2UCIGVS : T1Space (spJ62MXHCXSHRM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7GPQMHMZ2FWU factRHGV2KES6T5D («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factM3OUNI2YEBD2 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3ML3TVITQTFI («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factBZBLQ76ISOTF : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spJ62MXHCXSHRM)) :=
  propLogicEORSNBC7IGRK _ _ _ factM3OUNI2YEBD2 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem fact4H222NM3XUWS : ¬(TopologyByExample.KCSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factK5X73F7YJ7ZL : ¬(TopologyByExample.KCSpace (spJ62MXHCXSHRM)) :=
  propLogicEORSNBC7IGRK _ _ _ fact4H222NM3XUWS («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem fact77UIXZUFMDT3 : ¬(TopologyByExample.KCSquare (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ factM463FZZ3YZIS («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact67KER4FCDHDQ : ¬(TopologyByExample.KCSquare (spJ62MXHCXSHRM)) :=
  propLogicEORSNBC7IGRK _ _ _ fact77UIXZUFMDT3 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factFZBLDKHZNPSN : ¬(T2Space (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factAZ3CLYBCCVUT : ¬(T2Space (spJ62MXHCXSHRM)) :=
  propLogicEORSNBC7IGRK _ _ _ factFZBLDKHZNPSN («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factWRON2ABSLPZQ : ¬(CompactSpace (spJ62MXHCXSHRM)) :=
  propLogicEORSNBC7IGRK _ _ _ factKVY5QBYSXIUF («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem fact3NYYQTG2VADT : ¬(CountablyCompactSpace (spJ62MXHCXSHRM)) :=
  propLogicEORSNBC7IGRK _ _ _ factA72B67UTS4DX («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factB5EKVCJ2K2PY : ¬(TopologyByExample.AnticompactSpace (spJ62MXHCXSHRM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factSQ25MGSSAXBH : LocallyCompactSpace (spJ62MXHCXSHRM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRMX5KNSY5QWS factHKZSSVAMQ2O7 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem fact2D43JVA2PAZV : TopologyByExample.CoherentSpace (spJ62MXHCXSHRM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQWKCPFDIPXQP factXQH52SUI4CSW («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factMEAF3K55ANOS : SequentialSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPSKDHTQJSOP2 factXVL5B4YGOJWQ («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact7WCQXIOOUAIX : SequentialSpace (spJ62MXHCXSHRM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVLPGSHHQMWD3 factMEAF3K55ANOS («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factU4SJSIOHVNF4 : ¬(FrechetUrysohnSpace (spJ62MXHCXSHRM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factSW4WRPGJVGQP : ¬(FirstCountableTopology (spJ62MXHCXSHRM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factRZKB7EZ6PN7Y : ¬(TopologyByExample.SequentiallyDiscreteSpace (spJ62MXHCXSHRM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem fact6P6VQQ6QI663 : TopologyByExample.CountablyTightSpace (spJ62MXHCXSHRM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTEJQOTZ3D6ZQ factCUIMPMOXXUTR («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (spJT7L57JDYDFU)))
private theorem factUP6N2MT42I3R : ¬(TopologyByExample.AnticompactSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ factG65YQHG2Z7SZ («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factKG22VLNJ2ZR6 : FrechetUrysohnSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJE4TLVUAISST factOY5T6T3OIK6K («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact4P6RP6FBJUFD : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h307 : Countable ℕ := inferInstance
  let : Countable ℕ := h307
  (by
    let X := ℕ
    let h_countable := h307
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
private theorem factJ476K57ZPHUB : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4P6RP6FBJUFD (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
private theorem factBSZUF44F3JVG : FirstCountableTopology (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact52SMZN62O4WC factJ476K57ZPHUB («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factAKIG5RENTZ4L : ¬(TopologyByExample.SequentiallyDiscreteSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ fact44P2UKX6CT3N («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact2LC337DV4JBQ : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factU54EA26I3X4O fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factRXCS4D2KK3VB : T1Space (sp6XYYIK2NVXAZ) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact6Z42ATX3NRRR fact2LC337DV4JBQ («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factQAOL7M74TJWB : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factPX6QMXIZDMEM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factMDY5SECQA6BE : ¬(TopologyByExample.KCSpace (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factAMFDDCFIPYOW («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factODV342YCWPCT : ¬(TopologyByExample.KCSquare (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factGO4G7K2WB5OE («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factXLBYVM46HQ7S : ¬(T2Space (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factFSMVANKBUM3U («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factBR25R5OFU6NR : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJQVBATZEF2AA («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factJ67ZUNTYPTAF : ¬(CompactSpace (sp6XYYIK2NVXAZ)) :=
  propLogicAHF5TYLWUN4T _ _ _ factBR25R5OFU6NR («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factM6I5SVIYE4CE : CompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factTUBW6C6GHV7H (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem factJNUMWS4ACYTZ : CountablyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic2ONNXVYZFURY _ _ factM6I5SVIYE4CE (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact64ZP2CD6CAZY : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factVBONXKV6KFI6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
private theorem factQWPGVENSVXXN : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factV57I7D3BVCGR fact64ZP2CD6CAZY («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factTQQXJKO6EJ5T : CountablyCompactSpace (sp6XYYIK2NVXAZ) :=
  propLogicKINAS5AIREAH _ _ _ factJNUMWS4ACYTZ factQWPGVENSVXXN («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factNFHI6T36UW37 : ¬(TopologyByExample.AnticompactSpace (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factIXJ4MNC62Q3Z («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factR3G5VQ2HY4ES : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAMM3WOYIQXUO factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact2UAFOOUEJBCE : LocallyCompactSpace (sp6XYYIK2NVXAZ) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factVBDBNNSAJO4U factR3G5VQ2HY4ES («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factRHHB35TI3ICM : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYEZA6BJT2KIO factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factCMCNOMQIEH2K : TopologyByExample.CoherentSpace (sp6XYYIK2NVXAZ) :=
  propLogicKINAS5AIREAH _ _ _ fact23B6WOW5W3JH factRHHB35TI3ICM («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact5B7EJIBHZI27 : ¬(SequentialSpace (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact2JZENPT5GPHX : ¬(FrechetUrysohnSpace (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factAWK4ZR44Q6XZ : ¬(FirstCountableTopology (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factK7MZPJOWIMSY : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6XYYIK2NVXAZ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factEN3ONB5FERMI («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factFUVVYXIL3RNC : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFUCKOBNC3I65 factBJHHYKRQOXFP («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem factEKAGUAPC7V7C : TopologyByExample.CountablyTightSpace (sp6XYYIK2NVXAZ) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factVM3IHNA7RER4 factFUVVYXIL3RNC («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem factX7UIE22Z3GQE : T1Space (spTROOGB4SEY3V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKHL7KR6KH3NS Shared00.fact6Z42ATX3NRRR («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factT2O6HALPNJSM : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spTROOGB4SEY3V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factDYELYAMXZ3LO : ¬(TopologyByExample.KCSpace (spTROOGB4SEY3V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact6M6APMGGHHCG : ¬(TopologyByExample.KCSquare (spTROOGB4SEY3V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact4HZYBPUOY4VX : ¬(T2Space (spTROOGB4SEY3V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factCOPMZYA3GWIV : CompactSpace (spTROOGB4SEY3V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact64GUNWZ5QLYI factM6I5SVIYE4CE («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factKHP3G6WPQJAQ : CountablyCompactSpace (spTROOGB4SEY3V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMBCZSGOIIIFH factJNUMWS4ACYTZ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factKYJSPJHUHCM6 : ¬(TopologyByExample.AnticompactSpace (spTROOGB4SEY3V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factF77FI3B5A4AN : ¬(LocallyCompactSpace (spTROOGB4SEY3V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact6BRMWSUUJ4C2 : TopologyByExample.CoherentSpace (spTROOGB4SEY3V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDBFPBHBWNY2Z fact23B6WOW5W3JH («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factRBMUEID3WNPE : ¬(SequentialSpace (spTROOGB4SEY3V)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZ3JRNHWQW4BB («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factHYYBIC7KOUL4 : ¬(FrechetUrysohnSpace (spTROOGB4SEY3V)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEC6AXT7B3WQ5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factA2OUQUFDER7X : ¬(FirstCountableTopology (spTROOGB4SEY3V)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factI2LCBSDFCM6W («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factWNUNAS77WKJ5 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spTROOGB4SEY3V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factU43KXQKE5J5I : TopologyByExample.CountablyTightSpace (spTROOGB4SEY3V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSO5ZIGTEFCC2 Shared00.factVM3IHNA7RER4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem factXWX67WE22A52 : T1Space (spFQQKS4OB4GGL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factH4NWBPCWMPAW («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factEKB5PD7UJEDU : TopologyByExample.UniqueSequentialLimitsSpace (spFQQKS4OB4GGL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.factHYMQSL4GJM5F («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factAVADYR3GJTGE : ¬(TopologyByExample.KCSpace (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHNUVQXJBPR6U («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factX7D4LZKZM6PJ : ¬(TopologyByExample.KCSquare (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMU3Z75X3HN4G («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factV6XTXTQWY3I6 : ¬(T2Space (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKNYI5WKVRBRH («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGW2LXIU66UUW : ¬(CompactSpace (spFQQKS4OB4GGL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factGBU3SWCWFAYG : ¬(CountablyCompactSpace (spFQQKS4OB4GGL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factPI5IJHVPYNBQ : ¬(TopologyByExample.AnticompactSpace (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQJJWJDAJZCJ2 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factZE4YOGFWFH2K : LocallyCompactSpace (spFQQKS4OB4GGL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKNL3O56T6ZYZ Shared00.factUE36E6TTKEI2 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factT56VY3HPTIPX : ¬(TopologyByExample.CoherentSpace (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQIVOUWLSPEUP («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factA3JOC5XCDB4K : ¬(SequentialSpace (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL57FTUEJIG7I («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factMUFGE54GXGAS : ¬(FrechetUrysohnSpace (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4CQQHNNNQVZH («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact2AYBP6JS5VKE : ¬(FirstCountableTopology (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZU3Q6LKW7JMS («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factNRPHBODWFH54 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spFQQKS4OB4GGL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact47DDTUEV6CRH : ¬(TopologyByExample.CountablyTightSpace (spFQQKS4OB4GGL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factON5SYXJG4UJH («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem factQYVRKI4TZOJT : T1Space (spHNOZ52KN6JHH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.factGHJ35AVB2T26 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factX3HH5PR5JDPE : TopologyByExample.UniqueSequentialLimitsSpace (spHNOZ52KN6JHH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.factPIQO4636ZW4P («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact3BTWXJ6JJEDW : TopologyByExample.KCSpace (spHNOZ52KN6JHH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRBBM5AYHLFVW Shared00.factNL3GGITARWCD («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factWXVREK3PRRBL : TopologyByExample.KCSquare (spHNOZ52KN6JHH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7TK52FT7RFS5 Shared00.factUZUPQGS4L77P («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factF27ASEWGZL7L : ¬(T2Space (spHNOZ52KN6JHH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAUNEO7H5X6DT («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factV3LPT4KBJ7HX : ¬(CompactSpace (spHNOZ52KN6JHH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDIJYPGFYCIOQ («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factACXEFE6A3ZTK : ¬(CountablyCompactSpace (spHNOZ52KN6JHH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factSL26OHVTH6NP : ¬(TopologyByExample.AnticompactSpace (spHNOZ52KN6JHH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2N7TAQLFBC2R («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factUNU5BPATFCYT : ¬(LocallyCompactSpace (spHNOZ52KN6JHH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFFLK5HHDBS4O («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact54XIMA3UIQWP : TopologyByExample.CoherentSpace (spHNOZ52KN6JHH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.factRSZ3PSVCYPRG («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factWENFIRKODKB6 : ¬(SequentialSpace (spHNOZ52KN6JHH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factE47HW5CI64XI («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factDCU2TWDG5YT2 : ¬(FrechetUrysohnSpace (spHNOZ52KN6JHH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact27EM4EJ52ASY («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factU455R5I7KROW : ¬(FirstCountableTopology (spHNOZ52KN6JHH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP526IPBTSXMQ («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factCVMC7W6MQZAB : ¬(TopologyByExample.SequentiallyDiscreteSpace (spHNOZ52KN6JHH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZDJFG2ITOUN5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem factRBJCGVB4MNSI : ¬(TopologyByExample.CountablyTightSpace (spHNOZ52KN6JHH)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEXZYSPJ6T2TG («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleNovak.Space)))
private theorem fact52UB6OYST7AQ : TopologyByExample.KCSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factTZMYJT3NZYIA (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factBX6X6VXRTQXL : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic2ONNXVYZFURY _ _ fact52UB6OYST7AQ (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact5PNBMWIWXRGC : TopologyByExample.KCSquare TopologyByExample.DeletedTychonoffPlank :=
  propLogicOVQ5B3QYRHE2 _ _ factTZMYJT3NZYIA (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factCJO67EVVJE66 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_sequentiallyDiscreteSpace
private theorem factOXJOO62QAWGQ : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factA3IBLWLOY5JQ factCJO67EVVJE66 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem factP4LYTTAXP3HP : T1Space (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYUIJW5DLJU4 Shared00.fact7GPQMHMZ2FWU («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factV7OJRENW65VU : TopologyByExample.UniqueSequentialLimitsSpace (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKMJLFUCVGH3W Shared00.fact2IYCFLSKQY3X («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGLQENGDKST7O : TopologyByExample.KCSpace (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRBBM5AYHLFVW Shared00.factKUKCSCERBFJS («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSTALECPAC5S5 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem factJFYWUSMBJRR2 : TopologyByExample.KCSquare (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7TK52FT7RFS5 factSTALECPAC5S5 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFMTRKUP3TR4I : T2Space (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJGEEAFF23WMM Shared00.factBXZE7NGBNAYX («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTZYFXYAR7HK5 : ¬(CompactSpace (sp2HBE2LTNDPZJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGXMTBAUQAHAH : ¬(CountablyCompactSpace (sp2HBE2LTNDPZJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact55C6O5O5UOHE («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3XPWJ7SYZLS3 : ¬(TopologyByExample.AnticompactSpace (sp2HBE2LTNDPZJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHAZ44ZT2Z2NG («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIVQDL5Q6W3CY : LocallyCompactSpace (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKNL3O56T6ZYZ Shared00.factRMX5KNSY5QWS («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQDPQ5GBTUGXJ : TopologyByExample.CoherentSpace (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6VLD7ODSNID2 Shared00.factQWKCPFDIPXQP («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factN7DVRVBFJ2J6 : SequentialSpace (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPSKDHTQJSOP2 Shared00.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZ3OMV4MAI643 : ¬(FrechetUrysohnSpace (sp2HBE2LTNDPZJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5PAJN6NQCITE : ¬(FirstCountableTopology (sp2HBE2LTNDPZJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFMR7GXDKZZ4Q : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2HBE2LTNDPZJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factITQXECPRCPI5 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4DYSNJXV4JPF : TopologyByExample.CountablyTightSpace (sp2HBE2LTNDPZJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDE35XP5L76FF Shared00.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 000000000000000: sum(johnstone-dcpo, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factM6BO7ECDMNF6, factJWS3DOUB6BXX, factOKCHTFGORDGN, fact4DVLH6QJEOVT, factDEHJVZ2BBUYU, factLZXP6CJ4GSTE, fact4VGNBGM4PDDK, factA2W2KCVLC2NN, factCG27B73YH2DB, factXI5GD3P6ZBGK, fact2GSVPAJK3VCS, factOQEMCUFFWIJ7, factVRB54PGAQMJI, factJ6DCK3LDT6EA, factZZFHQEUJYIIM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false factM6BO7ECDMNF6) (dec_false factJWS3DOUB6BXX) (dec_false factOKCHTFGORDGN) (dec_false fact4DVLH6QJEOVT) (dec_false factDEHJVZ2BBUYU) (dec_false factLZXP6CJ4GSTE) (dec_false fact4VGNBGM4PDDK) (dec_false factA2W2KCVLC2NN) (dec_false factCG27B73YH2DB) (dec_false factXI5GD3P6ZBGK) (dec_false fact2GSVPAJK3VCS) (dec_false factOQEMCUFFWIJ7) (dec_false factVRB54PGAQMJI) (dec_false factJ6DCK3LDT6EA) (dec_false factZZFHQEUJYIIM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises0⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 0 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factM6BO7ECDMNF6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factJWS3DOUB6BXX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factOKCHTFGORDGN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact4DVLH6QJEOVT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factDEHJVZ2BBUYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factLZXP6CJ4GSTE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4VGNBGM4PDDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factA2W2KCVLC2NN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factCG27B73YH2DB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factXI5GD3P6ZBGK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact2GSVPAJK3VCS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factOQEMCUFFWIJ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factVRB54PGAQMJI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJ6DCK3LDT6EA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factZZFHQEUJYIIM))
-- 100000000100000: sum(coherent-fan, deleted-tychonoff-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) := ⟨factJEKBCVFZBN4K, factJBJZ2VOZRQFL, factABWGFMDJQX7F, fact55AREGFJMBL3, factRM2LESQN7XWS, factDOY6XWPDAUYU, factXP666R2O5XKN, factRU5HOHPYR2YX, fact2GZMEULCMWV4, factQ7A4DSVB6AOG, factBB25VSYPC2SG, factRMUXWI5UFGGO, factM5NY4VIDB325, factUJERXDJPN7ET, factGK7IJTJZF4WN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)) = (fun i ↦ (513 : Nat).testBit i.val) :=
  Core.mk_realises 513 (dec_true factJEKBCVFZBN4K) (dec_false factJBJZ2VOZRQFL) (dec_false factABWGFMDJQX7F) (dec_false fact55AREGFJMBL3) (dec_false factRM2LESQN7XWS) (dec_false factDOY6XWPDAUYU) (dec_false factXP666R2O5XKN) (dec_false factRU5HOHPYR2YX) (dec_false fact2GZMEULCMWV4) (dec_true factQ7A4DSVB6AOG) (dec_false factBB25VSYPC2SG) (dec_false factRMUXWI5UFGGO) (dec_false factM5NY4VIDB325) (dec_false factUJERXDJPN7ET) (dec_false factGK7IJTJZF4WN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (513 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, realises71⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 513 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factJEKBCVFZBN4K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factJBJZ2VOZRQFL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factABWGFMDJQX7F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact55AREGFJMBL3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factRM2LESQN7XWS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factDOY6XWPDAUYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factXP666R2O5XKN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factRU5HOHPYR2YX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact2GZMEULCMWV4)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factQ7A4DSVB6AOG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factBB25VSYPC2SG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factRMUXWI5UFGGO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factM5NY4VIDB325)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factUJERXDJPN7ET)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factGK7IJTJZF4WN))
-- 100000000100001: sum(appert-space, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))) := ⟨factTE37BNZGG5KO, fact6LAKWDCJC3WV, factOA5TWOHPT2RC, fact5C2U5ZDY2CPV, factEO7U6LQZARPR, factMVSZDOOATY5Q, fact4TELG4UGCW6H, factXMHBYCIAQEYV, factYNWGZZ6EMNBO, factZN24JFNY3PCP, fact5SGRJTJ4VSCW, factWNXVYP4GG5X2, factTCAZ6MZA36LR, factLFQH4ZK5MJWX, factAM3JX5OHS6SE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (16897 : Nat).testBit i.val) :=
  Core.mk_realises 16897 (dec_true factTE37BNZGG5KO) (dec_false fact6LAKWDCJC3WV) (dec_false factOA5TWOHPT2RC) (dec_false fact5C2U5ZDY2CPV) (dec_false factEO7U6LQZARPR) (dec_false factMVSZDOOATY5Q) (dec_false fact4TELG4UGCW6H) (dec_false factXMHBYCIAQEYV) (dec_false factYNWGZZ6EMNBO) (dec_true factZN24JFNY3PCP) (dec_false fact5SGRJTJ4VSCW) (dec_false factWNXVYP4GG5X2) (dec_false factTCAZ6MZA36LR) (dec_false factLFQH4ZK5MJWX) (dec_true factAM3JX5OHS6SE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16897 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises72⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 16897 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factTE37BNZGG5KO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact6LAKWDCJC3WV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factOA5TWOHPT2RC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact5C2U5ZDY2CPV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factEO7U6LQZARPR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factMVSZDOOATY5Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact4TELG4UGCW6H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factXMHBYCIAQEYV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factYNWGZZ6EMNBO)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factZN24JFNY3PCP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact5SGRJTJ4VSCW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factWNXVYP4GG5X2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factTCAZ6MZA36LR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factLFQH4ZK5MJWX)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factAM3JX5OHS6SE))
-- 100000000111101: sum(plane, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))) := ⟨factHKYRDOZS3FUG, factM23AMPPGKNLJ, factZ7JG2GR6OOHK, factXTUEOTVGU4RH, factSBEWZM4USHHH, fact563O5ZTUTBJZ, factWU7SM5IY6W5R, factSIE5S73VIWWH, factADJSEWTXLKZK, factT2U6DBZ5VIZ2, factJH2RRZSESEUI, factJBAOKCYXBEED, factNLH66UECCYTO, fact6R3S3XKQMMHT, factRQ3W64CAUD7L⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (24065 : Nat).testBit i.val) :=
  Core.mk_realises 24065 (dec_true factHKYRDOZS3FUG) (dec_false factM23AMPPGKNLJ) (dec_false factZ7JG2GR6OOHK) (dec_false factXTUEOTVGU4RH) (dec_false factSBEWZM4USHHH) (dec_false fact563O5ZTUTBJZ) (dec_false factWU7SM5IY6W5R) (dec_false factSIE5S73VIWWH) (dec_false factADJSEWTXLKZK) (dec_true factT2U6DBZ5VIZ2) (dec_true factJH2RRZSESEUI) (dec_true factJBAOKCYXBEED) (dec_true factNLH66UECCYTO) (dec_false fact6R3S3XKQMMHT) (dec_true factRQ3W64CAUD7L)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24065 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises75⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 24065 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factHKYRDOZS3FUG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factM23AMPPGKNLJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factZ7JG2GR6OOHK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factXTUEOTVGU4RH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factSBEWZM4USHHH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact563O5ZTUTBJZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factWU7SM5IY6W5R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factSIE5S73VIWWH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factADJSEWTXLKZK)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factT2U6DBZ5VIZ2)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factJH2RRZSESEUI)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factJBAOKCYXBEED)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factNLH66UECCYTO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact6R3S3XKQMMHT)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factRQ3W64CAUD7L))
-- 100000001100000: sum(cofinite-naturals, deleted-tychonoff-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) := ⟨fact4TP4FX4WMRWK, factBQRTZLILP3KA, factC6BWGCZTSI5G, fact7VCBLDJCUR4R, fact6PYIFSH3CBVW, fact53I2WQZGRL7X, fact2UMGCTJTHOBO, factBT3I3TWHC2TK, factCU2LJYCHTNX5, factASY6ALDLOYJS, fact7YRUKCYTGVLN, fact2KYGPQFMVAI5, factACX3ZNQPHMX2, factNSIZHQEDKO2G, factOYNY7KOIQE2I⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)) = (fun i ↦ (769 : Nat).testBit i.val) :=
  Core.mk_realises 769 (dec_true fact4TP4FX4WMRWK) (dec_false factBQRTZLILP3KA) (dec_false factC6BWGCZTSI5G) (dec_false fact7VCBLDJCUR4R) (dec_false fact6PYIFSH3CBVW) (dec_false fact53I2WQZGRL7X) (dec_false fact2UMGCTJTHOBO) (dec_false factBT3I3TWHC2TK) (dec_true factCU2LJYCHTNX5) (dec_true factASY6ALDLOYJS) (dec_false fact7YRUKCYTGVLN) (dec_false fact2KYGPQFMVAI5) (dec_false factACX3ZNQPHMX2) (dec_false factNSIZHQEDKO2G) (dec_false factOYNY7KOIQE2I)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (769 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, realises81⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 769 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact4TP4FX4WMRWK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factBQRTZLILP3KA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factC6BWGCZTSI5G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7VCBLDJCUR4R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6PYIFSH3CBVW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact53I2WQZGRL7X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact2UMGCTJTHOBO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factBT3I3TWHC2TK)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factCU2LJYCHTNX5)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factASY6ALDLOYJS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact7YRUKCYTGVLN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact2KYGPQFMVAI5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factACX3ZNQPHMX2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factNSIZHQEDKO2G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factOYNY7KOIQE2I))
-- 100000001100001: sum(noetherian-mad, sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨factGH5FAP5NXNTY, fact6OKZMVUKUHDP, factTO2NYZWJ6GW2, factSA4Z2TBL44JB, fact3OLR7K6HJAE2, factIFXW2MXR3CMW, fact5RAHQWY7MYCI, fact5U73XJYES5GI, factG4MJDCJTTL4A, factO6NZHDZCGM6I, factD4PSHBLRDQKS, factVKDNR2WL3XQ3, fact33ZOE7RXQV7A, factGINASZMVODY3, factEFM5LM3KTITN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (17153 : Nat).testBit i.val) :=
  Core.mk_realises 17153 (dec_true factGH5FAP5NXNTY) (dec_false fact6OKZMVUKUHDP) (dec_false factTO2NYZWJ6GW2) (dec_false factSA4Z2TBL44JB) (dec_false fact3OLR7K6HJAE2) (dec_false factIFXW2MXR3CMW) (dec_false fact5RAHQWY7MYCI) (dec_false fact5U73XJYES5GI) (dec_true factG4MJDCJTTL4A) (dec_true factO6NZHDZCGM6I) (dec_false factD4PSHBLRDQKS) (dec_false factVKDNR2WL3XQ3) (dec_false fact33ZOE7RXQV7A) (dec_false factGINASZMVODY3) (dec_true factEFM5LM3KTITN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17153 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, realises82⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 17153 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factGH5FAP5NXNTY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact6OKZMVUKUHDP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factTO2NYZWJ6GW2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factSA4Z2TBL44JB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact3OLR7K6HJAE2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factIFXW2MXR3CMW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact5RAHQWY7MYCI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact5U73XJYES5GI)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factG4MJDCJTTL4A)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factO6NZHDZCGM6I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factD4PSHBLRDQKS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factVKDNR2WL3XQ3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact33ZOE7RXQV7A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factGINASZMVODY3)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factEFM5LM3KTITN))
-- 100000001110001: sum(franklin-compact, sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨factVZBJR2UCIGVS, factBZBLQ76ISOTF, factK5X73F7YJ7ZL, fact67KER4FCDHDQ, factAZ3CLYBCCVUT, factWRON2ABSLPZQ, fact3NYYQTG2VADT, factB5EKVCJ2K2PY, factSQ25MGSSAXBH, fact2D43JVA2PAZV, fact7WCQXIOOUAIX, factU4SJSIOHVNF4, factSW4WRPGJVGQP, factRZKB7EZ6PN7Y, fact6P6VQQ6QI663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18177 : Nat).testBit i.val) :=
  Core.mk_realises 18177 (dec_true factVZBJR2UCIGVS) (dec_false factBZBLQ76ISOTF) (dec_false factK5X73F7YJ7ZL) (dec_false fact67KER4FCDHDQ) (dec_false factAZ3CLYBCCVUT) (dec_false factWRON2ABSLPZQ) (dec_false fact3NYYQTG2VADT) (dec_false factB5EKVCJ2K2PY) (dec_true factSQ25MGSSAXBH) (dec_true fact2D43JVA2PAZV) (dec_true fact7WCQXIOOUAIX) (dec_false factU4SJSIOHVNF4) (dec_false factSW4WRPGJVGQP) (dec_false factRZKB7EZ6PN7Y) (dec_true fact6P6VQQ6QI663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18177 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, realises83⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18177 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factVZBJR2UCIGVS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factBZBLQ76ISOTF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factK5X73F7YJ7ZL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact67KER4FCDHDQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factAZ3CLYBCCVUT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factWRON2ABSLPZQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact3NYYQTG2VADT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factB5EKVCJ2K2PY)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factSQ25MGSSAXBH)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact2D43JVA2PAZV)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact7WCQXIOOUAIX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factU4SJSIOHVNF4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factSW4WRPGJVGQP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factRZKB7EZ6PN7Y)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact6P6VQQ6QI663))
-- 100000001111101: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) := ⟨factRHGV2KES6T5D, factM3OUNI2YEBD2, fact4H222NM3XUWS, fact77UIXZUFMDT3, factFZBLDKHZNPSN, factKVY5QBYSXIUF, factA72B67UTS4DX, factUP6N2MT42I3R, factHKZSSVAMQ2O7, factXQH52SUI4CSW, factMEAF3K55ANOS, factKG22VLNJ2ZR6, factBSZUF44F3JVG, factAKIG5RENTZ4L, factCUIMPMOXXUTR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24321 : Nat).testBit i.val) :=
  Core.mk_realises 24321 (dec_true factRHGV2KES6T5D) (dec_false factM3OUNI2YEBD2) (dec_false fact4H222NM3XUWS) (dec_false fact77UIXZUFMDT3) (dec_false factFZBLDKHZNPSN) (dec_false factKVY5QBYSXIUF) (dec_false factA72B67UTS4DX) (dec_false factUP6N2MT42I3R) (dec_true factHKZSSVAMQ2O7) (dec_true factXQH52SUI4CSW) (dec_true factMEAF3K55ANOS) (dec_true factKG22VLNJ2ZR6) (dec_true factBSZUF44F3JVG) (dec_false factAKIG5RENTZ4L) (dec_true factCUIMPMOXXUTR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24321 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, realises85⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factRHGV2KES6T5D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factM3OUNI2YEBD2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact4H222NM3XUWS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact77UIXZUFMDT3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factFZBLDKHZNPSN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factKVY5QBYSXIUF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factA72B67UTS4DX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factUP6N2MT42I3R)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factHKZSSVAMQ2O7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factXQH52SUI4CSW)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factMEAF3K55ANOS)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factKG22VLNJ2ZR6)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factBSZUF44F3JVG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factAKIG5RENTZ4L)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factCUIMPMOXXUTR))
-- 100000101100001: sum(noetherian-mad, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨factRXCS4D2KK3VB, factQAOL7M74TJWB, factMDY5SECQA6BE, factODV342YCWPCT, factXLBYVM46HQ7S, factJ67ZUNTYPTAF, factTQQXJKO6EJ5T, factNFHI6T36UW37, fact2UAFOOUEJBCE, factCMCNOMQIEH2K, fact5B7EJIBHZI27, fact2JZENPT5GPHX, factAWK4ZR44Q6XZ, factK7MZPJOWIMSY, factEKAGUAPC7V7C⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (17217 : Nat).testBit i.val) :=
  Core.mk_realises 17217 (dec_true factRXCS4D2KK3VB) (dec_false factQAOL7M74TJWB) (dec_false factMDY5SECQA6BE) (dec_false factODV342YCWPCT) (dec_false factXLBYVM46HQ7S) (dec_false factJ67ZUNTYPTAF) (dec_true factTQQXJKO6EJ5T) (dec_false factNFHI6T36UW37) (dec_true fact2UAFOOUEJBCE) (dec_true factCMCNOMQIEH2K) (dec_false fact5B7EJIBHZI27) (dec_false fact2JZENPT5GPHX) (dec_false factAWK4ZR44Q6XZ) (dec_false factK7MZPJOWIMSY) (dec_true factEKAGUAPC7V7C)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17217 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises102⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 17217 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factRXCS4D2KK3VB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factQAOL7M74TJWB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factMDY5SECQA6BE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factODV342YCWPCT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factXLBYVM46HQ7S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factJ67ZUNTYPTAF)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factTQQXJKO6EJ5T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factNFHI6T36UW37)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact2UAFOOUEJBCE)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factCMCNOMQIEH2K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact5B7EJIBHZI27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact2JZENPT5GPHX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factAWK4ZR44Q6XZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factK7MZPJOWIMSY)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factEKAGUAPC7V7C))
-- 100001100100001: sum(coherent-fan, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨factX7UIE22Z3GQE, factT2O6HALPNJSM, factDYELYAMXZ3LO, fact6M6APMGGHHCG, fact4HZYBPUOY4VX, factCOPMZYA3GWIV, factKHP3G6WPQJAQ, factKYJSPJHUHCM6, factF77FI3B5A4AN, fact6BRMWSUUJ4C2, factRBMUEID3WNPE, factHYYBIC7KOUL4, factA2OUQUFDER7X, factWNUNAS77WKJ5, factU43KXQKE5J5I⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (16993 : Nat).testBit i.val) :=
  Core.mk_realises 16993 (dec_true factX7UIE22Z3GQE) (dec_false factT2O6HALPNJSM) (dec_false factDYELYAMXZ3LO) (dec_false fact6M6APMGGHHCG) (dec_false fact4HZYBPUOY4VX) (dec_true factCOPMZYA3GWIV) (dec_true factKHP3G6WPQJAQ) (dec_false factKYJSPJHUHCM6) (dec_false factF77FI3B5A4AN) (dec_true fact6BRMWSUUJ4C2) (dec_false factRBMUEID3WNPE) (dec_false factHYYBIC7KOUL4) (dec_false factA2OUQUFDER7X) (dec_false factWNUNAS77WKJ5) (dec_true factU43KXQKE5J5I)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16993 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises112⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16993 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factX7UIE22Z3GQE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factT2O6HALPNJSM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factDYELYAMXZ3LO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6M6APMGGHHCG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4HZYBPUOY4VX)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factCOPMZYA3GWIV)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKHP3G6WPQJAQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factKYJSPJHUHCM6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factF77FI3B5A4AN)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact6BRMWSUUJ4C2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRBMUEID3WNPE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factHYYBIC7KOUL4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factA2OUQUFDER7X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factWNUNAS77WKJ5)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factU43KXQKE5J5I))
-- 110000001000000: sum(plane, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨factXWX67WE22A52, factEKB5PD7UJEDU, factAVADYR3GJTGE, factX7D4LZKZM6PJ, factV6XTXTQWY3I6, factGW2LXIU66UUW, factGBU3SWCWFAYG, factPI5IJHVPYNBQ, factZE4YOGFWFH2K, factT56VY3HPTIPX, factA3JOC5XCDB4K, factMUFGE54GXGAS, fact2AYBP6JS5VKE, factNRPHBODWFH54, fact47DDTUEV6CRH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (259 : Nat).testBit i.val) :=
  Core.mk_realises 259 (dec_true factXWX67WE22A52) (dec_true factEKB5PD7UJEDU) (dec_false factAVADYR3GJTGE) (dec_false factX7D4LZKZM6PJ) (dec_false factV6XTXTQWY3I6) (dec_false factGW2LXIU66UUW) (dec_false factGBU3SWCWFAYG) (dec_false factPI5IJHVPYNBQ) (dec_true factZE4YOGFWFH2K) (dec_false factT56VY3HPTIPX) (dec_false factA3JOC5XCDB4K) (dec_false factMUFGE54GXGAS) (dec_false fact2AYBP6JS5VKE) (dec_false factNRPHBODWFH54) (dec_false fact47DDTUEV6CRH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (259 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises132⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 259 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXWX67WE22A52)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factEKB5PD7UJEDU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factAVADYR3GJTGE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factX7D4LZKZM6PJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factV6XTXTQWY3I6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factGW2LXIU66UUW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factGBU3SWCWFAYG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factPI5IJHVPYNBQ)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factZE4YOGFWFH2K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factT56VY3HPTIPX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factA3JOC5XCDB4K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factMUFGE54GXGAS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact2AYBP6JS5VKE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factNRPHBODWFH54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact47DDTUEV6CRH))
-- 111100000100000: sum(plane, double-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)))) := ⟨factQYVRKI4TZOJT, factX3HH5PR5JDPE, fact3BTWXJ6JJEDW, factWXVREK3PRRBL, factF27ASEWGZL7L, factV3LPT4KBJ7HX, factACXEFE6A3ZTK, factSL26OHVTH6NP, factUNU5BPATFCYT, fact54XIMA3UIQWP, factWENFIRKODKB6, factDCU2TWDG5YT2, factU455R5I7KROW, factCVMC7W6MQZAB, factRBJCGVB4MNSI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)) = (fun i ↦ (527 : Nat).testBit i.val) :=
  Core.mk_realises 527 (dec_true factQYVRKI4TZOJT) (dec_true factX3HH5PR5JDPE) (dec_true fact3BTWXJ6JJEDW) (dec_true factWXVREK3PRRBL) (dec_false factF27ASEWGZL7L) (dec_false factV3LPT4KBJ7HX) (dec_false factACXEFE6A3ZTK) (dec_false factSL26OHVTH6NP) (dec_false factUNU5BPATFCYT) (dec_true fact54XIMA3UIQWP) (dec_false factWENFIRKODKB6) (dec_false factDCU2TWDG5YT2) (dec_false factU455R5I7KROW) (dec_false factCVMC7W6MQZAB) (dec_false factRBJCGVB4MNSI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (527 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, realises171⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 527 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factQYVRKI4TZOJT)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factX3HH5PR5JDPE)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact3BTWXJ6JJEDW)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factWXVREK3PRRBL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factF27ASEWGZL7L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factV3LPT4KBJ7HX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factACXEFE6A3ZTK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factSL26OHVTH6NP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factUNU5BPATFCYT)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact54XIMA3UIQWP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factWENFIRKODKB6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factDCU2TWDG5YT2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factU455R5I7KROW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factCVMC7W6MQZAB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factRBJCGVB4MNSI))
-- 111110001100000: deleted-tychonoff-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (T1Space TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.KCSquare TopologyByExample.DeletedTychonoffPlank) ∧ (T2Space TopologyByExample.DeletedTychonoffPlank) ∧ (¬(CompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(CountablyCompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (LocallyCompactSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DeletedTychonoffPlank) ∧ (¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffPlank)) := ⟨factA3IBLWLOY5JQ, factBX6X6VXRTQXL, fact52UB6OYST7AQ, fact5PNBMWIWXRGC, factTZMYJT3NZYIA, fact735VOXRO6PZG, factQGNUL4MHNJB3, factOXJOO62QAWGQ, fact6OZEMAD5PXKQ, factXVLR47FRJRFP, factJKTSIU3EQARO, factTDJ34RPCALYS, factL265BVV76TJQ, factCJO67EVVJE66, factZK7DGBYZOPXW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow (TopologyByExample.DeletedTychonoffPlank) = (fun i ↦ (799 : Nat).testBit i.val) :=
  Core.mk_realises 799 (dec_true factA3IBLWLOY5JQ) (dec_true factBX6X6VXRTQXL) (dec_true fact52UB6OYST7AQ) (dec_true fact5PNBMWIWXRGC) (dec_true factTZMYJT3NZYIA) (dec_false fact735VOXRO6PZG) (dec_false factQGNUL4MHNJB3) (dec_false factOXJOO62QAWGQ) (dec_true fact6OZEMAD5PXKQ) (dec_true factXVLR47FRJRFP) (dec_false factJKTSIU3EQARO) (dec_false factTDJ34RPCALYS) (dec_false factL265BVV76TJQ) (dec_false factCJO67EVVJE66) (dec_false factZK7DGBYZOPXW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (799 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DeletedTychonoffPlank), inferInstance, realises191⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DeletedTychonoffPlank)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DeletedTychonoffPlank), inferInstance, ?_⟩
    exact Core.mk_realises 799 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factA3IBLWLOY5JQ)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factBX6X6VXRTQXL)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact52UB6OYST7AQ)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact5PNBMWIWXRGC)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factTZMYJT3NZYIA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact735VOXRO6PZG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factQGNUL4MHNJB3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factOXJOO62QAWGQ)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact6OZEMAD5PXKQ)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factXVLR47FRJRFP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factJKTSIU3EQARO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factTDJ34RPCALYS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factL265BVV76TJQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factCJO67EVVJE66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factZK7DGBYZOPXW))
-- 111110001110001: sum(plane, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨factP4LYTTAXP3HP, factV7OJRENW65VU, factGLQENGDKST7O, factJFYWUSMBJRR2, factFMTRKUP3TR4I, factTZYFXYAR7HK5, factGXMTBAUQAHAH, fact3XPWJ7SYZLS3, factIVQDL5Q6W3CY, factQDPQ5GBTUGXJ, factN7DVRVBFJ2J6, factZ3OMV4MAI643, fact5PAJN6NQCITE, factFMR7GXDKZZ4Q, fact4DYSNJXV4JPF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18207 : Nat).testBit i.val) :=
  Core.mk_realises 18207 (dec_true factP4LYTTAXP3HP) (dec_true factV7OJRENW65VU) (dec_true factGLQENGDKST7O) (dec_true factJFYWUSMBJRR2) (dec_true factFMTRKUP3TR4I) (dec_false factTZYFXYAR7HK5) (dec_false factGXMTBAUQAHAH) (dec_false fact3XPWJ7SYZLS3) (dec_true factIVQDL5Q6W3CY) (dec_true factQDPQ5GBTUGXJ) (dec_true factN7DVRVBFJ2J6) (dec_false factZ3OMV4MAI643) (dec_false fact5PAJN6NQCITE) (dec_false factFMR7GXDKZZ4Q) (dec_true fact4DYSNJXV4JPF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18207 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises193⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18207 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factP4LYTTAXP3HP)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factV7OJRENW65VU)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factGLQENGDKST7O)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factJFYWUSMBJRR2)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factFMTRKUP3TR4I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factTZYFXYAR7HK5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factGXMTBAUQAHAH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact3XPWJ7SYZLS3)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factIVQDL5Q6W3CY)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factQDPQ5GBTUGXJ)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factN7DVRVBFJ2J6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factZ3OMV4MAI643)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact5PAJN6NQCITE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factFMR7GXDKZZ4Q)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact4DYSNJXV4JPF))
end TopologyByExample.Slices.WeakSeparation.Witnesses
