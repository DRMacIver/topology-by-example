/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.StandardArens
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardStoneSplit
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TightNovakSeparation
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WeakPPointDeletion
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.MultipleOriginArcs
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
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
public import TopologyByExample.Theorems.SpecializationPairs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TightMore
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem factXA27GF7RIRA6 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem factME7FICEA3D6F : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact7IAIGMVLWS7X : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.Appert)) :=
  propLogicCORQXK33LNME _ _ _ factXA27GF7RIRA6 factME7FICEA3D6F (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-not-almost-discrete» (X := (TopologyByExample.Appert)) (h1 := h1))
theorem fact6J3XAA42QCAQ : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ fact7IAIGMVLWS7X (fun _ ↦ «conditional_rule.locally-path-connected-implies-open-path-components» (X := (TopologyByExample.Appert)))
theorem factSZM7IJ3Y4YDU : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ fact6J3XAA42QCAQ (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Appert)))
theorem factMVDSMBMKGH2F : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem factXS5QADBTJSRP : TopologyByExample.CoherentSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factMVDSMBMKGH2F (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Appert)))
theorem factG2RMWR4NNPVS : T2Space TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact3XCEXMARS2QN : T1Space TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factG2RMWR4NNPVS (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem factSSTB563VXZZJ : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4PF3LVBWGSR7 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factSSTB563VXZZJ (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem factNQE6VLWCWES5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factMVDSMBMKGH2F fact3XCEXMARS2QN fact4PF3LVBWGSR7 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factVQXT77SLGWHF : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factNQE6VLWCWES5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem factUMR7T3QUC5QZ : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem factZXTWZKQ442DB : Countable TopologyByExample.Appert := inferInstance
theorem factJ7SPG2QCYHGH : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factZXTWZKQ442DB (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Appert)))
theorem factXNSCWGK4IAEH : TopologyByExample.CountablyTightSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factJ7SPG2QCYHGH (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Appert)))
theorem factDR63WPV4IIYO : NormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factUMR7T3QUC5QZ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem factSX44SE7N6NV2 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogicXGS5HABBK3YX _ _ _ _ factZXTWZKQ442DB fact3XCEXMARS2QN factDR63WPV4IIYO (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem factQSTU6ASIP5XO : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic5WFBFOOQH3TN _ _ factMVDSMBMKGH2F (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.Appert)))
theorem factDPHU4IORFAVP : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogicMOXRQAPASZVF _ _ _ factQSTU6ASIP5XO factSZM7IJ3Y4YDU (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem factO4AMU7YUZVWS : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factSX44SE7N6NV2 factDPHU4IORFAVP (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem factKSDF7MW5DVBN : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogicB6XQEAJICZUX _ _ _ factMVDSMBMKGH2F fact3XCEXMARS2QN (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem factOPCPJD5PXXDK : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic7P4VMALEVM6E _ _ _ factKSDF7MW5DVBN fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact5QYJZ75K2N2W : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factNQE6VLWCWES5 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem factNCZFTD7IN7GN : ¬(SequentialSpace TopologyByExample.Appert) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKSDF7MW5DVBN fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factD3YO6UBG2BNI : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem factL3LEHUX2GDSY : Countable TopologyByExample.ArensFort := inferInstance
theorem factHQRGXR77UZE6 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem factKPHIZDYNJFO3 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogicHSOW4744KAQM _ _ factHQRGXR77UZE6 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem factDEMD3MDRZOGO : ¬(FirstCountableTopology TopologyByExample.ArensFort) := mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.arensFort_character.ge))
theorem factWMMTS2OQAJE2 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem factBE6S6FKDCXE5 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogicHSOW4744KAQM _ _ factWMMTS2OQAJE2 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact2YBTJNMDV5FL : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic2ONNXVYZFURY _ _ factL3LEHUX2GDSY (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem factNHBZ6KXZV6NH : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem factAK6W56ENR67V : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogicOVQ5B3QYRHE2 _ _ factNHBZ6KXZV6NH (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem factBTET7RTAPWVY : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogicBTI3WTX5LYSO _ _ factDEMD3MDRZOGO (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact2GDASAEY5DHO : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic3OLT7TDJOUCA _ _ _ _ factL3LEHUX2GDSY factNHBZ6KXZV6NH factBTET7RTAPWVY (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensFort)))
theorem fact42IQD6TNLYWF : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem factJKQR76SCROXY : T1Space TopologyByExample.ArensFort :=
  propLogicOVQ5B3QYRHE2 _ _ factNHBZ6KXZV6NH (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact35MSV4HJCVYW : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factD3YO6UBG2BNI factJKQR76SCROXY factKPHIZDYNJFO3 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem factMP3LYMFWA6YE : TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace := TopologyByExample.Develop.arens
theorem fact5UDOMEBJFFOX : T1Space TopologyByExample.ArensSpace :=
  propLogic2ONNXVYZFURY _ _ factMP3LYMFWA6YE (fun _ ↦ «conditional_rule.symmetrizable-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem factC2OUB45TNQ5G : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_sequentiallyDiscreteSpace
theorem fact7GCEYIN6USUV : ¬(TopologyByExample.AnticompactSpace TopologyByExample.ArensSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact5UDOMEBJFFOX factC2OUB45TNQ5G (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.ArensSpace)))
theorem factT6CWQP6BP34X : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact2FEBN43FOOYV : CompletelyRegularSpace TopologyByExample.ArensSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factT6CWQP6BP34X (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.ArensSpace)))
theorem factTRCZQTERYTZA : RegularSpace TopologyByExample.ArensSpace :=
  propLogic2ONNXVYZFURY _ _ fact2FEBN43FOOYV (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ArensSpace)))
theorem factUB7UDRTKQ56F : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factTRCZQTERYTZA (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem factNI6JCRD3DA7Y : Countable TopologyByExample.ArensSpace := inferInstance
theorem factGJTYZCOQVPWG : TopologyByExample.LocallyCountableSpace TopologyByExample.ArensSpace :=
  propLogic2ONNXVYZFURY _ _ factNI6JCRD3DA7Y (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.ArensSpace)))
theorem factTOQYKGVSWVLE : ∀ x : TopologyByExample.ArensSpace, IsGδ ({x} : Set TopologyByExample.ArensSpace) :=
  propLogicNA4FZDH3CX7X _ _ _ factGJTYZCOQVPWG fact5UDOMEBJFFOX (fun _ _ ↦ «conditional_rule.locally-countable-t1-implies-gdelta-points» (X := (TopologyByExample.ArensSpace)))
theorem factPPQV5AFJG2FN : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem factHAJ6EUHASKRY : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogicHSOW4744KAQM _ _ factPPQV5AFJG2FN (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
theorem factR3YLJKEACUF4 : ¬(CountablyCompactSpace TopologyByExample.ArensSpace) :=
  propLogicYUWVSCAYAYTS _ _ _ _ factTRCZQTERYTZA factTOQYKGVSWVLE factHAJ6EUHASKRY (fun _ _ h3 ↦ «conditional_rule.countably-compact-regular-gdelta-points-implies-first-countable» (X := (TopologyByExample.ArensSpace)) (h3 := h3))
theorem factC54DPOPSIUFB : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogicHSOW4744KAQM _ _ factR3YLJKEACUF4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSpace)))
theorem factA43L2DEH6S6S : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact2ZWANFCUBX4H : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factA43L2DEH6S6S (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
theorem factR5QAELSZCNPM : IsGδ (Set.diagonal TopologyByExample.ArensSpace) :=
  propLogicB6XQEAJICZUX _ _ _ factNI6JCRD3DA7Y fact5UDOMEBJFFOX (fun _ _ ↦ «conditional_rule.countable-t1-implies-gdelta-diagonal» (X := (TopologyByExample.ArensSpace)))
theorem factLTCCATHMZA4U : LindelofSpace TopologyByExample.ArensSpace :=
  propLogic2ONNXVYZFURY _ _ factNI6JCRD3DA7Y (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.ArensSpace)))
theorem factL2L5UBLOT2S3 : TopologyByExample.UltraparacompactSpace TopologyByExample.ArensSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factT6CWQP6BP34X factLTCCATHMZA4U (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.ArensSpace)))
theorem factNYC6LDMMTHTG : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogicB6XQEAJICZUX _ _ _ factR5QAELSZCNPM factL2L5UBLOT2S3 (fun h1 _ ↦ «conditional_rule.gdelta-diagonal-ultraparacompact-implies-kc-space» (X := (TopologyByExample.ArensSpace)) (h1 := h1))
theorem factP7SBRPHUJXJ3 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem factMSPJP6JFJVCP : T0Space TopologyByExample.ArensSpace :=
  propLogic2ONNXVYZFURY _ _ factP7SBRPHUJXJ3 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem factDB3O5V2JCNZS : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factT6CWQP6BP34X factMSPJP6JFJVCP (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem factWZPT7ABBVRFB : T2Space TopologyByExample.ArensSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factDB3O5V2JCNZS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem factGLNSDCBCZMHO : TopologyByExample.KCSquare TopologyByExample.ArensSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factWZPT7ABBVRFB (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.ArensSpace)))
theorem factIHHVM4K6OCZ6 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogicBTI3WTX5LYSO _ _ factHAJ6EUHASKRY (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem factPN2JQP4X3SSG : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic3OLT7TDJOUCA _ _ _ _ factNI6JCRD3DA7Y factWZPT7ABBVRFB factIHHVM4K6OCZ6 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem factGTVV37GQAMCQ : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ArensSpace :=
  propLogic2ONNXVYZFURY _ _ factNYC6LDMMTHTG (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)))
theorem factZDGZINGKFVX6 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem factJETZUMMSPDJB : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem factKTKS7KQLGVJY : ¬(TopologyByExample.AnticompactSpace Circle) :=
  propLogicPO62FX7M2V75 _ _ _ factZDGZINGKFVX6 factJETZUMMSPDJB (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (Circle)))
