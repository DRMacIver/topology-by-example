/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SharpLayeredSpace
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster1MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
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
public import TopologyByExample.Theorems.TailCleanup2MainClosures
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem factME7FICEA3D6F : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem factY73BQNC3R56T : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem factXA27GF7RIRA6 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem factG2RMWR4NNPVS : T2Space TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact3XCEXMARS2QN : T1Space TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factG2RMWR4NNPVS (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem factSSTB563VXZZJ : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4PF3LVBWGSR7 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factSSTB563VXZZJ (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem factSZM7IJ3Y4YDU : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3XCEXMARS2QN fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factX7BJWSTIBEYQ : ¬(Finite TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factSZM7IJ3Y4YDU (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem factLHGBICYDPY3P : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert) :=
  propLogicDYFBLI66A5FD _ _ _ _ factY73BQNC3R56T fact3XCEXMARS2QN factX7BJWSTIBEYQ (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem factMVDSMBMKGH2F : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem factNQE6VLWCWES5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factMVDSMBMKGH2F fact3XCEXMARS2QN fact4PF3LVBWGSR7 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factVQXT77SLGWHF : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factNQE6VLWCWES5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact4P7GVYFV67LX : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert :=
  propLogicILAKSUV5ZV37 _ _ _ factY73BQNC3R56T factMVDSMBMKGH2F (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Appert)))
theorem factUMR7T3QUC5QZ : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem factLHVJKFA2SPL5 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem factAFIY25CAOXW7 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factLHVJKFA2SPL5 fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factZXTWZKQ442DB : Countable TopologyByExample.Appert := inferInstance
theorem factEJQDWYBDXODJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert) :=
  propLogicIILMPSK7RW6E _ _ _ factZXTWZKQ442DB fact4PF3LVBWGSR7 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem factDR63WPV4IIYO : NormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factUMR7T3QUC5QZ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact7HLJP3ZBY7LS : TopologyByExample.PseudonormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factDR63WPV4IIYO (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Appert)))
theorem factQTV6UCI5HPI2 : RegularSpace TopologyByExample.Appert :=
  propLogicILAKSUV5ZV37 _ _ _ fact3XCEXMARS2QN fact7HLJP3ZBY7LS (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact6LD455ZSZOVS : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert) :=
  propLogicDYFBLI66A5FD _ _ _ _ factQTV6UCI5HPI2 factY73BQNC3R56T factX7BJWSTIBEYQ (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact4OEOU4W4NZ2D : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factY73BQNC3R56T fact3XCEXMARS2QN factX7BJWSTIBEYQ (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem factNE5KQ7U6YY5E : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Appert)))
theorem factKSDF7MW5DVBN : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogicB6XQEAJICZUX _ _ _ factMVDSMBMKGH2F fact3XCEXMARS2QN (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem factOPCPJD5PXXDK : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic7P4VMALEVM6E _ _ _ factKSDF7MW5DVBN fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factDPHU4IORFAVP : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factOPCPJD5PXXDK (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem factVEXXV2J75LLG : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.Appert)))
theorem factCTDW5GPJAD3V : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factDPHU4IORFAVP (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem factGRELI2UT72IV : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert) :=
  propLogic5WFBFOOQH3TN _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact6DDNEMHDGYZA : ¬(TopologyByExample.RigidSpace TopologyByExample.Appert) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factY73BQNC3R56T fact3XCEXMARS2QN fact4PF3LVBWGSR7 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factC4IN6O5PSUGY : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factZXTWZKQ442DB (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem factKGI2Y2U7SECL : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factGRELI2UT72IV (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Appert)))