theorem factBWDBZK2R3JOV : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem factWTZG65JWWGJQ : SequentialSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factBWDBZK2R3JOV (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem factBCSK4AP5S37X : TopologyByExample.CountablyTightSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWTZG65JWWGJQ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem factFGOTL4JO656V : CountablyCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem factZBOTCV46LJ37 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem factIY3QLZ5QH3WA : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem factWAWTMTDH57HF : T2Space Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem factWHMKB7MNRVQE : TopologyByExample.KCSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem factVH4JYLMI5ODW : TopologyByExample.KCSquare Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Circle)))
theorem factK6TBV6VPJPSI : LocallyCompactSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem factF4RIIKJRLRUL : RegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem factOVXCWNN4WN4W : T1Space Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h124 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h124
theorem factE5O74DQ6ZXEW : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h125 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem factZQ65EFEVV3MM : TopologyByExample.UniqueSequentialLimitsSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factWHMKB7MNRVQE (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle)))
theorem factM7YDL52BGX7T : CompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.compactSpace
theorem factV3BFXRYHAADE : SigmaCompactSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factM7YDL52BGX7T (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factOUJDI7LOXQKE : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_separableSpace
theorem fact2BMLWC6EQZ4W : ¬(Countable TopologyByExample.CoWeakPPointDeletion) :=
  propLogicHSOW4744KAQM _ _ factOUJDI7LOXQKE (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factL6IAGEWTEG3R : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factV3BFXRYHAADE fact2BMLWC6EQZ4W (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factEYZ5PDFZILLW : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.coherentSpace
theorem factMGKDNQX3R2NN : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_countablyTightSpace
theorem factI3WSELDQ2GES : CountablyCompactSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factM7YDL52BGX7T (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factO42ZVMWOG7OM : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace
theorem fact3UA4PD7QY5GS : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factO42ZVMWOG7OM (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact3ZMJO2IGG4YD : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_kcSpace
theorem factQWEXSLR27UNP : ¬(T2Space TopologyByExample.CoWeakPPointDeletion) :=
  propLogicBTI3WTX5LYSO _ _ fact3ZMJO2IGG4YD (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factMSFFISWBFGSQ : ¬(FirstCountableTopology TopologyByExample.CoWeakPPointDeletion) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3UA4PD7QY5GS factQWEXSLR27UNP (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem fact5ZWCRTQ3K75I : ¬(SequentialSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogicBTI3WTX5LYSO _ _ factMGKDNQX3R2NN (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factPB23P7AA4FMT : ¬(FrechetUrysohnSpace TopologyByExample.CoWeakPPointDeletion) :=
  propLogicHSOW4744KAQM _ _ fact5ZWCRTQ3K75I (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factPWJPCA7KV5XN : ¬(TopologyByExample.KCSquare TopologyByExample.CoWeakPPointDeletion) :=
  propLogicBTI3WTX5LYSO _ _ fact3ZMJO2IGG4YD (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factEUP6TDRAMSBZ : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace
theorem fact5BUPVCUVCXUM : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factO42ZVMWOG7OM (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factDLKAG24ENTED : T1Space TopologyByExample.CoWeakPPointDeletion :=
  propLogicOVQ5B3QYRHE2 _ _ fact5BUPVCUVCXUM (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CoWeakPPointDeletion)))
theorem factKHL7KR6KH3NS : T1Space TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instT1Space
theorem factAKGXPRAXDWCG : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace
theorem factW2OBOCUGCZ37 : ¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan) :=
  propLogicHSOW4744KAQM _ _ factAKGXPRAXDWCG (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem factLURCMJL3IGL5 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factKHL7KR6KH3NS factW2OBOCUGCZ37 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoherentFan)))
theorem factDBFPBHBWNY2Z : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCoherentSpace
theorem fact64GUNWZ5QLYI : CompactSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCompactSpace
theorem fact47VYQNK55IRU : Countable TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.countable
theorem fact33GVBKEX5DBR : TopologyByExample.HereditarilySeparableSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ fact47VYQNK55IRU (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.CoherentFan)))
theorem factSO5ZIGTEFCC2 : TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact33GVBKEX5DBR (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CoherentFan)))
theorem factMBCZSGOIIIFH : CountablyCompactSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ fact64GUNWZ5QLYI (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoherentFan)))
theorem factPAF2CRPVSRU4 : FirstCountableTopology TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instFirstCountableTopology
theorem factA7V66IHYQSDG : FrechetUrysohnSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ factPAF2CRPVSRU4 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CoherentFan)))
theorem factFSVCNR6TH5C4 : ¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan) :=
  propLogicBTI3WTX5LYSO _ _ factW2OBOCUGCZ37 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact7QEVOXDSKFCP : ¬(LocallyCompactSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_locallyCompactSpace
theorem fact42QTYMPYIJMW : SequentialSpace TopologyByExample.CoherentFan :=
  propLogic2ONNXVYZFURY _ _ factA7V66IHYQSDG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoherentFan)))
theorem factYC2BHW4DENLD : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan) :=
  propLogicHSOW4744KAQM _ _ factAKGXPRAXDWCG (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem factJ3BKGGOMDT6E : ¬(T2Space TopologyByExample.CoherentFan) :=
  propLogicBTI3WTX5LYSO _ _ factW2OBOCUGCZ37 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem factEYN4I7ULU56S : TotallyDisconnectedSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.totallyDisconnectedSpace
theorem factOZEB4ZALXPJN : T1Space TopologyByExample.CollapsedSpine.Compactification :=
  propLogicOVQ5B3QYRHE2 _ _ factEYN4I7ULU56S (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem factPNMJGFQZ3ZAH : CompactSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.compactSpace
theorem factWBR4XTR3WA5S : ¬(T2Space TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_t2Space
theorem factVTASVUE6QBZL : ¬(TopologyByExample.KCSquare TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicZZGHTQPGM6GV _ _ _ factPNMJGFQZ3ZAH factWBR4XTR3WA5S (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact7FW2KZBICWVF : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicNDFIW4KYMVYV _ _ _ factOZEB4ZALXPJN factVTASVUE6QBZL (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem factYQ7EF2LPRHJW : TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.kcSpace
theorem factD2ODU3XFKLRT : TopologyByExample.CoherentSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogicOVQ5B3QYRHE2 _ _ factYQ7EF2LPRHJW (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem factT6YRUZXJGXQE : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification) := TopologyByExample.CollapsedSpine.not_countablyTightSpace
theorem factNJVATIHYWGES : CountablyCompactSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic2ONNXVYZFURY _ _ factPNMJGFQZ3ZAH (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem factPKGZP4EKUJ3T : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic2ONNXVYZFURY _ _ factYQ7EF2LPRHJW (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact7D67PBWMZ47Q : ¬(FirstCountableTopology TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factPKGZP4EKUJ3T factWBR4XTR3WA5S (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem factXKB2XUS6IGI6 : ¬(SequentialSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicBTI3WTX5LYSO _ _ factT6YRUZXJGXQE (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem factAFF5CTJPGJEA : ¬(FrechetUrysohnSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogicHSOW4744KAQM _ _ factXKB2XUS6IGI6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact2ENJHCVOFW76 : TopologyByExample.WellFilteredSpace TopologyByExample.CollapsedSpine.Compactification :=
  propLogic2ONNXVYZFURY _ _ factYQ7EF2LPRHJW (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem fact7NVWATPJONUF : ¬(LocallyCompactSpace TopologyByExample.CollapsedSpine.Compactification) :=
  propLogic6HZANLTP7APJ _ _ _ _ _ factOZEB4ZALXPJN fact2ENJHCVOFW76 factD2ODU3XFKLRT factWBR4XTR3WA5S (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)))
theorem factM5UFPETHNGH5 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification := TopologyByExample.CollapsedSpine.sequentiallyDiscreteSpace
theorem factZK7QWEKDPNIF : SigmaCompactSpace TopologyByExample.CrossFan := TopologyByExample.MediumCluster1MainClosures.CrossFan.sigmaCompactSpace
theorem factNBQWWIPIIESY : ¬(∀ S : Set (Set TopologyByExample.CrossFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CrossFan.not_ccc
theorem factOHN66PIPHB57 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CrossFan) :=
  propLogicBTI3WTX5LYSO _ _ factNBQWWIPIIESY (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CrossFan)))
theorem factBGFBWELIAN3K : ¬(Countable TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factOHN66PIPHB57 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CrossFan)))
theorem factPHPIKSXMJFRL : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZK7QWEKDPNIF factBGFBWELIAN3K (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CrossFan)))
theorem factRTFUNHT5CE3P : ¬(CountablyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_countablyCompactSpace
theorem factPEZDQN7TWYOS : ¬(CompactSpace TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factRTFUNHT5CE3P (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CrossFan)))
theorem factTA6DZEQZKHY6 : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace
theorem factOLMNWPXWW7LW : SequentialSpace TopologyByExample.CrossFan :=
  propLogic2ONNXVYZFURY _ _ factTA6DZEQZKHY6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CrossFan)))
theorem factAPLFSVNDWEOY : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan :=
  propLogicOVQ5B3QYRHE2 _ _ factOLMNWPXWW7LW (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CrossFan)))
theorem factBGU3YBAWTDMI : ¬(WeaklyLocallyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.MediumCluster1MainClosures.CrossFan.not_weaklyLocallyCompactSpace
theorem factR2N4QRNIW3J2 : ¬(DiscreteTopology TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factBGU3YBAWTDMI (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CrossFan)))
theorem fact7OKIH5AW7WHO : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare
theorem factRGUYLLXXUIXZ : TopologyByExample.KCSpace TopologyByExample.CrossFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact7OKIH5AW7WHO (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CrossFan)))
theorem factTQMQKVCTXB7B : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan :=
  propLogic2ONNXVYZFURY _ _ factRGUYLLXXUIXZ (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CrossFan)))