theorem factQ4JIYQXSO2LS : T0Space TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factY73BQNC3R56T (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem factMHN6LJAADC74 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ factQTV6UCI5HPI2 factY73BQNC3R56T factX7BJWSTIBEYQ (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem factEKNEEE4EWEPE : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
theorem fact74RRFT5PSA3N : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factXBZPXOXY5VBP : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factMGAIU4XECCI6 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem factWKFEV7WKC5MW : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factMGAIU4XECCI6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factBEMI7H2UOFFN : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factWKFEV7WKC5MW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factSFDE7JX2OU7U : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
theorem fact2TUTJM4HYS76 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factSFDE7JX2OU7U (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factEYIDQFEX4HSV : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact2TUTJM4HYS76 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factY76TC7AJDGHE : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBJIOELIN6UBV _ _ _ _ _ fact74RRFT5PSA3N factXBZPXOXY5VBP factBEMI7H2UOFFN factEYIDQFEX4HSV (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factK5PRXOMEPJG6 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.cantorCubeTwoToC_not_cardinalityAtMostTwoToC
theorem factJJ4JKWPA5NVN : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact74RRFT5PSA3N factXBZPXOXY5VBP (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact3ZDTAQPN7RKZ : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
theorem factILACWWG2SPAU : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic27A7SAUGIGCQ _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact6T573DSU623A : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
theorem factPG3YYPGTPAKF : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact2TUTJM4HYS76 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factCMUIOSWEE3BE : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact6T573DSU623A factPG3YYPGTPAKF (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factQ6QNGEN4PEKG : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factSFDE7JX2OU7U (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact4KDRCWBWN26L : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factDUF7CBHZXH56 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factXBZPXOXY5VBP factK5PRXOMEPJG6 (fun _ _ ↦ «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factGRJIJ5AQMQQA : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicCMPIRBUYC3IY _ _ factDUF7CBHZXH56 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem factXY6QV6IW5PE7 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factBEMI7H2UOFFN factQ6QNGEN4PEKG (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact4TP4JYPY73PA : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ fact4KDRCWBWN26L factQ6QNGEN4PEKG (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem factIEGXHYGMSNSN : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factBEMI7H2UOFFN factEYIDQFEX4HSV (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factXTLT5NU2JV7T : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBEMI7H2UOFFN (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factZQZNJ3G72QT6 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicIKPKEEQQCJIO _ _ _ _ fact74RRFT5PSA3N factBEMI7H2UOFFN factCMUIOSWEE3BE (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factS4YV24X5KP5V : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factILACWWG2SPAU (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factOKM42Z4ZAFMH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factS4YV24X5KP5V (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factR34LU2AGCXE6 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factBEMI7H2UOFFN (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factN6IG7SBVAM3P : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factY76TC7AJDGHE (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factMAT6XJ6UA4ZX : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicILAKSUV5ZV37 _ _ _ fact6T573DSU623A factR34LU2AGCXE6 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factPDNMPFDPCCR3 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXBZPXOXY5VBP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factH5ZCAIDWEHCY : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPDNMPFDPCCR3 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factLOSTWWQ4BVHI : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicILAKSUV5ZV37 _ _ _ fact6T573DSU623A factH5ZCAIDWEHCY (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factDH3VPJGBKDPK : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factLOSTWWQ4BVHI (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem factKALV3EJUHS6L : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem factDXS7A3AEBYTZ : TopologyByExample.ScatteredSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem factKP2X2MM4NWXY : T0Space Bool :=
  propLogic2ONNXVYZFURY _ _ factDXS7A3AEBYTZ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem factXKCA2SNCBRKI : T0Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factKP2X2MM4NWXY («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h131 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h131
  (by
    let X := Bool
    let h_nontrivial := h131
    exact (not_subsingleton X))
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem factCUE3PJ65QAKL : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factKALV3EJUHS6L factXKCA2SNCBRKI factM6MNJHGZ2VKI (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h137 : Finite Bool := inferInstance
  let : Finite Bool := h137
  (by
    let X := Bool
    let h_finite := h137
    exact (inferInstance))
theorem factDQORMFDCDOSA : CompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem factD66FVHDWD7OV : CompactSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factDQORMFDCDOSA («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact4NCCQX6AJKOT : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem factF3TXXHE7LFMZ : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ fact4NCCQX6AJKOT («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem factI4CIH7HY653J : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem factMCX7EKVT3VTI : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem factQ4F3KMPHVJKR : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem factZ7X4W6W3XNOM : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factQ4F3KMPHVJKR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem factZ4LIDUUYOPXW : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factZ7X4W6W3XNOM (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem factQD4XOBC7PB3Y : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic7P4VMALEVM6E _ _ _ factZ4LIDUUYOPXW factI4CIH7HY653J (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
theorem factZIAOTL3BEJVR : ¬(Finite (ℕ → Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factI4CIH7HY653J (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem factNB64YOUWEL55 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem factJNZQUIQNP5H4 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogicHSOW4744KAQM _ _ factNB64YOUWEL55 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
theorem fact3BELMNYEYRYN : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factZ4LIDUUYOPXW (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
theorem fact3XDCPFZ2Y5CU : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogicZZGHTQPGM6GV _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem factXMEK3QJDUOQB : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogicAHLBXSEGHYIE _ _ fact3XDCPFZ2Y5CU («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem factIFD54UPLY4ZX : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factGV3FNNNYAAQM («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem factI6M7N4X37LMJ : ZeroDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem factGEQMZFXENIYF : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factI6M7N4X37LMJ («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factBT7MKTLRPNFQ : SecondCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factXPUREMU64WBM («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem factSQAA5WZHYY7Z : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogicWBBTYHPJ47UW _ _ _ _ _ factGEQMZFXENIYF factF3TXXHE7LFMZ factBT7MKTLRPNFQ factM6MNJHGZ2VKI (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem factOUEST6CZUD25 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogicVXPYTCAQVOBL _ _ _ fact7MBE5QM3AHDX fact5IWEQYX7BZJ7 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem factIVLTXHFEXM4G : T1Space Bool :=
  propLogic2ONNXVYZFURY _ _ factOUEST6CZUD25 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact5GLI347YJ3VN : T1Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIVLTXHFEXM4G («conditional_rule.countable-power-t1» (X := (Bool)))
theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem factE6LKLEVN3DST : T2Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factLKYBW25C66W2 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact5HGB5JK5XPOU : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem factZ3ROQCLJ63DT : TotallyDisconnectedSpace Bool :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factDQORMFDCDOSA factUALHLJXZ5F6V fact5HGB5JK5XPOU (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem factY4JKAKQJQ4AV : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factZ3ROQCLJ63DT («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem factUGFSLWTW37TR : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem factO3ML7JGPAGWD : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem factX3D5YINU6XVZ : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact5XGENBAJDT2P : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogicNXLAYIACK4BU _ _ _ factO3ML7JGPAGWD factX3D5YINU6XVZ (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem factTSC4N3S2LMXY : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem factZDGZINGKFVX6 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact4KY3B2TUSJY7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factTSC4N3S2LMXY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7IOEVKABKI3D : PreconnectedSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KY3B2TUSJY7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact5BF4YIWU5KYP : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem factHX7DJF3KQS3K : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem factUJDPTQDS4S74 : ¬(DiscreteTopology Circle) :=
  propLogicHSOW4744KAQM _ _ factHX7DJF3KQS3K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem factWA4Q7P5DOF7M : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact2PKR7OFCGQRC : ¬(Countable Circle) :=
  propLogicGTTHNNUEFQ6E _ _ _ factUJDPTQDS4S74 factWA4Q7P5DOF7M (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem factBWDBZK2R3JOV : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact4GQDWPDDYQYM : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem factMPOZHKJOSQ6I : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogicEQZXJHKU5NX6 _ _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 fact4GQDWPDDYQYM (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem factVSCMPKVDORVT : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic4UB2S7LKD7V7 _ _ _ factMPOZHKJOSQ6I fact2PKR7OFCGQRC (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem factJETZUMMSPDJB : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem factGLFI637JXYDA : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogicHSOW4744KAQM _ _ factX3D5YINU6XVZ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact3YBNUIIUYUH2 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factO3ML7JGPAGWD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem factG3RFBMITES34 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic7P4VMALEVM6E _ _ _ fact3YBNUIIUYUH2 factUJDPTQDS4S74 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h216 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h216
theorem fact346XHJ7BJDIW : ¬(Subsingleton Circle) :=
  have _h217 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicBTI3WTX5LYSO _ _ fact5BF4YIWU5KYP (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem factBKJEVG7OKWW4 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogicZZGHTQPGM6GV _ _ _ factUGFSLWTW37TR fact346XHJ7BJDIW (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem factK6TBV6VPJPSI : LocallyCompactSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem factBAXPULWZJPXK : LocallyConnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factBWDBZK2R3JOV (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem factIY3QLZ5QH3WA : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem factYXUGHMYWRI77 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact5L5GDQRN34BW : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factGLFI637JXYDA (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem factTGINRJEPPBZW : TopologicalSpace.SeparableSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem factZMIH2WLE7WN7 : SecondCountableTopology Circle :=
  propLogicB6XQEAJICZUX _ _ _ factIY3QLZ5QH3WA factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem factHJL5TOA66M42 : T0Space Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factTGINRJEPPBZW factWA4Q7P5DOF7M (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem factWAWTMTDH57HF : T2Space Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem factOVXCWNN4WN4W : T1Space Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem factSBM5QDAJRNIY : ¬(TotallyDisconnectedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factYXUGHMYWRI77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact53BZCRRL74LC : ¬(TotallySeparatedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factSBM5QDAJRNIY (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem factUDBW52A4RULK : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h241 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h243 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h243
theorem fact7ANHAKZLXEJW : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h242 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h244 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ factUDBW52A4RULK («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factEBUKQLY4W6LC : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact4GINKCS6A5VH : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact43LU25CFLHRD : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem factPYPP4KO26BZQ : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact43LU25CFLHRD (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem factREV4H6YGSS2R : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicNA4FZDH3CX7X _ _ _ fact4GINKCS6A5VH factPYPP4KO26BZQ (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem factAPXYBEMWEO22 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factEBUKQLY4W6LC factREV4H6YGSS2R (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem factGL3NJRTX2I7V : PreconnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNJHBFIV6BQT5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem factETMFB3GLU4DU : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem factM3M7SFLNNL4D : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factETMFB3GLU4DU (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact3L6H6WHKYNVI : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factM3M7SFLNNL4D (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factFH22RXAPKJKY : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factGL3NJRTX2I7V fact3L6H6WHKYNVI (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factKUSPXSQTAEJK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem factMZ2LXXFHRAEG : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact2DAQQPSB2EQA : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factMZ2LXXFHRAEG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem factYLQKHMK7F6J3 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ fact2DAQQPSB2EQA (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem factJDRQVFQPJMC4 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem factZT5NLRFF6RBH : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factYLQKHMK7F6J3 factJDRQVFQPJMC4 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h271 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact4ZITIS3LSJUD : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogicZZGHTQPGM6GV _ _ _ factUYZNWAUJWACQ factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact3EBIVY5BB55T : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h274 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h275 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicCWHGSQWQXRQ7 _ _ _ fact4ZITIS3LSJUD («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factEHLQ5IEGR2SD : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
theorem fact3HSLZOPX4KLE : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem factR2WCL74NM3XT : LocallyCompactSpace ℝ :=
  propLogicVXPYTCAQVOBL _ _ _ factGL3NJRTX2I7V fact3HSLZOPX4KLE (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem factURXMBEZIGLDO : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact4GINKCS6A5VH (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem factQAQGCL5UB5RH : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicNA4FZDH3CX7X _ _ _ factURXMBEZIGLDO factPYPP4KO26BZQ (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factUZHZXO3WGRBC : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factR2WCL74NM3XT factQAQGCL5UB5RH (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factHIY47BYKDU7T : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact7DCE5OJAYXNO : LocallyConnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factHIY47BYKDU7T (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem factIZ5V4J5222FS : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem factL3SHIYNEOITV : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factIZ5V4J5222FS (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factFHN3CDRPTJZK : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ fact7DCE5OJAYXNO factL3SHIYNEOITV (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factJBDAY6ADIMF2 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factEBUKQLY4W6LC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem factULLEJBHPERFR : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factJBDAY6ADIMF2 fact4GINKCS6A5VH (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factRHO73XXTNIQM : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicCEAWPNL42FWE _ _ _ factFH22RXAPKJKY factEHLQ5IEGR2SD (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact2O2XJ42J3O4K : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic35ABAMOZBBM3 _ _ _ factAPXYBEMWEO22 factKUSPXSQTAEJK (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem factN6XS3NTYFNIT : T0Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factX7E4JT5B7UY7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem factVART6QC2PPLR : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact4GINKCS6A5VH (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem factPXTVBANMYLSS : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factVART6QC2PPLR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem factTZ7O3MZFXZ4G : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factPXTVBANMYLSS (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem factS7NYC2ML6X3B : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factN6XS3NTYFNIT factTZ7O3MZFXZ4G (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact66G4QOUFRHLF : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factX7E4JT5B7UY7 factPXTVBANMYLSS (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factRYYGFH6UI65A : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factL2R2SRW6CPR6 factVART6QC2PPLR (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factFI3U2AZJSOAV : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact6HUXWP45RCCZ : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factCFKXWTVWWK5X : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h320 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h319 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact6HUXWP45RCCZ h320
    exact h319
theorem fact4QRXM5GZXIKM : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCFKXWTVWWK5X (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factT4RNSPEEPU7F : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem factPO3CHGZ4KQ2Y : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factT4RNSPEEPU7F (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact74NJ5NH3FEGV : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicDYFBLI66A5FD _ _ _ _ factFI3U2AZJSOAV fact4QRXM5GZXIKM factPO3CHGZ4KQ2Y (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factNDQ53TSBUXHU : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem factPVAOYRUDNQY7 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicB6XQEAJICZUX _ _ _ factNDQ53TSBUXHU factCFKXWTVWWK5X (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factJFRICU77LFRU : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factNDQ53TSBUXHU (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factX5YXNEM6WMTG : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factJFRICU77LFRU factCFKXWTVWWK5X factFI3U2AZJSOAV (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factUCP4KUT76PMN : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem factS2AF2R5BT6WS : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factUCP4KUT76PMN (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact4Y5L7CWU5NJF : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factS2AF2R5BT6WS (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact7MENM4UNML4U : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factX5YXNEM6WMTG fact4Y5L7CWU5NJF (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact7DDDC6CMZVUL : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h339 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h338 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogicFWRLLQ4LAOT4 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) factNDQ53TSBUXHU fact6HUXWP45RCCZ factT4RNSPEEPU7F h339
  exact h338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact5CRK32YYBDWA : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h340 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h337 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogicNDFIW4KYMVYV (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact6HUXWP45RCCZ fact7DDDC6CMZVUL h340
  exact h337
theorem factR5573RZYPUA7 : WeaklyLocallyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factNDQ53TSBUXHU (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact3VKZ3YEWTZTL : RegularSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factCFKXWTVWWK5X factR5573RZYPUA7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factF7VSCRFPUFIZ : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicDYFBLI66A5FD _ _ _ _ fact3VKZ3YEWTZTL factFI3U2AZJSOAV factPO3CHGZ4KQ2Y (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factPR4KSJUQ6IKC : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_finiteRank
theorem factSJ6HWXWMFZT3 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factPR4KSJUQ6IKC (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact7M7AF3B7PXR4 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factFI3U2AZJSOAV fact4QRXM5GZXIKM factPO3CHGZ4KQ2Y (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factUFQE6Z36GTVG : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factFI3U2AZJSOAV factPR4KSJUQ6IKC (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact3Z6IFDCTLF6U : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.hfpp
theorem factGW3PWAKDWMXW : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factT4RNSPEEPU7F (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factABA426W5TNHQ : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factFI3U2AZJSOAV factSJ6HWXWMFZT3 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factPZO6OBITIBMD : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factFI3U2AZJSOAV fact4QRXM5GZXIKM factSJ6HWXWMFZT3 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factQCXVDIWNNY3G : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact5CRK32YYBDWA (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact5MWAX7IOSQHU : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factABA426W5TNHQ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact7CFGPFQGNJCG : T0Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factFI3U2AZJSOAV (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact3HRQSEWRCWA4 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ fact3VKZ3YEWTZTL factFI3U2AZJSOAV factPO3CHGZ4KQ2Y (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factYG3RYW3GQG45 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factFI3U2AZJSOAV fact4QRXM5GZXIKM (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factBW5AC2VPIGY2 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
theorem fact3VXDTSFHJJO3 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factPB6WJRHL67RS : T0Space (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3VXDTSFHJJO3 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem factJCEBDQ4ON5VU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem factX5TZ4XDJTGTY : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factJCEBDQ4ON5VU (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact7Y6QEM4YKDZP : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factBW5AC2VPIGY2 factPB6WJRHL67RS factX5TZ4XDJTGTY (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem factVBONXKV6KFI6 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factRVO4HR4FUZVT : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
theorem factS75TC3KILXIM : Countable (CofiniteTopology ℕ) :=
  have h379 : Countable ℕ := inferInstance
  let : Countable ℕ := h379
  (by
    let X := ℕ
    let h_countable := h379
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact4P6RP6FBJUFD : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h382 : Countable ℕ := inferInstance
  let : Countable ℕ := h382
  (by
    let X := ℕ
    let h_countable := h382
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem factHECXAZXRAQUE : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h384 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h384
  (by
    let X := ℕ
    let h_infinite := h384
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h386 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h386
  have h385 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h386
    exact (inferInstance))
  exact h385
theorem factJSWYPT4YJMWV : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h387 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogic6MCVFZMEVICZ _ _ _ _ _ _ factVBONXKV6KFI6 fact4P6RP6FBJUFD fact3VXDTSFHJJO3 factHECXAZXRAQUE factJCEBDQ4ON5VU (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem factCO4ZXCV44Z3K : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogicNXLAYIACK4BU _ _ _ factS75TC3KILXIM factJSWYPT4YJMWV (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem factX5L76W6PFZST : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h391 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h391
  (by
    let X := ℕ
    let h_infinite := h391
    exact (inferInstance))
theorem factTERJYEJXVODY : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact5T36ETKX4NED : ¬(TopologyByExample.CountableEndomorphisms (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factTERJYEJXVODY (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem factW4LJLIGK3HRW : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact5T36ETKX4NED (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (CofiniteTopology ℕ)))
theorem fact2CETAXIP6UJV : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factTERJYEJXVODY (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact53V4EOXPKGVU : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.HasCofiniteTopology.canonical))
theorem factIRMVLRGP4XHH : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact53V4EOXPKGVU (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-homogeneous» (X := (CofiniteTopology ℕ)))
theorem factJX7NETZE45DT : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factIRMVLRGP4XHH (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
theorem factRM37QVHJLTIX : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
theorem factFJR63YRR3QDS : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h405 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h405
  (by
    let X := ℕ
    let h_infinite := h405
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem factDDHX47JOJ4UB : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factSEJJBNTGHRKK : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factBW5AC2VPIGY2 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
theorem factKVZYTG5BPQGT : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact2CETAXIP6UJV (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem factQJBOJONHV6PR : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
theorem factJXU4XCFLNL7F : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h416 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h416
  (by
    let X := ℕ
    let h_infinite := h416
    exact (Infinite.not_finite))
theorem factH5K62LYUTHVU : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem factXOBO2ILNO2ST : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem factDK2VU2T23QOX : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact7CFA3XEKTBXX : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact5LENA632WBRE : ¬(Subsingleton ℕ) :=
  propLogicBTI3WTX5LYSO _ _ fact4Z7JRZS7IMMT (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem factXTPYIX4NOJ7A : ¬(PreconnectedSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h429 : Countable ℕ := inferInstance
  let : Countable ℕ := h429
  (by
    let X := ℕ
    let h_countable := h429
    exact (inferInstance))
theorem factFITWG6JSBWWP : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem factBT6N3LDMDCVD : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem factKRZ7YSPDVLIO : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factFITWG6JSBWWP (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem factHGPMQ6ALBPPA : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factDK2VU2T23QOX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem factMBKX3KC6WEL3 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factHGPMQ6ALBPPA (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem factGFKFR5NLJZ3A : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogicZZGHTQPGM6GV _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact3PQJRGBLGRZY : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem factRHOQJCC7R4IO : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factH5K62LYUTHVU (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem factQKYQHGSQS6WJ : SecondCountableTopology ℕ :=
  propLogic2ONNXVYZFURY _ _ factBT6N3LDMDCVD (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem factDA5EWWZ2Q4L7 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact653MRF5ZY6ZJ : T0Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem factSKNEE3JBF5W7 : T2Space ℕ :=
  propLogic2ONNXVYZFURY _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem factJLP57V5TYRIU : T1Space ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factSKNEE3JBF5W7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem factATAFY2U5HCXZ : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic35ABAMOZBBM3 _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem factBDRKDOJASCVW : ZeroDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem factELKY6ICUKC7W : TotallySeparatedSpace ℕ :=
  propLogicILAKSUV5ZV37 _ _ _ factBDRKDOJASCVW fact653MRF5ZY6ZJ (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem factUVHLNSEAZAAW : TotallyDisconnectedSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factELKY6ICUKC7W (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem factECCDRE7LBHV6 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic35ABAMOZBBM3 _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
theorem factCB4WWIUZAGXW : WeaklyLocallyCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact2THHJDDUCC6Q : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem factF7R3VDAWISQO : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h471 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h471
  have h472 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h471
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h472
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h471
    let h_infinite := h472
    exact (Infinite.not_finite))
theorem factFCS7NXTGJ35D : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicNXLAYIACK4BU _ _ _ fact2THHJDDUCC6Q factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factSJLJEIMQ2AVQ : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factMNAFBOUNFPHM : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h477 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h477
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h477
    exact (not_countable))
theorem factWO5HPB6QQPJK : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact2THHJDDUCC6Q factMNAFBOUNFPHM (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem factDJIFFXW5ZF4E : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ factF7R3VDAWISQO (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact5RLT5SHYEUUC : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ fact2THHJDDUCC6Q factDJIFFXW5ZF4E (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factPGHOQJTX7H3C : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factIUCMIJJDF4QD : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factBWDGXWJ3PYCM : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ factWO5HPB6QQPJK (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factHG6SFC4PNP6K : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factIUCMIJJDF4QD (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact3RSABESDTSZO : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factPGHOQJTX7H3C (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factVHQ3Z4DNMRF2 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact3RSABESDTSZO (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact4IGB23F3MHML : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factXBXV542I2QJN : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicILAKSUV5ZV37 _ _ _ fact4IGB23F3MHML factHG6SFC4PNP6K (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factXC5ZBSVKEHAS : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factXBXV542I2QJN (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact63YOKCFWM37N : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem factL2AEPAGEGLDJ : ¬(PreconnectedSpace Bool) :=
  propLogicNXLAYIACK4BU _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact5HJLJBAHOJDP : TopologyByExample.CountableEndomorphisms Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Bool)))
theorem factY2JJ42KV6553 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic2ONNXVYZFURY _ _ fact5HJLJBAHOJDP (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Bool)))
theorem factRP75FMURJGTY : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact6TTNJ44ZKYAK : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic6WHBTTNKKPNE _ _ _ fact3XDCPFZ2Y5CU factMCX7EKVT3VTI (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem factHBQD4VHIGSBB : TopologicalSpace.SeparableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem factI7OFAYUYKGHR : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem factD2LAZ6SLI7FY : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem factC2LD6EID6CN2 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factD2LAZ6SLI7FY (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact4WJLSJXGPYTC : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factCYRCHJDVSCFT : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factCF62K4ADZ5CI : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact4WJLSJXGPYTC factCYRCHJDVSCFT (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact6DWMH6SKLV7F : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem factWH6HOEJ2V4Q6 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact6DWMH6SKLV7F (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factZVCKO4AFFPXF : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic35ABAMOZBBM3 _ _ _ factI7OFAYUYKGHR factWH6HOEJ2V4Q6 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem factJNCWB67SN4MT : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem factXL5FRITCNBE5 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJNCWB67SN4MT factWH6HOEJ2V4Q6 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factSZH3P2X2HONA : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factNLUTKD456HMZ : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factPR5S4H7ZNX2D : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact4WJLSJXGPYTC factXL5FRITCNBE5 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factUII2SGJ2ZBQP : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factER7QJZGDO7KY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZVCKO4AFFPXF (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factRN7RGYRBR2SH : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUII2SGJ2ZBQP (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factTU6RBZIMIH3Y : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factJNCWB67SN4MT (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factFQRKGSYNHZJO : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCYRCHJDVSCFT (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factFPHELOTEZLCO : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factJNCWB67SN4MT factFQRKGSYNHZJO (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factWURFYKNVL554 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem factZYAIY5AKYIML : CompactSpace TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem factYGHIXWDPNMXY : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem factS7MFUX6G5PEB : ¬(TopologyByExample.SemiregularSpace TopologyByExample.FourPointCrown) := TopologyByExample.MediumCluster1MainClosures.FourPointCrown.not_semiregularSpace
theorem fact4AB5K37OUWXQ : ¬(RegularSpace TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ factS7MFUX6G5PEB (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.FourPointCrown)))
theorem fact5IJVRQDP2FYT : ¬(CompletelyRegularSpace TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ fact4AB5K37OUWXQ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FourPointCrown)))
theorem factNHK25I5ZVUSG : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem factIXL26KKHI4A5 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem factBO3DWTWM4WVA : ¬(TopologyByExample.HasCofiniteTopology TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ factIXL26KKHI4A5 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem factIVJ4QCQ6ARWV : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogicPO62FX7M2V75 _ _ _ factWURFYKNVL554 factBO3DWTWM4WVA (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (TopologyByExample.FourPointCrown)))
theorem factL2OVGAPPLGFR : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem factXYBZ3O7LXMQV : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact5OHSU2SD464C : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogicBTI3WTX5LYSO _ _ factIXL26KKHI4A5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem factMSTLCRRLGM5K : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ fact5OHSU2SD464C (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem factXHRH4IJ4M6QZ : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact5X55OSTYJJVY : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ factZYAIY5AKYIML factXHRH4IJ4M6QZ factIXL26KKHI4A5 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem factUKA7ZSVDYNBU : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem factCJF5HOYM4DMP : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogicB6XQEAJICZUX _ _ _ factWURFYKNVL554 factXHRH4IJ4M6QZ (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem factBZ6KLZQAS5QG : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem factX7CGU5TM5ABT : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogicBTI3WTX5LYSO _ _ fact5X55OSTYJJVY (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem factBIDOLIZBWO4U : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogicBTI3WTX5LYSO _ _ fact5OHSU2SD464C (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem factWNBW3A5WVTE6 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem factAXCXCPEBVPCI : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem factCZ72Q7INLM26 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem factZVOFDFZEMOSB : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factUDBW52A4RULK (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factJ7WMMMIXKBTX : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factAXCXCPEBVPCI (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem factATWLAYESSI2X : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factWNBW3A5WVTE6 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem factPYHLCNXAWHYE : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factCZ72Q7INLM26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem factCMVWD6EIVUY3 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact3YS6O62ATBSA : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  have h583 : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.periodic_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_nonabelian := h583
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
theorem fact6KFMBGQ45GFX : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace))
theorem factDQHAAO4KT5NT : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact6XUGRG5R2R6J : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h587 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h585 : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogicOVQ5B3QYRHE2 (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factDQHAAO4KT5NT h587
  exact h585
theorem factZKN5BOKDKZSV : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
theorem factJEE7MVX2YQSP : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact7BIJCFAQEN3C : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h592 : (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h590 : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogicOVQ5B3QYRHE2 (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factJEE7MVX2YQSP h592
  exact h590
theorem factB7FJ26B5GT35 : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZ737IZ3TBXP2 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h596 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h594 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic2ONNXVYZFURY (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factB7FJ26B5GT35 h596
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factYAD5I6TOFTO4 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h598 : (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h597 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicBTI3WTX5LYSO (TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact6KFMBGQ45GFX h598
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factFOVFTF5BTTC6 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h599 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h593 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicNXLAYIACK4BU (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factZ737IZ3TBXP2 factYAD5I6TOFTO4 h599
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTQTE5RG7DMWT : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h600 : (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h589 : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicT6Q6UI2ZKA6R (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact7BIJCFAQEN3C factFOVFTF5BTTC6 h600
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGXXVPBJFPMQL : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h602 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h601 : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factZ737IZ3TBXP2 h602
  exact h601
theorem factIIB4AQ7RBGO6 : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
theorem factJABW5O7GFBRT : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHK2IXTNI7RRC : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h606 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h604 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogicB6XQEAJICZUX (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factIIB4AQ7RBGO6 factJABW5O7GFBRT h606
  exact h604
theorem factSK3WTCQKJSGV : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  have h609 : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.periodic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_torsion := h609
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
theorem factVOK4WW6H24IE : ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factRHSTYAX2KI6Y : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h611 : (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.discrete-torsion-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h607 : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicT6Q6UI2ZKA6R (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factSK3WTCQKJSGV factVOK4WW6H24IE h611
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTE6E7PTM4ZNU : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h614 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h613 : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factJABW5O7GFBRT h614
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factUFN2K6JJDM6O : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h615 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h612 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic7P4VMALEVM6E (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factTE6E7PTM4ZNU factVOK4WW6H24IE h615
  exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factXPIUFR7AVYNU : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h617 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h616 : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic7P4VMALEVM6E (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factDQHAAO4KT5NT factVOK4WW6H24IE h617
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factYVVYWOO3DBXY : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h619 : (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h618 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicIKPKEEQQCJIO (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact6XUGRG5R2R6J factJABW5O7GFBRT factRHSTYAX2KI6Y h619
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact6QJ4D6LP3WFU : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h621 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h620 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factTE6E7PTM4ZNU h621
  exact h620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2JZ5UUCMZ6QT : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h623 : (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h622 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicBTI3WTX5LYSO (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact3YS6O62ATBSA h623
  exact h622
theorem factPUWLMJJRPD5Q : SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.second M.S))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factP57UQHXQM3LR : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h626 : (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h625 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicDRNRPNYXGKFJ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factJABW5O7GFBRT fact7BIJCFAQEN3C factRHSTYAX2KI6Y h626
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factIKW46DE2LRAC : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h628 : (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h627 : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factXPIUFR7AVYNU h628
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact3IKAPSEDY4U2 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h630 : (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h629 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicVRXQJ3DJSTRX (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factTE6E7PTM4ZNU factHK2IXTNI7RRC factVOK4WW6H24IE h630
  exact h629
theorem factXADWT2GUID4E : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact3I7WSCRIXY7S : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factXADWT2GUID4E (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem factYRVPQ3QFTO2H : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem factCQRCTFN4WQS2 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem factUWJ5QALIGAHT : CompactSpace Unit :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRVPQ3QFTO2H factCQRCTFN4WQS2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact6KX7BNVQRFFG : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factXADWT2GUID4E (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem factCQR7XACGEEDB : Subsingleton Unit := inferInstance
theorem fact56263QZYBQ4A : DiscreteTopology Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem factMX2RCWVFLGQL : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem factKLZ5NKU754W7 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact7RZSVCYMOY77 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem factMRLWKAAAPLYF : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factXADWT2GUID4E (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem factOLGLR5ZMB4EB : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem factVI2MFZXAHSYN : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic2ONNXVYZFURY _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem factZQSFFM3NNBZF : LocallyConnectedSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem factFMB24NQOEDL6 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
theorem factIQA5ETZ4WE6D : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem factG36JZNA7RK5Y : TopologyByExample.PunctiformSpace Unit :=
  propLogicFAPPPUOKIOFK _ _ _ factCQRCTFN4WQS2 factXADWT2GUID4E (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem factOKPNDP4FG3A3 : SecondCountableTopology Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem factOJZBE3JPJAET : TopologicalSpace.SeparableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem factJ6SKHGAGWVHS : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact4D5NKS2MQEVE : T0Space Unit :=
  propLogic2ONNXVYZFURY _ _ factXADWT2GUID4E (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact3FCIORDIKNBW : T2Space Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem factGXCD5IOTW6PQ : T1Space Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact3FCIORDIKNBW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem factYWKN43VUY37S : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic2ONNXVYZFURY _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact6RO6MRN2JPXT : TotallyDisconnectedSpace Unit :=
  propLogicVXPYTCAQVOBL _ _ _ factUWJ5QALIGAHT factG36JZNA7RK5Y (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem factKE7NWQH5YH4U : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogicAHLBXSEGHYIE _ _ factVFGF4EY7LHEF («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem factFRIZUOMV3AWQ : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic5NROYUJ75XQI _ _ _ _ _ _ _ _ factRSWT63ZE73VV factHOXYCXMPGV2K («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact6TTNLTE7KU5N : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem factI5XKYE2TLSHR : T0Space (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ fact653MRF5ZY6ZJ («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem factLEYTNCXV3O3B : T1Space (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact62R5D6IZTYWE : T2Space (OnePoint ℕ) :=
  propLogicEKXBWKHCEO2D _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact4WSYKLXBZIHL : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem factXKGAJDMB4VGW : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factPVIOK2PCUB2S : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem factYFKWGB767YKK : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factPVIOK2PCUB2S (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factBOUAPUXFDJCB : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem factOPB4EI3TOZ66 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem factDE4FV4DAZ443 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factOPB4EI3TOZ66 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factOWQD2UW4V7ER : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factDE4FV4DAZ443 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factGA2W32FWTYA4 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem factUQ752RRYFBVT : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factGA2W32FWTYA4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factDT3LUYZLND3I : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factBOUAPUXFDJCB (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factOZWENQLBHZBL : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogicAG2BXBH5NPGK _ _ _ _ _ factYFKWGB767YKK factUQ752RRYFBVT factXKGAJDMB4VGW factDT3LUYZLND3I (fun _ _ _ _ ↦ «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factKBFQWTC7Y2IS : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem factJUEEDXPLXSWP : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLTJYJWAOQKXH : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h701 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h700 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) factKBFQWTC7Y2IS factJUEEDXPLXSWP h701
  exact h700
theorem factKQ7V5K6DEPVM : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factLTJYJWAOQKXH (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factUOF42N37FY5Z : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h705 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h705
theorem factA32YXRXOM3BS : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h706 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicBTI3WTX5LYSO _ _ factUOF42N37FY5Z (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact6ZK5UQVYNU3M : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factOWQD2UW4V7ER factUQ752RRYFBVT factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factS64TRGGBJP6S : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factPVIOK2PCUB2S (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factVJ6VAE4Z6IGO : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ fact4WSYKLXBZIHL factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact3NJMOD33LRSJ : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factHO7QWCBHZ2VK : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factVJ6VAE4Z6IGO (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact2MTBVXYC5KBK : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factDHMRKGDYTXMA : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicCEAWPNL42FWE _ _ _ factDE4FV4DAZ443 factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factU3RVIWOTOW3R : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factDHMRKGDYTXMA (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factY42TUINYXXL3 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factU3RVIWOTOW3R (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact6BSCJ45W2TYO : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.sequence
theorem factNCYQ6VEC3MDJ : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.sequence
theorem fact76YJLLETEPHO : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLTAGBHTKUEOV : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h726 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h725 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicNDFIW4KYMVYV (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factNCYQ6VEC3MDJ fact76YJLLETEPHO h726
  exact h725
theorem factDDOSPPBUBF6Q : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.sequence
theorem fact2MUBQA6TFYGG : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.small
theorem fact6MRFNYI7H55C : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.sequence
theorem factDASTZEBT2F6N : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factDKS7NG42Q6NL : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h729 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h728 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) factDASTZEBT2F6N h729
  exact h728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2P7R3HESZ2CF : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h730 : (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h727 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicHSOW4744KAQM (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factDKS7NG42Q6NL h730
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBR3KXDTNNW6T : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h732 : (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : Finite TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h731 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicHSOW4744KAQM (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact76YJLLETEPHO h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factXCMQPJG3UOEC : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h734 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h733 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicBTI3WTX5LYSO (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact6MRFNYI7H55C h734
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHIYB4DB4QATG : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h736 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h735 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicBTI3WTX5LYSO (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factXCMQPJG3UOEC h736
  exact h735
theorem factLP4GSNQSHKC4 : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.sequenceSecond
theorem factMG2GZLBENSWA : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factD5Y2DS2KEIYQ : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h739 : (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h738 : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := propLogicOVQ5B3QYRHE2 (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) factMG2GZLBENSWA h739
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factYZRSGHNWLKWM : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h740 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h737 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicIJ26MKNSFQHJ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact6BSCJ45W2TYO factD5Y2DS2KEIYQ fact2P7R3HESZ2CF h740
  exact h737
theorem factHSPJ4BAL3LCY : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHO7VPIDIIJSP : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h742 : (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h741 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicBTI3WTX5LYSO (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factDASTZEBT2F6N h742
  exact h741
theorem factQWG33HFA5PGD : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem factJ2ITZT25VVIK : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogicNXLAYIACK4BU _ _ _ factMZ2LXXFHRAEG factQWG33HFA5PGD (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem factTM3LCZSLVVYA : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem factGRM6OWOKXTJR : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
theorem factI23W3EFZM5RH : ¬(Countable ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factTM3LCZSLVVYA factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem factQAHQQ64WXGSH : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem factNBOD5V3M76RA : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ fact2DAQQPSB2EQA factI23W3EFZM5RH (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem factYQUULD2MIZOO : ¬(DiscreteTopology ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factGL3NJRTX2I7V factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem factEHXG6KG7HX76 : ¬(Finite ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factORBRTPO755C3 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem factDFQWE6BEEUNS : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogicHSOW4744KAQM _ _ factQWG33HFA5PGD (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem factIFUZKMYVQ2NW : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact7XPW3ZPNTAOP : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factIFUZKMYVQ2NW (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact6YMX73T23BJ4 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact35ERTFUR3A7U : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogicSBP4YBKOUWC6 _ _ _ fact3HSLZOPX4KLE fact6YMX73T23BJ4 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem factLYEEXVTCGFNW : SecondCountableTopology ℝ :=
  propLogic2ONNXVYZFURY _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem factWWVGM5OLRIDM : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
theorem factHRAXUX5YIX7D : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact3YIV6YFKUHWB : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem factK45HLFONMGDF : PreirreducibleSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.preirreducibleSpace
theorem factICOYRXCIY2FU : TopologyByExample.StronglyConnectedSpace TopologyByExample.RightOrderIntegers :=
  propLogic2ONNXVYZFURY _ _ factK45HLFONMGDF (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.RightOrderIntegers)))
theorem factH34ARYJTSNWN : ¬(IndiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ factHRAXUX5YIX7D (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem factCCYZ2FND2LAO : ¬(CompletelyRegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogicNDFIW4KYMVYV _ _ _ factICOYRXCIY2FU factH34ARYJTSNWN (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.RightOrderIntegers)))
theorem factTEDZYHMKBGX3 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
theorem fact2GQJWAZSM2EO : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
theorem fact2JODTALIJVRX : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ fact3YIV6YFKUHWB (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem factO7FOLWBN6ENG : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ factHRAXUX5YIX7D (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem factWMKASNDA4PTP : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
theorem factNQLT7OLT2G5I : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogicHSOW4744KAQM _ _ factWMKASNDA4PTP (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
theorem factZEUS3VS4M4W5 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem factXWGZ7EMFAFH6 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogicOVQ5B3QYRHE2 _ _ factZEUS3VS4M4W5 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact5SD6HVQIKWQQ : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogicOVQ5B3QYRHE2 _ _ factXWGZ7EMFAFH6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem factSTKKJ5HLS7ER : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ fact3YIV6YFKUHWB (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem factAPPI3QHSIYZY : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogicNDFIW4KYMVYV _ _ _ factZEUS3VS4M4W5 factSTKKJ5HLS7ER (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact7VT7ZTXDM3YF : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
theorem factL3NYZXRXNYJP : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ fact7VT7ZTXDM3YF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem factOD5M4U5DSVIS : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogicHSOW4744KAQM _ _ factL3NYZXRXNYJP (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem factTHT3GLHV6ZFE : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic2ONNXVYZFURY _ _ factXWGZ7EMFAFH6 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem factIYWGLVPZGCOI : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ fact3YIV6YFKUHWB (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem factWZ2BPUSJCDT2 : SecondCountableTopology TopologyByExample.RightOrderIntegers := TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.secondCountableTopology
theorem factB7GT73JWASWC : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem factVUAGT3M6NNW3 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factWWVGM5OLRIDM factB7GT73JWASWC fact2JODTALIJVRX (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
theorem factR7RAPR2XMVPV : ¬(TotallySeparatedSpace TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ factL3NYZXRXNYJP (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem factFDPGZ3E24H55 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem factPHJ3POTOXQDZ : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factFDPGZ3E24H55 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem factJ3UC2RHH7UXC : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem factMKBUQYRUGJAX : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem factYZHUYVP3R4CV : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite :=
  propLogicB6XQEAJICZUX _ _ _ factJ3UC2RHH7UXC factMKBUQYRUGJAX (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite)))
theorem factBHEO7RU42RHV : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem factCDXQKNSJEIR6 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact23SI44P6WRE5 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factCDXQKNSJEIR6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem factQPQ4FORIZAMK : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem factD4TATKTA5UQ2 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLYBU27RU4FWY : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h801 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h800 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) factQPQ4FORIZAMK factD4TATKTA5UQ2 h801
  exact h800
theorem factEEO7UPNIHAN2 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factJ3UC2RHH7UXC factMKBUQYRUGJAX factLYBU27RU4FWY (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem factKUXIFN5RZK33 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factQPQ4FORIZAMK (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem factKWMVFUOKVHNZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factKUXIFN5RZK33 factPHJ3POTOXQDZ factEEO7UPNIHAN2 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem factMAVZJS7AY3QH : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factFDPGZ3E24H55 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem factAQ7LD2JMBBD4 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factMAVZJS7AY3QH (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem factTVPPVCXOZJQN : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factLYBU27RU4FWY (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem factZOR4BNRAW66J : T1Space TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factMKBUQYRUGJAX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem factAXQSEXQ7OBXG : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZOR4BNRAW66J factLYBU27RU4FWY (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem factHP2HSHM6QWXE : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogicHXGCY2TARWSJ _ _ _ factAQ7LD2JMBBD4 factEEO7UPNIHAN2 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem factRHFXDT2UNJ3I : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factTVPPVCXOZJQN (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem factMHQJOWJFUAW4 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ fact23SI44P6WRE5 factZOR4BNRAW66J factRHFXDT2UNJ3I (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
theorem fact2B6SZR7KNOQT : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factCDXQKNSJEIR6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
theorem factBNF5MKGZRWIZ : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factBHEO7RU42RHV (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem factVXCSWHPJNGPV : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factMAVZJS7AY3QH factZOR4BNRAW66J factTVPPVCXOZJQN (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem factID4V6FQ3TMB4 : T0Space TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factFDPGZ3E24H55 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem factKGFNC57YATKV : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factPHJ3POTOXQDZ factID4V6FQ3TMB4 factTVPPVCXOZJQN (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem factNK5X2I7OBCKB : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factMAVZJS7AY3QH (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem factM4PZJ2ZUL7AE : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic35ABAMOZBBM3 _ _ _ fact23SI44P6WRE5 factTVPPVCXOZJQN (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem factRI5SVWIPDNZM : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factM4PZJ2ZUL7AE (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact54MAI3LKEJGR : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.noncomm
theorem factSYIKKAXJGJJL : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
theorem fact2XJLIB2NTCXG : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_anticompactSpace
theorem factZW3OZC3K4PKQ : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.countable
theorem fact3IJKEGW572D6 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factI7RDA5EZ6A5Z : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h842 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h841 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact3IJKEGW572D6 h842
  exact h841
theorem factTGYVKVEYZRAB : ¬(CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact72N4Z2IDKFW4 : ¬(PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h844 : (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h843 : ¬(PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factTGYVKVEYZRAB h844
  exact h843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factOPMNS5YWHT5I : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h845 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h840 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicHCJW77YT22FH (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) factZW3OZC3K4PKQ factI7RDA5EZ6A5Z fact72N4Z2IDKFW4 h845
  exact h840
theorem factMNYLECT6UHUE : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.t0Space
theorem factJEVVHKOKX6MI : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factQI3OOYKR4LIB : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h848 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h847 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factJEVVHKOKX6MI h848
  exact h847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factT43CRSWL3C34 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h849 : (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h846 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBFOLFK26BPED (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) factMNYLECT6UHUE factI7RDA5EZ6A5Z factQI3OOYKR4LIB factTGYVKVEYZRAB h849
  exact h846
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGLTI63HFID3I : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h850 : (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X)) → (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := X) (h1 := h1) (h3 := h3) : CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h839 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicF6NSBJ5JMA4U (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) factOPMNS5YWHT5I factT43CRSWL3C34 factTGYVKVEYZRAB h850
  exact h839
theorem factIO3Y4VNXLIKJ : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factOCQZJXH2HSWS : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h854 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h853 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factIO3Y4VNXLIKJ h854
  exact h853
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factAJINTHBP4JE7 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h855 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h852 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factOCQZJXH2HSWS h855
  exact h852
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factNEHN2ICPOTXH : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h856 : (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h851 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2SQ2YRDKP7F7 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) factMNYLECT6UHUE factAJINTHBP4JE7 factOPMNS5YWHT5I h856
  exact h851
theorem factKJPFKHJNOJMN : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2ENH3QQB5665 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h859 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h858 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact3IJKEGW572D6 h859
  exact h858
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factIZH7QU7VBNJY : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h860 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h857 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact2ENH3QQB5665 h860
  exact h857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factK6FTKESJBT67 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h862 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h861 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicB6XQEAJICZUX (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factZW3OZC3K4PKQ factIO3Y4VNXLIKJ h862
  exact h861
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBZWODSYGUMSS : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h864 : (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h863 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) factKJPFKHJNOJMN h864
  exact h863
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factDKQTO2OOPHGS : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h866 : (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h865 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact2XJLIB2NTCXG h866
  exact h865
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factNR2V3EE7O2ON : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h868 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h867 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) factKJPFKHJNOJMN h868
  exact h867
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factXNK2ZA4GSW3G : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h870 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h869 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factOCQZJXH2HSWS h870
  exact h869
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factW3YTDYUTIBJC : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h872 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h871 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicMRIYWJYDYRXC (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) factK6FTKESJBT67 factSYIKKAXJGJJL factDKQTO2OOPHGS h872
  exact h871
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2ESYDIVR5OIA : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h874 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h873 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact54MAI3LKEJGR h874
  exact h873
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factPLFX27NQDOY7 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h876 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h875 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicHXGCY2TARWSJ (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factOCQZJXH2HSWS factBZWODSYGUMSS h876
  exact h875
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact4STSRSDFCY5H : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h878 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h877 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic35ABAMOZBBM3 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) factAJINTHBP4JE7 factW3YTDYUTIBJC h878
  exact h877
theorem factNS7TNJQWK57P : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem factNRZEHJD6EXPZ : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem factHFXPN4PNM25W : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogicOVQ5B3QYRHE2 _ _ factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact7YO3HVWYXSFN : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogicOVQ5B3QYRHE2 _ _ factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
theorem factEESTFQEKLRP7 : ¬(CompletelyNormalSpace TopologyByExample.SierpinskiCube) := TopologyByExample.MediumCluster1MainClosures.SierpinskiCube.not_completelyNormalSpace
theorem factGCLO5JYUA56H : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem factCW52WQBCEBFA : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
theorem factFWZTPG3JZEXI : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogicPO62FX7M2V75 _ _ _ factGCLO5JYUA56H factCW52WQBCEBFA (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem factCPTKULBCP4ZE : ¬(RegularSpace TopologyByExample.SierpinskiCube) :=
  propLogicBTI3WTX5LYSO _ _ factFWZTPG3JZEXI (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
theorem factTV67VG7S66HP : ¬(CompletelyRegularSpace TopologyByExample.SierpinskiCube) :=
  propLogicHSOW4744KAQM _ _ factCPTKULBCP4ZE (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SierpinskiCube)))
theorem factUM2HW7JKITDA : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem factXHD5ACIUGPDJ : TopologyByExample.CountableEndomorphisms TopologyByExample.SierpinskiCube :=
  propLogicOVQ5B3QYRHE2 _ _ factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.SierpinskiCube)))
theorem fact3I4DZZABZ7YY : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic2ONNXVYZFURY _ _ factXHD5ACIUGPDJ (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factN2L5APCGJEX6 : ¬(∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) := by
  have h895 : (∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.SierpinskiCube) := by
    clear * -
    let X : Type _ := TopologyByExample.SierpinskiCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.SierpinskiCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.SierpinskiCube)
  have h894 : ¬(∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.SierpinskiCube) (∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) factEESTFQEKLRP7 h895
  exact h894
theorem factWV6UURYYNDCH : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogicHSOW4744KAQM _ _ factN2L5APCGJEX6 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.SierpinskiCube)))
theorem factOYUO3YOL4CLH : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic2ONNXVYZFURY _ _ factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
theorem factILKWPTL2P7IH : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic2ONNXVYZFURY _ _ factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem fact4JWEU65XFI3G : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
theorem factRC7LZY3NN4W3 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogicBTI3WTX5LYSO _ _ factCW52WQBCEBFA (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact67B4I3KE4OFY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogicHSOW4744KAQM _ _ factRC7LZY3NN4W3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
theorem fact7PQAJ3FAEB2Q : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ factHFXPN4PNM25W factGCLO5JYUA56H factCW52WQBCEBFA (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem factXQSY6M62PGWG : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogicB6XQEAJICZUX _ _ _ factNRZEHJD6EXPZ factGCLO5JYUA56H (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
theorem factNGA6SYZUZGCU : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic2ONNXVYZFURY _ _ factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem factUOB3GQPHTS3Z : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogicBTI3WTX5LYSO _ _ fact7PQAJ3FAEB2Q (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem factJHSE6KTDTYG2 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic2ONNXVYZFURY _ _ factOYUO3YOL4CLH (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
theorem factE242QO2MHVOD : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogicBTI3WTX5LYSO _ _ factRC7LZY3NN4W3 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factL6KVHVO2EGHX : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h918 : (((TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h917 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogicNACS6WE5I6RT (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact3YS6O62ATBSA h918
  exact h917
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factCFYFUCU4DNPT : ¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h920 : ((CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h919 : ¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogicFV2LFWBCLOWO (CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factLTAGBHTKUEOV h920
  exact h919
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factIOF4YU4KCPCF : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h922 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-compact-open» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))))
  have h921 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := propLogicTWK3FB4CZPDA (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factGXXVPBJFPMQL fact6BSCJ45W2TYO factZKN5BOKDKZSV factDDOSPPBUBF6Q fact3YS6O62ATBSA h922
  exact h921
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factMOUEHFW7UKLN : ¬(CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h924 : ((CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h923 : ¬(CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factTQTE5RG7DMWT h924
  exact h923
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factFUAMKTCQBH5E : Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h926 : ((Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable» (X := X) (Y := Y) : (Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h925 : Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := propLogicEZ2KJRZJYXM4 (Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) factIIB4AQ7RBGO6 fact2MUBQA6TFYGG h926
  exact h925
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZNP2IBMNBKNH : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h928 : (((TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h927 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogicJTINVRQPEKBV (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact6MRFNYI7H55C h928
  exact h927
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact4LWH42LB5SQL : ¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h930 : ((DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h929 : ¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) factRHSTYAX2KI6Y h930
  exact h929
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factNUV6Q7SECCAW : ¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h932 : ((Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h931 : ¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) factVOK4WW6H24IE h932
  exact h931
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJXPBMY2KWDQR : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h934 : (((TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h933 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogicNACS6WE5I6RT (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) factUFN2K6JJDM6O h934
  exact h933
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBUFAJEPDVRM6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h936 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-finitely-many-orbits-right» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h935 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic672ELI36XUNP (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factGXXVPBJFPMQL fact6BSCJ45W2TYO fact3YS6O62ATBSA fact76YJLLETEPHO h936
  exact h935
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factV5T5XNXJ7KB3 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h938 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h937 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factYVVYWOO3DBXY h938
  exact h937
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factNYEA4OZFVBWO : TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h940 : ((TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h939 : TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := propLogicEZ2KJRZJYXM4 (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact6QJ4D6LP3WFU factNCYQ6VEC3MDJ h940
  exact h939
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factI2KY4QA65TGZ : ¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h942 : (((TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h941 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogicNACS6WE5I6RT (TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact2JZ5UUCMZ6QT h942
  exact h941
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHVWHC4L2B3VL : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h944 : ((TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h943 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factP57UQHXQM3LR h944
  exact h943
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJHR5EOMBKP4S : T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h946 : ((T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h945 : T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := propLogicEZ2KJRZJYXM4 (T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact7BIJCFAQEN3C factD5Y2DS2KEIYQ h946
  exact h945
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factN3Q2TF2I57VD : T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h948 : ((T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h947 : T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := propLogicEZ2KJRZJYXM4 (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) factJEE7MVX2YQSP factMG2GZLBENSWA h948
  exact h947
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factCJA3CNOSRGXH : ¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h950 : ((T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h949 : ¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) factIKW46DE2LRAC h950
  exact h949
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factWOTL4KAB2VOR : TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h952 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-torsion-homeo» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))))
  have h951 : TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := propLogic6X3J7RIQC25A (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) factGXXVPBJFPMQL fact6BSCJ45W2TYO factSK3WTCQKJSGV factHSPJ4BAL3LCY fact3YS6O62ATBSA h952
  exact h951
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGBU5POWWH7ZF : ¬(TotallySeparatedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h954 : ((TotallySeparatedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h953 : ¬(TotallySeparatedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (TotallySeparatedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact3IKAPSEDY4U2 h954
  exact h953
theorem factNKNKZXEBNDPL : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
theorem fact47AJEK7Q6DQ2 : ¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factBOUAPUXFDJCB («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factQGQNNO6HWIOY : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
theorem factMN55CKCDYSKJ : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicOVQ5B3QYRHE2 _ _ factQGQNNO6HWIOY (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
theorem factMDOX3BF3HB4G : ¬(Countable (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factOZWENQLBHZBL («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factOWKRUNYQG3RS : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factKBFQWTC7Y2IS factKBFQWTC7Y2IS («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem factMTO3M5U7CC46 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicDQ53D6FEWALC _ _ _ factKBFQWTC7Y2IS factOWKRUNYQG3RS («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factTVSSW2OXBQ3Z : ¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factYLN5XRACHJLC : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogicNDFIW4KYMVYV _ _ _ factMTO3M5U7CC46 factTVSSW2OXBQ3Z (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
theorem factBNGXWQ3LWKLC : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicOVQ5B3QYRHE2 _ _ factQGQNNO6HWIOY (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
theorem factCNDY5FFJIAC5 : ¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factKQ7V5K6DEPVM («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factE3G6L5VJYG5K : ¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factDT3LUYZLND3I («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factDCKW7ERRPXLZ : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogicHXGCY2TARWSJ _ _ _ factBNGXWQ3LWKLC factMDOX3BF3HB4G (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
theorem fact2SUL7XWXYBGW : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicUJMSL3HGKMLX _ _ fact6ZK5UQVYNU3M fact6ZK5UQVYNU3M («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem factMTOKYK6RXLOZ : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogicRHGOBAVQJMDQ _ _ _ fact6ZK5UQVYNU3M fact2SUL7XWXYBGW («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factXBQ2HBAFCZAO : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factS64TRGGBJP6S factS64TRGGBJP6S («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem factD6L7LYNACWEL : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicDQ53D6FEWALC _ _ _ factS64TRGGBJP6S factXBQ2HBAFCZAO («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factXMI3YSOQXRUE : ¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogicBTI3WTX5LYSO _ _ factNKNKZXEBNDPL (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
theorem factRZW3WNP4MHD4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factDXUT3C42OQ6E : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ fact2MTBVXYC5KBK fact2MTBVXYC5KBK («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem factRLDFNOOPSIGS : T0Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicDQ53D6FEWALC _ _ _ fact2MTBVXYC5KBK factDXUT3C42OQ6E («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factRXJG7ITGY3Z3 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factUQ752RRYFBVT factUQ752RRYFBVT («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem factP56JYJ7SVDER : T1Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicDQ53D6FEWALC _ _ _ factUQ752RRYFBVT factRXJG7ITGY3Z3 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factXCERUTNV736S : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factGA2W32FWTYA4 factGA2W32FWTYA4 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem factEEIFP45WU6IQ : T2Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicDQ53D6FEWALC _ _ _ factGA2W32FWTYA4 factXCERUTNV736S («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factZSUHCUGHHOXJ : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogic2ONNXVYZFURY _ _ factQGQNNO6HWIOY (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
theorem factMYCIUQKCSB6H : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factU3RVIWOTOW3R («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factFUKELX2BLOR3 : ¬(TotallySeparatedSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
  propLogic5AHXCUDKUIYD _ _ _ factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem factLVJBCTU7ZSYT : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact4WUNBJAIIFDP : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem factPWAVRZOKONXE : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem factSS6P6ERTSIAR : T2Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact5JPBM4WDLINM : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogicB6XQEAJICZUX _ _ _ fact4WUNBJAIIFDP factSS6P6ERTSIAR (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem factS4LGU2DRFLIA : PreconnectedSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem factUN2MJVDYFL6M : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact2ITWKRYHGREN : ¬(DiscreteTopology unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factUN2MJVDYFL6M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem factXFQCT3HWLR65 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem factG5PJV4MCKXPT : T1Space unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factSS6P6ERTSIAR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem factNU54JUMEUMW7 : ¬(Subsingleton unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLVJBCTU7ZSYT (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem factJWK5HB6SLX2M : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factS4LGU2DRFLIA factG5PJV4MCKXPT factNU54JUMEUMW7 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact22KFVVZJBSGR : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic2ONNXVYZFURY _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem factEMRU5SGVZJPA : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem factA5JIJKCBSY3V : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogicCEAWPNL42FWE _ _ _ factS4LGU2DRFLIA factEMRU5SGVZJPA (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact525DNL55A5AQ : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem factT7JRU7IEPCOS : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4SX2UIMPHRR6 _ _ factUN2MJVDYFL6M (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem factYLYQLWGB652H : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factA5JIJKCBSY3V (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
theorem factRUTNTL5GGJM3 : T0Space unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factG5PJV4MCKXPT (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem factV37E7SMVNWYK : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact525DNL55A5AQ (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem factE2CNKZ7YCZ4Q : ¬(TotallySeparatedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factV37E7SMVNWYK (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