theorem factZ2I2K6HPIHNT : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space
theorem factJDTWHRIDF4FV : ¬(FirstCountableTopology TopologyByExample.CrossFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTQMQKVCTXB7B factZ2I2K6HPIHNT (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CrossFan)))
theorem factYUMMAAXPQYKM : ¬(LocallyCompactSpace TopologyByExample.CrossFan) :=
  propLogicHSOW4744KAQM _ _ factBGU3YBAWTDMI (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CrossFan)))
theorem fact63B2PFLPZWFN : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factTA6DZEQZKHY6 factR2N4QRNIW3J2 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CrossFan)))
theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h222 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h222
  (by
    let X := ℕ
    let h_infinite := h222
    exact (Infinite.not_finite))
theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h225 : Countable ℕ := inferInstance
  let : Countable ℕ := h225
  (by
    let X := ℕ
    let h_countable := h225
    exact (inferInstance))
theorem factAXLUVNBQBBT5 : LindelofSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem factYNZJ2RJSQ7MD : ¬(CountablyCompactSpace ℕ) :=
  propLogic7P4VMALEVM6E _ _ _ factAXLUVNBQBBT5 factVFGF4EY7LHEF (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem factQUSCBL7LVETD : TopologyByExample.LocallyInjectivelyPathConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact2XHWSS6LAT5I : LocallyPathConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factQUSCBL7LVETD (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem factWZDX46OM3B3B : TopologyByExample.LocalHomotopy.OpenPathComponents (ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact2XHWSS6LAT5I (fun _ ↦ «conditional_rule.locally-path-connected-implies-open-path-components» (X := (ℕ)))
theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem factBDRKDOJASCVW : ZeroDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact653MRF5ZY6ZJ : T0Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem factELKY6ICUKC7W : TotallySeparatedSpace ℕ :=
  propLogicILAKSUV5ZV37 _ _ _ factBDRKDOJASCVW fact653MRF5ZY6ZJ (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem factIR7DZ34OXLAK : TopologyByExample.ScottTopologySpace ℕ :=
  propLogicB6XQEAJICZUX _ _ _ factWZDX46OM3B3B factELKY6ICUKC7W (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-scott» (X := (ℕ)) (h1 := h1))
theorem factBXZOLCVQPEGA : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.anticompactSpace
theorem factRSZ3PSVCYPRG : TopologyByExample.CoherentSpace TopologyByExample.DoubleNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factBXZOLCVQPEGA (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factGHJ35AVB2T26 : T1Space TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.t1Space
theorem factUZUPQGS4L77P : TopologyByExample.KCSquare TopologyByExample.DoubleNovak.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factGHJ35AVB2T26 factBXZOLCVQPEGA (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factAUNEO7H5X6DT : ¬(T2Space TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_t2Space
theorem factDIJYPGFYCIOQ : ¬(CompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factUZUPQGS4L77P factAUNEO7H5X6DT (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factEXZYSPJ6T2TG : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_countablyTightSpace
theorem factE47HW5CI64XI : ¬(SequentialSpace TopologyByExample.DoubleNovak.Space) :=
  propLogicBTI3WTX5LYSO _ _ factEXZYSPJ6T2TG (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleNovak.Space)))
theorem fact27EM4EJ52ASY : ¬(FrechetUrysohnSpace TopologyByExample.DoubleNovak.Space) :=
  propLogicHSOW4744KAQM _ _ factE47HW5CI64XI (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factP526IPBTSXMQ : ¬(FirstCountableTopology TopologyByExample.DoubleNovak.Space) :=
  propLogicHSOW4744KAQM _ _ fact27EM4EJ52ASY (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factNL3GGITARWCD : TopologyByExample.KCSpace TopologyByExample.DoubleNovak.Space :=
  propLogicB6XQEAJICZUX _ _ _ factBXZOLCVQPEGA factGHJ35AVB2T26 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factREOX7IKOXJH3 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factBXZOLCVQPEGA (fun _ ↦ «conditional_rule.anticompact-implies-well-filtered» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factFFLK5HHDBS4O : ¬(LocallyCompactSpace TopologyByExample.DoubleNovak.Space) :=
  propLogic6HZANLTP7APJ _ _ _ _ _ factGHJ35AVB2T26 factREOX7IKOXJH3 factRSZ3PSVCYPRG factAUNEO7H5X6DT (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factPIQO4636ZW4P : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factNL3GGITARWCD (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleNovak.Space)))
theorem factQIVOUWLSPEUP : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace
theorem factQJJWJDAJZCJ2 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicHSOW4744KAQM _ _ factQIVOUWLSPEUP (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factY3EWVLQHESMA : CompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.compactSpace
theorem factON5SYXJG4UJH : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleUltra_tightness))
theorem factTYHCER237IRE : CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic2ONNXVYZFURY _ _ factY3EWVLQHESMA (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factH4NWBPCWMPAW : T1Space TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.t1Space
theorem fact756WXJ6FXYVI : ¬(∀ x : TopologyByExample.DoubleUltrafilter.Space, IsGδ ({x} : Set TopologyByExample.DoubleUltrafilter.Space)) := fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleUltra_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
theorem factZU3Q6LKW7JMS : ¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factH4NWBPCWMPAW fact756WXJ6FXYVI (fun _ _ ↦ «conditional_rule.first-countable-t1-implies-gdelta-points» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factL57FTUEJIG7I : ¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factON5SYXJG4UJH (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact4CQQHNNNQVZH : ¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicHSOW4744KAQM _ _ factL57FTUEJIG7I (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factHNUVQXJBPR6U : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQIVOUWLSPEUP (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factMU3Z75X3HN4G : ¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHNUVQXJBPR6U (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factUE36E6TTKEI2 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.locallyCompactSpace
theorem factLGJZ64WWUPCK : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
theorem factKNYI5WKVRBRH : ¬(T2Space TopologyByExample.DoubleUltrafilter.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHNUVQXJBPR6U (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factHYMQSL4GJM5F : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic2ONNXVYZFURY _ _ factLGJZ64WWUPCK (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem factMRGJWBC45D5O : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factJSBGQF45HAZ6 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factMRGJWBC45D5O (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factOUNDMQSGEZZB : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h290 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h290
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h290
    exact (not_countable))
theorem factBNF3JMB5BOTS : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factJSBGQF45HAZ6 factOUNDMQSGEZZB (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factZNUEUXGT7P3M : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factBNF3JMB5BOTS («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factFH7UPCXXE4IB : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h296 : Finite Bool := inferInstance
  let : Finite Bool := h296
  (by
    let X := Bool
    let h_finite := h296
    exact (inferInstance))
theorem factDQORMFDCDOSA : CompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem factCWQN66X35RGP : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factMRGJWBC45D5O factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factPXPO3DXUVYN7 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factG7FXEVAEKDH4 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factPXPO3DXUVYN7 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factVVKY466BORV7 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factG7FXEVAEKDH4 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factACYFRL2FQWXT : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factVVKY466BORV7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factEPPX6XKDR4HU : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factACYFRL2FQWXT (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem factMQXG2BPADBHX : TopologyByExample.CWComplexSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
theorem factAOF6QT7SNXS6 : SequentialSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMQXG2BPADBHX (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
theorem factV5B3WBALOVH7 : TopologyByExample.CountablyTightSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factAOF6QT7SNXS6 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact4MXIWDIUEE4V : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factEPPX6XKDR4HU factV5B3WBALOVH7 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factUN7KWH5ZKX4C : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factMRGJWBC45D5O (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact4DDW7XSJ2FJN : CountablyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDQORMFDCDOSA (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact5BE3QQSJYVQQ : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factUN7KWH5ZKX4C fact4DDW7XSJ2FJN («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factFTT4A2X52POO : FirstCountableTopology Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem factRV5FZAXZ52YJ : FrechetUrysohnSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factFTT4A2X52POO (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact5CYEVUA4MEYJ : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factVVKY466BORV7 factRV5FZAXZ52YJ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factKHB5YXSYESBB : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factPXPO3DXUVYN7 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factV3T5MJ2B6EEB : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factKHB5YXSYESBB (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factZPWJHLIODKBR : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem factDVIQFRYLBBPB : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZPWJHLIODKBR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factRGHPRULUKBQZ : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact5ISUPKXLX2DH : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicHSOW4744KAQM _ _ factRGHPRULUKBQZ (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact4ATFUJOWE7MW : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35ABAMOZBBM3 _ _ _ factDVIQFRYLBBPB fact5ISUPKXLX2DH (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factHFOLYX6PXSIF : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicYBXLQPAK6EFF _ _ _ factV3T5MJ2B6EEB fact4ATFUJOWE7MW (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factURANLNUFDOJQ : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factHFOLYX6PXSIF («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact5DJWZLU455TW : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h351 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h351
  have h352 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h351
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h352
  have h353 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h351
    let h_nontrivial := h352
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h353
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h351
    let h_nontrivial := h352
    let h_nonempty := h353
    exact (inferInstance))
theorem fact4LP54FY4YGVE : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact5DJWZLU455TW (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factK4LAMM77I6I6 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicECFLC7Y7R4XN _ _ _ _ _ factMRGJWBC45D5O fact4LP54FY4YGVE factG7FXEVAEKDH4 factOUNDMQSGEZZB (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factBSQGNYY7XBAN : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicZZGHTQPGM6GV _ _ _ factMRGJWBC45D5O factK4LAMM77I6I6 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factKAZ5PXFJ76WG : ¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factBSQGNYY7XBAN («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factNMCKAAZNX6YO : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factPXPO3DXUVYN7 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factGPNRJDCK5KFE : AlexandrovDiscrete Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem factVMBVCLNHS643 : LocallyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGPNRJDCK5KFE (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem factBZMFL7VBRMKF : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factNMCKAAZNX6YO factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factXALJ3UCS54XK : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic4VMYNYUZUSO5 _ _ _ factACYFRL2FQWXT factAOF6QT7SNXS6 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factFZPCOER6U6BD : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factIUAK4XPLF6VH : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicB6XQEAJICZUX _ _ _ factMRGJWBC45D5O factFZPCOER6U6BD (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factFSUTALD47L2Y : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factOUNDMQSGEZZB (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factFMK7E64LQT6K : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factIUAK4XPLF6VH factFSUTALD47L2Y (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factMJ55B2HGRV27 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factFMK7E64LQT6K («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factW6ZHWGC7QQYW : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5WFBFOOQH3TN _ _ fact5DJWZLU455TW (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factZNHBCYACZYT5 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35ABAMOZBBM3 _ _ _ factPXPO3DXUVYN7 factW6ZHWGC7QQYW (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem factBHNYYG5N7UCP : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factZNHBCYACZYT5 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factQU4HUOPJXPIE : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factK4LAMM77I6I6 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factYGDQBM64QDZG : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factZNHBCYACZYT5 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact64ZEVVSTLOJK : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogicLPSBYM6D73SM _ _ _ factYGDQBM64QDZG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem factRC3FUE2NFOHG : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem factQ2PSBNNKKGWI : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factAEOQW4B4QPH7 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact7REO7X5VBPRO : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factAEOQW4B4QPH7 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factHAZ44ZT2Z2NG : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQ2PSBNNKKGWI fact7REO7X5VBPRO (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factBXZE7NGBNAYX : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem factKUKCSCERBFJS : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factQWKCPFDIPXQP : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factKUKCSCERBFJS (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factVLPGSHHQMWD3 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem factTEJQOTZ3D6ZQ : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVLPGSHHQMWD3 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact7MVMRALPLNRM : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factTNUGHZRTCVX6 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem factRYLFTEEO3W5O : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBXZE7NGBNAYX factTNUGHZRTCVX6 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factNYM7LZU4CV6S : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem factEIF6WO4HPCG6 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factNYM7LZU4CV6S (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factLC7RDTSE3FWF : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factHSQZJWMFY3TS : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factBXZE7NGBNAYX factLC7RDTSE3FWF (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factRMX5KNSY5QWS : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factHSQZJWMFY3TS factLC7RDTSE3FWF (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factUWOM2CZDALP3 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem factRA7XJQW73JG6 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factRC3FUE2NFOHG factUWOM2CZDALP3 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factITQXECPRCPI5 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factRA7XJQW73JG6 factRYLFTEEO3W5O (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact7GPQMHMZ2FWU : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact2IYCFLSKQY3X : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factKUKCSCERBFJS (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact7ZPYWRBO3O65 : Countable (WithTopology Bool ⊤) := inferInstance
theorem factGWYDRVQFV4XW : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h423 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h423
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h423
    exact (not_subsingleton X))
theorem factZ2Z4UDIYFF3A : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7ZPYWRBO3O65 factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factRQFGPQYVMOHX : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact46PGOCFSARTJ : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factRQFGPQYVMOHX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem factYAKHD3O6Y4ON : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factPG3ZXG4WNWDW : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factKCJH4DMAGQGF : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ factPG3ZXG4WNWDW factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factJ3AP5W254AIC : Finite (WithTopology Bool ⊤) :=
  propLogicM2RSJAKNBKPA _ _ _ fact46PGOCFSARTJ factKCJH4DMAGQGF (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
theorem factSAH5LEWGYR3K : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factKCJH4DMAGQGF (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact5YV6SULIHT5J : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factSAH5LEWGYR3K (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem factRANPWI2JA3R3 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ fact5YV6SULIHT5J (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem factU7F6GJE6BOPP : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem factOVDU2AATGVRE : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factU7F6GJE6BOPP factZ2Z4UDIYFF3A (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem factXFJJY3DYJ6XP : ¬(TopologyByExample.KCSquare (WithTopology Bool ⊤)) :=
  propLogicZZGHTQPGM6GV _ _ _ factYAKHD3O6Y4ON factOVDU2AATGVRE (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (WithTopology Bool ⊤)))
theorem factOHP47VQPNPJK : ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h446 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h446
  (by
    let I := Bool
    let h_nontrivial := h446
    exact (TopologyByExample.not_injectivelyPathConnectedSpace_lineWithOrigins))
theorem factLOEXBYRG2VHU : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem factNBO5YZ3F662U : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h450 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h450
  have h451 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h450
    exact (inferInstance))
  let : Nonempty Bool := h451
  (by
    let I := Bool
    let h_nontrivial := h450
    let h_nonempty := h451
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem factPDIS6EVC2TD4 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factNBO5YZ3F662U (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factUT47LE5YPJP6 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factPDIS6EVC2TD4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factEAAIRKGEIYQN : SecondCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  have h457 : Finite Bool := inferInstance
  let : Finite Bool := h457
  have h458 : Countable Bool := (by
    let I := Bool
    let h_finite := h457
    exact (inferInstance))
  let : Countable Bool := h458
  (by
    let I := Bool
    let h_finite := h457
    let h_countable := h458
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
theorem factFRYXDU4TDRTZ : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factEAAIRKGEIYQN (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact23ATKOJBE77U : TopologyByExample.CountablyTightSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factFRYXDU4TDRTZ (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factDBVCKUTQG4GR : FirstCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
theorem factZ45NKFSYRCGF : FrechetUrysohnSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic2ONNXVYZFURY _ _ factDBVCKUTQG4GR (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factLLNJ35IC6ROZ : ¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factLOEXBYRG2VHU (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factH6R4EFPBWHCJ : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins Bool) ℝ :=
  (by
    let I := Bool
    exact (TopologyByExample.LocalModels.line_origins))
theorem factAMOX566ICW6G : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h469 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h469
  (by
    let I := Bool
    let h_nontrivial := h469
    exact (TopologyByExample.LineWithOrigins.not_semiregularSpace))
theorem factFAETFYZVB4Q2 : ¬(TopologyByExample.KCSquare (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicPO62FX7M2V75 _ _ _ factH6R4EFPBWHCJ factAMOX566ICW6G (fun _ h2 ↦ «conditional_rule.kc-square-locally-one-euclidean-implies-semiregular» (X := (TopologyByExample.LineWithOrigins Bool)) (h2 := h2))
theorem factLLXOBXNNHAVC : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact2FOQNSPIYQ7F : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem factJBTCPEXFNIAL : SequentialSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic2ONNXVYZFURY _ _ factZ45NKFSYRCGF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factYQP7SNJRA4WB : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem factZQZ54IRGLDTG : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact2FOQNSPIYQ7F factOHP47VQPNPJK (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factC2G3VPR4RUIB : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic35ABAMOZBBM3 _ _ _ factDBVCKUTQG4GR factZQZ54IRGLDTG (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factU3GB6ULNG6PR : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
theorem factDIAN5KLJY6EM : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHRVL7DIBQ5TE : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h483 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h482 : T2Space TopologyByExample.OpenLongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) factDIAN5KLJY6EM h483
    exact h482
theorem factUNCEYRTH5C7K : T1Space TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem factQ74HLNCGXS6H : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem factAGN26JBZK2DK : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem factTR3I34IEQ3RQ : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogicYBXLQPAK6EFF _ _ _ factQ74HLNCGXS6H factAGN26JBZK2DK (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem factNHUPBJ6KSZDK : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicTEVUGE4BC52B _ _ _ factUNCEYRTH5C7K factTR3I34IEQ3RQ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem factE763N4FKNJ4K : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
theorem factPKUXGHPLNBNU : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factE763N4FKNJ4K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factD64NVSAAUUNU : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicKYWSBY647C7G _ _ factUNCEYRTH5C7K («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact3SJ6XSWWM6IA : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem factJQVBATZEF2AA : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem factTBLMNH7WPGHU : ¬(Finite TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ factJQVBATZEF2AA (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem factAIFIQNAC3BXP : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3SJ6XSWWM6IA factTBLMNH7WPGHU (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem factDVFQL6HYMVEY : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factT3ADRE6ICM3C : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h498 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h497 : CompletelyNormalSpace TopologyByExample.LongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) factDVFQL6HYMVEY h498
    exact h497
theorem factYEZA6BJT2KIO : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factT3ADRE6ICM3C (fun _ ↦ «conditional_rule.completely-normal-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact6KEQ3QSRHBQB : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem factCZTIVE3B7QKK : PreconnectedSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KEQ3QSRHBQB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact2ML4HJ65INST : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem factOFX6BM46PN5P : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic2ONNXVYZFURY _ _ fact2ML4HJ65INST (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem factYFQYRULYNLNE : SequentialSpace TopologyByExample.LongRay :=
  propLogic2ONNXVYZFURY _ _ factOFX6BM46PN5P (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem factFUCKOBNC3I65 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factYFQYRULYNLNE (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem factV57I7D3BVCGR : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact3SJ6XSWWM6IA (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJ2FL5GYVFVZF : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h512 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h511 : T2Space TopologyByExample.LongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) factDVFQL6HYMVEY h512
    exact h511
theorem fact6L4W33OSCQNR : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factAMM3WOYIQXUO : LocallyCompactSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h515 : (PreconnectedSpace TopologyByExample.LongRay) → (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (LocallyCompactSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.LongRay := h1
      first
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace TopologyByExample.LongRay)
      | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace TopologyByExample.LongRay)
    have h514 : LocallyCompactSpace TopologyByExample.LongRay := propLogicVXPYTCAQVOBL (PreconnectedSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (LocallyCompactSpace TopologyByExample.LongRay) factCZTIVE3B7QKK factDVFQL6HYMVEY h515
    exact h514
theorem factIREOCIXPX6NF : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact3SJ6XSWWM6IA factTBLMNH7WPGHU (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem factU54EA26I3X4O : T1Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem factSPENSDOJV2B5 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay :=
  propLogic2ONNXVYZFURY _ _ fact6L4W33OSCQNR (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LongRay)))
theorem factXAM3DCKAGOBR : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_coherentSpace
theorem factOWOE3XQ2IAJK : ¬(TopologyByExample.AnticompactSpace TopologyByExample.MultiFan) :=
  propLogicHSOW4744KAQM _ _ factXAM3DCKAGOBR (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem factF2BCYRGBHY5T : CompactSpace TopologyByExample.MultiFan := TopologyByExample.MultiFan.instCompactSpace
theorem fact3JWE63GR2GYD : Countable TopologyByExample.MultiFan := TopologyByExample.MultiFan.countable
theorem fact2TOESBMTZHXN : TopologyByExample.HereditarilySeparableSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ fact3JWE63GR2GYD (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.MultiFan)))
theorem factYOASZGDLHPCT : TopologyByExample.CountablyTightSpace TopologyByExample.MultiFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact2TOESBMTZHXN (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.MultiFan)))
theorem factRL2Z4GLIPFLY : CountablyCompactSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ factF2BCYRGBHY5T (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MultiFan)))
theorem factI4E6IIJ7ZKE5 : FirstCountableTopology TopologyByExample.MultiFan := TopologyByExample.MultiFan.instFirstCountableTopology
theorem factQHV3JTA7YOXH : FrechetUrysohnSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ factI4E6IIJ7ZKE5 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MultiFan)))
theorem factGXM6VI47M3TB : ¬(TopologyByExample.KCSpace TopologyByExample.MultiFan) :=
  propLogicBTI3WTX5LYSO _ _ factXAM3DCKAGOBR (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MultiFan)))
theorem factHCRUBPPGOAH5 : ¬(TopologyByExample.KCSquare TopologyByExample.MultiFan) :=
  propLogicBTI3WTX5LYSO _ _ factGXM6VI47M3TB (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem factQZVQ47GSFBXK : ¬(LocallyCompactSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_locallyCompactSpace
theorem factOAQSWAKX754B : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan := TopologyByExample.MediumCluster3MainClosures.multiFan_scatteredSpace
theorem fact3YFKN7UNXUZF : SequentialSpace TopologyByExample.MultiFan :=
  propLogic2ONNXVYZFURY _ _ factQHV3JTA7YOXH (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MultiFan)))
theorem factHFP3JZQ3GJ4B : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MultiFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOAQSWAKX754B factOWOE3XQ2IAJK (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.MultiFan)))
theorem factAYXJTH4IA6D4 : T1Space TopologyByExample.MultiFan := TopologyByExample.MultiFan.instT1Space
theorem factZJBGAOZGXVTN : ¬(T2Space TopologyByExample.MultiFan) :=
  propLogicBTI3WTX5LYSO _ _ factGXM6VI47M3TB (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MultiFan)))
theorem factUO5JGNIRVP74 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) :=
  propLogic35ABAMOZBBM3 _ _ _ factI4E6IIJ7ZKE5 factZJBGAOZGXVTN (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.MultiFan)))
theorem factTUBW6C6GHV7H : TopologicalSpace.NoetherianSpace TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.noetherianSpace
theorem factOO2NQASEZXTQ : PrespectralSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factTUBW6C6GHV7H (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factBZJSLFKDJAVM : Countable TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.countable
theorem factIFU6EGBP6SHN : TopologyByExample.HereditarilySeparableSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic2ONNXVYZFURY _ _ factBZJSLFKDJAVM (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factVM3IHNA7RER4 : TopologyByExample.CountablyTightSpace TopologyByExample.NoetherianMAD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIFU6EGBP6SHN (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factZ3JRNHWQW4BB : ¬(SequentialSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.NoetherianMAD.not_sequentialSpace
theorem factEC6AXT7B3WQ5 : ¬(FrechetUrysohnSpace TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factZ3JRNHWQW4BB (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factI2LCBSDFCM6W : ¬(FirstCountableTopology TopologyByExample.NoetherianMAD.Space) :=
  propLogicHSOW4744KAQM _ _ factEC6AXT7B3WQ5 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem factVBDBNNSAJO4U : LocallyCompactSpace TopologyByExample.NoetherianMAD.Space :=
  propLogic2ONNXVYZFURY _ _ factOO2NQASEZXTQ (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)))
theorem fact6Z42ATX3NRRR : T1Space TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.t1Space
theorem fact6WPDGSTOH6XN : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.anticompactSpace
theorem factAOUNWMOXIWUW : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityLessThanContinuum
theorem factQVEYDXRIXUST : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityContinuum
theorem factP2IDUTEYRSR3 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) :=
  propLogicNBUBIG26CRZ5 _ _ _ factAOUNWMOXIWUW factQVEYDXRIXUST (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.NovakSpace.Carrier)) (h1 := h1) (h2 := h2))
theorem fact4XLDXFVAOWJZ : TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2ONNXVYZFURY _ _ fact6WPDGSTOH6XN (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factIVMWUZUDFV36 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem factWLNEIK6VD3PR : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogicHSOW4744KAQM _ _ factIVMWUZUDFV36 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact4QR373YNZ3VP : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact4MLO7JSGTOLD : ∀ S : Set (Set TopologyByExample.NovakSpace.Carrier), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact4QR373YNZ3VP (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factER6MPWL3VQ5M : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countablyTightSpace
theorem factXUETBPPR5ZK4 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem factYT3UDQF5PEWZ : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem factMCJOADYL7PFF : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem factQ2VH4N27JPK3 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogicACVFWZZZLADW _ _ _ _ factMCJOADYL7PFF fact4MLO7JSGTOLD factP2IDUTEYRSR3 (fun _ h2 _ ↦ «conditional_rule.first-countable-ccc-hausdorff-cardinality» (X := (TopologyByExample.NovakSpace.Carrier)) (h2 := h2))
theorem fact5T5CQYE5CMMU : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogicBTI3WTX5LYSO _ _ factER6MPWL3VQ5M (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factDBAOQKYJF2O5 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogicHSOW4744KAQM _ _ fact5T5CQYE5CMMU (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factNDFQR2IQAQEK : TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factMCJOADYL7PFF (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factM6EHMKDC7VNU : TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factMCJOADYL7PFF (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factZRVCZ5GILNIN : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem factXSM2ICWFVGOG : ¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogicHSOW4744KAQM _ _ factZRVCZ5GILNIN (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact6JIB6S4MMBAL : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogicB6XQEAJICZUX _ _ _ factYT3UDQF5PEWZ factMCJOADYL7PFF (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factQSXSVQL6BMAJ : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factMCJOADYL7PFF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem factPRB4KIMGKBWB : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2ONNXVYZFURY _ _ factNDFQR2IQAQEK (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h584 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h584
  have h583 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h584
    exact (inferInstance))
  exact h583
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionF637V35DXUHK : Nonempty (WithTopology Bool ⊤) := by
  have h587 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h587
  have h586 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h587
    exact (inferInstance))
  exact h586
theorem factUMWJP3BC2PW6 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h585 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h588 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact2PO27C7UJHG3 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem factQDPCZTQTYJAX : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact2PO27C7UJHG3 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem factS74JABCRE3RR : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factQDPCZTQTYJAX (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem factGL4EX5AGHYFY : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h595 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factYNZJ2RJSQ7MD («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact5SYPHLUR7BIO : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h598 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h599 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOPB6HJ3EFHA4 _ _ _ factRANPWI2JA3R3 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact5KASPFVMCWP5 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  have _h602 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h603 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factXFJJY3DYJ6XP («conditional_rule.product-kc-square» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact3NF4ZBAYYLBI : TopologyByExample.ScottTopologySpace (ℕ × WithTopology Bool ⊤) :=
  have _h606 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h607 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicY3TJ2CSFXRAQ _ _ _ _ _ factIR7DZ34OXLAK factJ3AP5W254AIC («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factRZ6D2UPSSEI6 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicVXPYTCAQVOBL _ _ _ fact2PO27C7UJHG3 fact3NF4ZBAYYLBI (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem factGZMDAKJ2SFR7 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h612 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h613 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factLIX4SJUFHPHB : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h616 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h617 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factSCMXR2PX2JVO : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h620 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h621 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ fact5YV6SULIHT5J («conditional_rule.product-unique-sequential-limits» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factT27H2U5S2QYM : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogicKYWSBY647C7G _ _ factJKQR76SCROXY («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem factZZA6VJ7TL4ID : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem factO2I25OERMAPY : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factT27H2U5S2QYM factZZA6VJ7TL4ID (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem factDRYAHW3W2IH7 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogicOIS37JTDJG7Z _ _ _ _ _ _ _ _ _ _ factNHBZ6KXZV6NH («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem factJK3OWAST366I : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem factMET575NHGGWL : TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogicKYWSBY647C7G _ _ fact2YBTJNMDV5FL («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem factQ5HQWZMTMN4I : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogicOVQ5B3QYRHE2 _ _ factMET575NHGGWL (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact5AA23YSIM3WA : CountablyCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic2ONNXVYZFURY _ _ factJK3OWAST366I (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem factYODMIJ62T6OV : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) := mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.opc_arensFort_character.ge))
theorem factDGELAEDQBNEJ : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogicFMFBO3QBI4TO _ _ factBE6S6FKDCXE5 («conditional_rule.one-point-compactification-frechet-urysohn-reflection» (X := (TopologyByExample.ArensFort)))
theorem factUTW3XGP3ZZDZ : ¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort)) :=
  propLogicBTI3WTX5LYSO _ _ factZZA6VJ7TL4ID (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (OnePoint TopologyByExample.ArensFort)))
theorem factHWRK3F4QSMKT : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogicL35XBUOU4PSN _ _ _ _ _ _ _ _ _ _ fact2GDASAEY5DHO («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem factBY6M2BNOUMN5 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogicKYWSBY647C7G _ _ fact42IQD6TNLYWF («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
theorem factUFNCET4A3VTI : ¬(SequentialSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogicFMFBO3QBI4TO _ _ factWMMTS2OQAJE2 («conditional_rule.one-point-compactification-sequential-reflection» (X := (TopologyByExample.ArensFort)))
theorem factWK2FGM4PTPYF : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBY6M2BNOUMN5 factO2I25OERMAPY (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact7JDXZC3OIBBZ : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogicBG5G355GBDRN _ _ _ fact35MSV4HJCVYW («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem factFQLI3P7SOETA : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogicDA662PRTXB2T _ _ factAK6W56ENR67V («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensFort)))
theorem fact4H27NW7CKQTJ : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem factHV5EBVTKVIGZ : FirstCountableTopology ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem factRVAMTTVJRMPG : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem factLHNDMJ4TZGKV : ¬(LocallyCompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factWFSVJVDHXO6M : ¬(AlexandrovDiscrete ℚ) :=
  propLogicHSOW4744KAQM _ _ factLHNDMJ4TZGKV (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem factF2LVKEHW5W3X : TopologyByExample.HasNontrivialConvergentSequence ℚ :=
  propLogicOW3YLCBCYJKC _ _ _ factHV5EBVTKVIGZ factWFSVJVDHXO6M (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := (ℚ)) (h2 := h2))
theorem factDZH5DGAR47TZ : TopologyByExample.HasNontrivialConvergentSequence (OnePoint ℚ) :=
  propLogicOVQ5B3QYRHE2 _ _ factF2LVKEHW5W3X (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (ℚ)))
theorem factLAAB4M5NH3U2 : ¬(TopologyByExample.AnticompactSpace (OnePoint ℚ)) :=
  propLogic2LID34P6SCUI _ _ factDZH5DGAR47TZ (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (OnePoint ℚ)))
theorem factSBGRYH22XIHE : T2Space ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem factNAJ63754SJRP : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogicOIS37JTDJG7Z _ _ _ _ _ _ _ _ _ _ factSBGRYH22XIHE («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem factWMPNRVXQ2UIL : CompactSpace (OnePoint ℚ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem factIOIFS2JGTX7N : FrechetUrysohnSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.frechet
theorem factO7MYISJEPZU6 : SequentialSpace (OnePoint ℚ) :=
  propLogic2ONNXVYZFURY _ _ factIOIFS2JGTX7N (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint ℚ)))
theorem factLBFDNB5H35SY : TopologyByExample.CountablyTightSpace (OnePoint ℚ) :=
  propLogicOVQ5B3QYRHE2 _ _ factO7MYISJEPZU6 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint ℚ)))
theorem factTHHTKWQCMWS4 : ¬(CompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factPKIYVO6ML3D5 : ¬(DiscreteTopology (OnePoint ℚ)) :=
  propLogicAHLBXSEGHYIE _ _ factTHHTKWQCMWS4 («conditional_rule.one-point-compactification-not-discrete» (X := (ℚ)))
theorem fact4CFCDJHFJDYE : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic5Y3DNIZ7PJOH _ _ _ _ _ _ _ _ _ _ factSBGRYH22XIHE factHV5EBVTKVIGZ («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem factKFYERT5SGVZQ : ¬(T2Space (OnePoint ℚ)) :=
  propLogicBG5G355GBDRN _ _ _ factRVAMTTVJRMPG («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem factSLOPJC4XDWAE : ¬(TopologyByExample.KCSquare (OnePoint ℚ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factWMPNRVXQ2UIL factKFYERT5SGVZQ (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (OnePoint ℚ)))
theorem fact4VIWA44QTOUY : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint ℚ)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factIOIFS2JGTX7N factPKIYVO6ML3D5 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (OnePoint ℚ)))
theorem fact4SCEPGJRVRKA : T1Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem factNXIRME2H4Y75 : T1Space (OnePoint ℚ) :=
  propLogicKYWSBY647C7G _ _ fact4SCEPGJRVRKA («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem factRFIC565XV2UI : TopologyByExample.KCSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact2VKJNVU7FH6G : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint ℚ) :=
  propLogicDA662PRTXB2T _ _ factRFIC565XV2UI («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (ℚ)))
theorem factDFBC6VVNNVOY : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact3G7TWKCXWRM5 : TopologyByExample.KCSquare TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instKCSquare
theorem factODCF73VOTHS3 : TopologyByExample.KCSpace TopologyByExample.OrdinalFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact3G7TWKCXWRM5 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OrdinalFan)))
theorem factMBGCNFSPFXSM : TopologyByExample.CoherentSpace TopologyByExample.OrdinalFan :=
  propLogicOVQ5B3QYRHE2 _ _ factODCF73VOTHS3 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OrdinalFan)))
theorem factEPYHMQK3SGO5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OrdinalFan) := TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_weaklyLocallyCompactSpace
theorem factETJRB76AHZ7C : ¬(CompactSpace TopologyByExample.OrdinalFan) :=
  propLogicHSOW4744KAQM _ _ factEPYHMQK3SGO5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OrdinalFan)))
theorem factOK3RPM5D3DET : FrechetUrysohnSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instFrechetUrysohnSpace
theorem factPU5EFGJUYX6X : SequentialSpace TopologyByExample.OrdinalFan :=
  propLogic2ONNXVYZFURY _ _ factOK3RPM5D3DET (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OrdinalFan)))
theorem fact45UATW2GSFK4 : TopologyByExample.CountablyTightSpace TopologyByExample.OrdinalFan :=
  propLogicOVQ5B3QYRHE2 _ _ factPU5EFGJUYX6X (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OrdinalFan)))
theorem factEYFSPIRRB4SN : CountablyCompactSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instCountablyCompactSpace
theorem fact3AHGWPX47NUB : ¬(DiscreteTopology TopologyByExample.OrdinalFan) :=
  propLogicHSOW4744KAQM _ _ factEPYHMQK3SGO5 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.OrdinalFan)))
theorem factAGBXYDNZFEMH : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OrdinalFan :=
  propLogic2ONNXVYZFURY _ _ factODCF73VOTHS3 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)))
theorem factILLEOBLBR47C : ¬(T2Space TopologyByExample.OrdinalFan) := TopologyByExample.OrdinalFan.not_t2Space
theorem factH44D5WZ7NNFZ : ¬(FirstCountableTopology TopologyByExample.OrdinalFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factAGBXYDNZFEMH factILLEOBLBR47C (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.OrdinalFan)))
theorem fact5TW2LXR4VGLY : ¬(LocallyCompactSpace TopologyByExample.OrdinalFan) :=
  propLogicHSOW4744KAQM _ _ factEPYHMQK3SGO5 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OrdinalFan)))
theorem factNWY22D6A4AW3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OrdinalFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOK3RPM5D3DET fact3AHGWPX47NUB (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OrdinalFan)))
theorem factFASTWX2SKCV5 : T1Space TopologyByExample.OrdinalFan :=
  propLogicOVQ5B3QYRHE2 _ _ factAGBXYDNZFEMH (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OrdinalFan)))
theorem factTM3LCZSLVVYA : TopologyByExample.InjectivelyPathConnectedSpace ℝ := TopologyByExample.injectivelyPathConnectedSpace_of_real_vector_space
theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h722 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h722
theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h723 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem factOG3WP5O75JEI : ¬(TopologyByExample.AnticompactSpace ℝ) :=
  propLogicPO62FX7M2V75 _ _ _ factTM3LCZSLVVYA factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.anticompact-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact2N7TAQLFBC2R : ¬(TopologyByExample.AnticompactSpace (ℝ × ℝ)) :=
  have _h726 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h727 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factOG3WP5O75JEI («conditional_rule.product-anticompact» (X := (ℝ)) (Y := (ℝ)))
theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact2JX3W3UGST6O : RegularSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factD4LMTRH63KUP factD4LMTRH63KUP (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact6VLD7ODSNID2 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2JX3W3UGST6O (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (ℝ × ℝ)))
theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem factWNG4EI44ISMV : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h738 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h739 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factORBRTPO755C3 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact3HSLZOPX4KLE : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem factLYEEXVTCGFNW : SecondCountableTopology ℝ :=
  propLogic2ONNXVYZFURY _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem factSWS2WJ3ULDSF : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem factWJJRNDWERDYS : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic6IKMPGDVYBQP _ _ _ factSWS2WJ3ULDSF factLYEEXVTCGFNW («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem factDE35XP5L76FF : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factWJJRNDWERDYS (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem factAPS3T2DX26NJ : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem factDGXUNJMN4EFA : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ factAPS3T2DX26NJ factORBRTPO755C3 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem factTIV5CEZL3I3A : ¬(CountablyCompactSpace ℝ) :=
  propLogicHSOW4744KAQM _ _ factDGXUNJMN4EFA (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact55C6O5O5UOHE : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h754 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicAHLBXSEGHYIE _ _ factTIV5CEZL3I3A («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem factMJN5IHBHX6WV : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBXMMXHS7ZHAG : FirstCountableTopology ℝ := by
  first
  | infer_instance
  |
    have h759 : (TopologyByExample.PathPreconnectedSpace ℝ) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (FirstCountableTopology ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1 h2
      let : TopologyByExample.PathPreconnectedSpace ℝ := h1
      first
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology ℝ)
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology ℝ)
    have h758 : FirstCountableTopology ℝ := propLogicZ5QG5UVBVFQI (FirstCountableTopology ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (TopologyByExample.PathPreconnectedSpace ℝ) factNJHBFIV6BQT5 factMJN5IHBHX6WV h759
    exact h758
theorem factR2WCL74NM3XT : LocallyCompactSpace ℝ :=
  propLogicVXPYTCAQVOBL _ _ _ factVHAUSWYPUWPE factBXMMXHS7ZHAG (fun _ _ ↦ «conditional_rule.cw-complex-first-countable-implies-locally-compact» (X := (ℝ)))
theorem factKI3XA723KOTY : TopologyByExample.CWComplexSpace (ℝ × ℝ) :=
  propLogicV5NG7MQCDZND _ _ _ factVHAUSWYPUWPE factVHAUSWYPUWPE factR2WCL74NM3XT («conditional_rule.product-cw-complex-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact52SMZN62O4WC : FirstCountableTopology (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factBXMMXHS7ZHAG factBXMMXHS7ZHAG (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem factJE4TLVUAISST : FrechetUrysohnSpace (ℝ × ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact52SMZN62O4WC (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℝ × ℝ)))
theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem factJGEEAFF23WMM : T2Space (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factL2R2SRW6CPR6 factL2R2SRW6CPR6 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factRBBM5AYHLFVW : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factJGEEAFF23WMM (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem factDGNWTKZUQAUH : TopologyByExample.KCSquare ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℝ)))
theorem fact7TK52FT7RFS5 : TopologyByExample.KCSquare (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factDGNWTKZUQAUH factDGNWTKZUQAUH (fun _ _ ↦ «conditional_rule.product-kc-square.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factKNL3O56T6ZYZ : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factR2WCL74NM3XT factR2WCL74NM3XT (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem factPSKDHTQJSOP2 : SequentialSpace (ℝ × ℝ) :=
  propLogic2ONNXVYZFURY _ _ factKI3XA723KOTY (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (ℝ × ℝ)))
theorem factDQMQPY6ZDENH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogicCEAWPNL42FWE _ _ _ factNJHBFIV6BQT5 factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem factS5H3A2KC76TZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h784 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h785 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factDQMQPY6ZDENH («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem factZDJFG2ITOUN5 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogicHSOW4744KAQM _ _ factS5H3A2KC76TZ (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem factZYUIJW5DLJU4 : T1Space (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factX7E4JT5B7UY7 factX7E4JT5B7UY7 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factZEKI4TJEXPCB : TopologyByExample.KCSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem factXMLJ7TKINFV2 : TopologyByExample.UniqueSequentialLimitsSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factZEKI4TJEXPCB (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ)))
theorem factKMJLFUCVGH3W : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factXMLJ7TKINFV2 factXMLJ7TKINFV2 (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factQDIPPLT22LOQ : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem factPE7SUTDVBPIZ : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact3K2VOVEFKPXC : ¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros) :=
  propLogicHSOW4744KAQM _ _ factPE7SUTDVBPIZ (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem factSTKBW3L34PXW : TopologyByExample.ArtinianSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.artinian
theorem factENO5UV6IIRBU : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem factORNNO4K6LVBB : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem factA2SX5OFHUZF5 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factORNNO4K6LVBB (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem factRC7ERQAHPBDI : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogicOVQ5B3QYRHE2 _ _ factA2SX5OFHUZF5 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem factLZ4QVRZFXXHZ : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact4YI5YFGDNS54 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem factDSXGKAI6K7DA : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQDIPPLT22LOQ (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact6GYLFOLZOLHY : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factDSXGKAI6K7DA (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem factG5IHLEE3MM67 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factPE7SUTDVBPIZ (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem factTR74UBOZDQAB : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factG5IHLEE3MM67 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem factJ6EHVTCYPADI : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact5AAX7NDZRMMR : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ fact6GYLFOLZOLHY (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem factIISUDW4G635Y : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factJ6EHVTCYPADI fact3K2VOVEFKPXC (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factMB3WB5KQLTY5 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic35ABAMOZBBM3 _ _ _ factSTKBW3L34PXW fact4YI5YFGDNS54 (fun _ _ ↦ «conditional_rule.artinian-t1-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem factVW6BVQPANVWH : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factMB3WB5KQLTY5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem factOEUR6C4ODNLZ : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factMB3WB5KQLTY5 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact7BGIUMWKOD75 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
theorem factAMTIYRPTY3SR : Finite TopologyByExample.Pseudocircle := inferInstance
theorem factOML3ZEI3A7EC : TopologyByExample.AnticompactSpace TopologyByExample.Pseudocircle :=
  propLogicOVQ5B3QYRHE2 _ _ factAMTIYRPTY3SR (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Pseudocircle)))
theorem factDTGOJW3AGWNB : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ fact7BGIUMWKOD75 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
theorem factUL2H63YSMLYB : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
theorem factXTBV43ODHIBJ : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ factOML3ZEI3A7EC (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
theorem fact6ZH7T7DNAPMG : CompactSpace TopologyByExample.Pseudocircle :=
  propLogicOVQ5B3QYRHE2 _ _ factAMTIYRPTY3SR (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
theorem factZD2A4DOVWXWN : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ factDTGOJW3AGWNB (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
theorem factH5OVDKGYSPVJ : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
theorem fact4XKKTA4HI2NT : Countable TopologyByExample.Pseudocircle :=
  propLogicOVQ5B3QYRHE2 _ _ factAMTIYRPTY3SR (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
theorem factIVDVDNONILQS : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ factAMTIYRPTY3SR (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
theorem factTP6TFTRQAUD6 : SequentialSpace TopologyByExample.Pseudocircle :=
  propLogicVXPYTCAQVOBL _ _ _ fact4XKKTA4HI2NT factIVDVDNONILQS (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.Pseudocircle)))
theorem fact3OKG3GXUB6BT : TopologyByExample.CountablyTightSpace TopologyByExample.Pseudocircle :=
  propLogicOVQ5B3QYRHE2 _ _ factTP6TFTRQAUD6 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Pseudocircle)))
theorem factV5GT5Z5MUQ4I : CountablyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ fact6ZH7T7DNAPMG (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Pseudocircle)))
theorem factIKSTJWJVW5UD : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
theorem fact2LPAN5D7GHBS : ¬(ExtremallyDisconnected TopologyByExample.Pseudocircle) :=
  propLogicYBXLQPAK6EFF _ _ _ factH5OVDKGYSPVJ factIKSTJWJVW5UD (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
theorem factXE4ZXLMYEZIZ : ¬(DiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogicHSOW4744KAQM _ _ fact2LPAN5D7GHBS (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Pseudocircle)))
theorem factPKPADI3YFGIT : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ fact7BGIUMWKOD75 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
theorem factSGAIIIG2DBPH : FrechetUrysohnSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ factPKPADI3YFGIT (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Pseudocircle)))
theorem factUWD6JL7SJ27V : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogicBTI3WTX5LYSO _ _ factIKSTJWJVW5UD (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
theorem factG3WY36ACAK7N : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic35ABAMOZBBM3 _ _ _ factH5OVDKGYSPVJ factUWD6JL7SJ27V (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
theorem factMGTF6IEM324M : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogicYBXLQPAK6EFF _ _ _ factZD2A4DOVWXWN factG3WY36ACAK7N (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
theorem factLGJHL2SNGUFK : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
theorem factJSIYQN4TR6J5 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic35ABAMOZBBM3 _ _ _ fact6ZH7T7DNAPMG factLGJHL2SNGUFK (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
theorem factILOPTXO4UQJP : ¬(TopologyByExample.KCSquare TopologyByExample.Pseudocircle) :=
  propLogicZZGHTQPGM6GV _ _ _ fact6ZH7T7DNAPMG factJSIYQN4TR6J5 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.Pseudocircle)))
theorem fact3RUXSYMTJDRL : T0Space TopologyByExample.Pseudocircle := inferInstance
theorem factFQQWFDXWNAK7 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogicB6XQEAJICZUX _ _ _ factAMTIYRPTY3SR fact3RUXSYMTJDRL (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
theorem factUZ2TBF6LYRQM : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Pseudocircle) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factSGAIIIG2DBPH factXE4ZXLMYEZIZ (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Pseudocircle)))
theorem factCMWZEIAGYJRY : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogicBTI3WTX5LYSO _ _ factUL2H63YSMLYB (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
theorem factMGTGEVXJRQUP : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic35ABAMOZBBM3 _ _ _ factH5OVDKGYSPVJ factCMWZEIAGYJRY (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
theorem fact34CCXNAA3QFB : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogicZZGHTQPGM6GV _ _ _ factFQQWFDXWNAK7 factMGTGEVXJRQUP (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
theorem factOVN5V5KTVPOC : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Pseudocircle) :=
  propLogic35ABAMOZBBM3 _ _ _ factPKPADI3YFGIT factJSIYQN4TR6J5 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Pseudocircle)))
theorem factJOTHK6TGEHJS : ¬(TopologyByExample.CoherentSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_coherentSpace
theorem fact3GZWM4AFEHR4 : CompactSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.compactSpace
theorem factB5VDESQLSQKZ : TopologyByExample.CountablyTightSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.countablyTightSpace
theorem factABS7NT6WJMW5 : CountablyCompactSpace TopologyByExample.RankExtension :=
  propLogic2ONNXVYZFURY _ _ fact3GZWM4AFEHR4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RankExtension)))
theorem factY4AH5QMH26XT : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.uniqueSequentialLimitsSpace
theorem factOIOKDK7S2UMK : ¬(TopologyByExample.KCSpace TopologyByExample.RankExtension) :=
  propLogicBTI3WTX5LYSO _ _ factJOTHK6TGEHJS (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.RankExtension)))
theorem fact72I6XCD3U66P : ¬(T2Space TopologyByExample.RankExtension) :=
  propLogicBTI3WTX5LYSO _ _ factOIOKDK7S2UMK (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem factJ7YULJQPGXNI : ¬(FirstCountableTopology TopologyByExample.RankExtension) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factY4AH5QMH26XT fact72I6XCD3U66P (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.RankExtension)))
theorem fact4A4SX76YGZJZ : ¬(SequentialSpace TopologyByExample.RankExtension) :=
  propLogic4UB2S7LKD7V7 _ _ _ factY4AH5QMH26XT factOIOKDK7S2UMK (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem factXJ6FJIUZMYUT : ¬(FrechetUrysohnSpace TopologyByExample.RankExtension) :=
  propLogicHSOW4744KAQM _ _ fact4A4SX76YGZJZ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RankExtension)))
theorem factARAHUUTEPS75 : ¬(TopologyByExample.KCSquare TopologyByExample.RankExtension) :=
  propLogicBTI3WTX5LYSO _ _ factOIOKDK7S2UMK (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact6SNY6ZMRZGXM : ¬(LocallyCompactSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_locallyCompactSpace
theorem factGKKB7IZNHC63 : T1Space TopologyByExample.RankExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factY4AH5QMH26XT (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.RankExtension)))
theorem factRJKEXFDKEG43 : TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.anticompactSpace
theorem factVLTHSJUZ5FWA : ¬(Cardinal.mk TopologyByExample.TightNovak.Space ≤ Cardinal.continuum) := TopologyByExample.TightNovak.not_cardinalityAtMostContinuum
theorem factP7LVBKPNKT5C : TopologyByExample.CoherentSpace TopologyByExample.TightNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factRJKEXFDKEG43 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.TightNovak.Space)))
theorem factNSXOR2WYFXC5 : ¬(Finite TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_finite
theorem factNKBKYF4Y34XQ : ¬(CompactSpace TopologyByExample.TightNovak.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factRJKEXFDKEG43 factNSXOR2WYFXC5 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem factAYZ3IFGTO7E2 : TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyTightSpace
theorem factABGKXZ6NJLP5 : CountablyCompactSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.countablyCompactSpace
theorem factMJWM6GHROYKX : T2Space TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.t2Space
theorem factFCDN56N4IAN7 : ¬(RegularSpace TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_regularSpace
theorem factXK6AW76TVXOC : ¬(FirstCountableTopology TopologyByExample.TightNovak.Space) :=
  propLogicIC6WYX7FFY7B _ _ _ _ factMJWM6GHROYKX factABGKXZ6NJLP5 factFCDN56N4IAN7 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.TightNovak.Space)))
theorem factBKLIYDGZ6JQT : TopologicalSpace.SeparableSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.separableSpace
theorem factE55NDDG2B4UF : ¬(TopologyByExample.RadialSpace TopologyByExample.TightNovak.Space) :=
  propLogicQIXLOE244LTL _ _ _ _ factMJWM6GHROYKX factBKLIYDGZ6JQT factVLTHSJUZ5FWA (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.TightNovak.Space)))
theorem factKGSOKZIRBZMG : ¬(FrechetUrysohnSpace TopologyByExample.TightNovak.Space) :=
  propLogicHSOW4744KAQM _ _ factE55NDDG2B4UF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TightNovak.Space)))
theorem factWJPGPM6HKYUS : TopologyByExample.KCSpace TopologyByExample.TightNovak.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMJWM6GHROYKX (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.TightNovak.Space)))
theorem factZCLDBZBPHG5J : TopologyByExample.KCSquare TopologyByExample.TightNovak.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMJWM6GHROYKX (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.TightNovak.Space)))
theorem fact5HQXS5TEUG7Z : ¬(WeaklyLocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factMJWM6GHROYKX factFCDN56N4IAN7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TightNovak.Space)))
theorem factNQ5B2AUHEBOT : ¬(LocallyCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogicHSOW4744KAQM _ _ fact5HQXS5TEUG7Z (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem factYDPCXOXXA344 : ¬(SeqCompactSpace TopologyByExample.TightNovak.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factRJKEXFDKEG43 factNSXOR2WYFXC5 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.TightNovak.Space)))
theorem factP35M5BHVWM3G : ¬(SequentialSpace TopologyByExample.TightNovak.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factABGKXZ6NJLP5 factYDPCXOXXA344 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TightNovak.Space)))
theorem fact3I42ZXUZFZ4Q : T1Space TopologyByExample.TightNovak.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMJWM6GHROYKX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TightNovak.Space)))
theorem factA6MWFBSARZN3 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TightNovak.Space :=
  propLogic2ONNXVYZFURY _ _ factWJPGPM6HKYUS (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)))
theorem factLGLNZM2AULND : ¬(TopologyByExample.AnticompactSpace (Circle × Circle)) :=
  have _h917 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h918 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factKTKS7KQLGVJY («conditional_rule.product-anticompact» (X := (Circle)) (Y := (Circle)))
theorem factFXESI3LPSBVB : RegularSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factF4RIIKJRLRUL factF4RIIKJRLRUL (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
theorem factI3BSUZY7OBM2 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogicOVQ5B3QYRHE2 _ _ factFXESI3LPSBVB (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (Circle × Circle)))
theorem factV64C2AT5MJKR : CompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factZDGZINGKFVX6 factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact5QYCSIQXLGQL : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogicJV2H6D6THNJR _ _ _ _ factZDGZINGKFVX6 factWAWTMTDH57HF factBCSK4AP5S37X factBCSK4AP5S37X («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem factZN2TIXAV66D2 : CountablyCompactSpace (Circle × Circle) :=
  propLogicW2BTPUNWSEWI _ _ _ factZDGZINGKFVX6 factFGOTL4JO656V («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)))
theorem factDOUG2WRTL3ZT : T2Space (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factWAWTMTDH57HF factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem factTZBMATUQQ5D3 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogicOVQ5B3QYRHE2 _ _ factDOUG2WRTL3ZT (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact27UGMAN2WHVB : TopologyByExample.KCSquare (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factVH4JYLMI5ODW factVH4JYLMI5ODW (fun _ _ ↦ «conditional_rule.product-kc-square.forward» (X := (Circle)) (Y := (Circle)))
theorem fact7QQ5HK5UAZSX : LocallyCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factK6TBV6VPJPSI factK6TBV6VPJPSI (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
theorem fact2B5YBP4HB263 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h940 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h941 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
theorem factHNFL4OAKPEWS : ¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle)) :=
  propLogicHSOW4744KAQM _ _ fact2B5YBP4HB263 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle × Circle)))
theorem factW4GWKEEKABAF : T1Space (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factOVXCWNN4WN4W factOVXCWNN4WN4W (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem factSX5TO6WAI4PI : TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factZQ65EFEVV3MM factZQ65EFEVV3MM (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (Circle)) (Y := (Circle)))
theorem fact7IZE7CEIANWI : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem factLNVMMNJCPAWS : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem factVXNXKYLLHBUO : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogicOVQ5B3QYRHE2 _ _ factLNVMMNJCPAWS (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact3BYZGSOEQPHH : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem factIXFRX7UMIZRX : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem factFZYUR4D55NQC : FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem factMIQLCXVXCXCU : SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2ONNXVYZFURY _ _ factFZYUR4D55NQC (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factVAM5EEI4ANUB : TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogicOVQ5B3QYRHE2 _ _ factMIQLCXVXCXCU (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factG25TEKBQA6DZ : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2ONNXVYZFURY _ _ fact3BYZGSOEQPHH (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact53G775BMZWZO : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem factZOV5A7KI5VUN : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem factEJVNMFMQOZAY : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogicBTI3WTX5LYSO _ _ fact7IZE7CEIANWI (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factRPHTBQANZUE3 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic35ABAMOZBBM3 _ _ _ factZOV5A7KI5VUN factEJVNMFMQOZAY (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factIBBGONEQIV7D : ¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogicZZGHTQPGM6GV _ _ _ fact3BYZGSOEQPHH factRPHTBQANZUE3 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factUJIKI3T7O6X6 : TopologyByExample.WellFilteredSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2ONNXVYZFURY _ _ factLNVMMNJCPAWS (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factI6ZUBV5OFMAV : ¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogicJ54KLJ3CLPXU _ _ _ _ factIXFRX7UMIZRX factUJIKI3T7O6X6 fact53G775BMZWZO (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factOHPPNJCKJJY3 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact64AZ5WRI2RQJ : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2ONNXVYZFURY _ _ factLNVMMNJCPAWS (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem factZUEX2OAEWYEH : ¬(CompactSpace TopologyByExample.WeakPPointDeletion) := TopologyByExample.WeakPPointDeletion.not_compactSpace
theorem factRHWZAPRN6EWX : ∀ s : Set TopologyByExample.WeakPPointDeletion, s.Countable → IsCompact (closure s) := TopologyByExample.WeakPPointDeletion.omegaBounded
theorem factZB4NPVOTQ4UT : CountablyCompactSpace TopologyByExample.WeakPPointDeletion :=
  propLogicOVQ5B3QYRHE2 _ _ factRHWZAPRN6EWX (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.WeakPPointDeletion)) (h1 := h1))
theorem factXKU23KQIDX62 : T2Space TopologyByExample.WeakPPointDeletion := inferInstance
theorem factKXTOXURIK25Q : WeaklyLocallyCompactSpace TopologyByExample.WeakPPointDeletion := inferInstance
theorem factZ3DJEBZKDZMP : RegularSpace TopologyByExample.WeakPPointDeletion :=
  propLogicNA4FZDH3CX7X _ _ _ factXKU23KQIDX62 factKXTOXURIK25Q (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.WeakPPointDeletion)))
theorem factZWUUHRV2KPNY : LocallyCompactSpace TopologyByExample.WeakPPointDeletion :=
  propLogicNA4FZDH3CX7X _ _ _ factZ3DJEBZKDZMP factKXTOXURIK25Q (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WeakPPointDeletion)))
theorem factOMPQCHB3MMDF : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.WeakPPointDeletion := inferInstance
theorem fact2LXMHJJELKX3 : T1Space TopologyByExample.WeakPPointDeletion :=
  propLogicOVQ5B3QYRHE2 _ _ factXKU23KQIDX62 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WeakPPointDeletion)))
theorem factBV7YQ4QO5ZAD : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.WeakPPointDeletion :=
  propLogic2ONNXVYZFURY _ _ factOMPQCHB3MMDF (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.WeakPPointDeletion)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
