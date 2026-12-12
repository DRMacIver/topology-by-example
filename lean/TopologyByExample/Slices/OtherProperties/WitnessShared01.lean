/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AppertSpace
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.KhalimskyLine
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LambdaCovering
public import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaLocalConnectedness
public import TopologyByExample.Spaces.LambdaMetacompactness
public import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedRadiusMetacompact
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EndomorphismMore
public import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedOrders
public import TopologyByExample.Theorems.FixedPlanes
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreLong
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SquareConeArcs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WeaklyLindelof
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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1 : T2Space TopologyByExample.Appert :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact2 : T1Space TopologyByExample.Appert :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact3 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic42 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact6 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact7 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact8 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic87 _ _ _ _ fact7 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact10 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact11 : NormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact12 : Countable TopologyByExample.Appert := inferInstance
theorem fact13 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact14 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact15 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic88 _ _ _ _ _ fact11 fact1 fact13 fact14 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact16 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact17 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic42 _ _ _ fact14 fact4 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact18 : LindelofSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact19 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact18 fact9 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact20 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic46 _ _ _ _ fact12 fact2 fact11 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact21 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact22 : ¬(Finite TopologyByExample.Appert) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact23 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic0 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact24 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact23 fact4 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact25 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact26 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic30 _ _ fact23 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)))
theorem fact27 : HereditarilyLindelofSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.Appert)))
theorem fact28 : TopologyByExample.PseudonormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Appert)))
theorem fact29 : RegularSpace TopologyByExample.Appert :=
  propLogic19 _ _ _ fact2 fact28 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact30 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ _ fact27 fact29 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic22 _ _ _ fact14 fact4 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact33 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact34 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact35 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact36 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact37 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact38 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic89 _ _ _ fact22 fact26 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem fact39 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact40 : T0Space TopologyByExample.Appert :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact41 : T25Space TopologyByExample.Appert :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact42 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
theorem fact43 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact44 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact45 : T2Space TopologyByExample.ArensSquare := inferInstance
theorem fact46 : Countable TopologyByExample.ArensSquare := inferInstance
theorem fact47 : SigmaCompactSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact48 : TotallyDisconnectedSpace TopologyByExample.ArensSquare := inferInstance
theorem fact49 : T1Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
theorem fact50 : T0Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
theorem fact51 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
theorem fact52 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact53 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic23 _ _ _ fact50 fact52 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
theorem fact54 : ¬(NormalSpace TopologyByExample.ArensSquare) :=
  propLogic90 _ _ _ _ _ fact45 fact47 fact48 fact53 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
theorem fact55 : ¬(CompletelyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact56 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact57 : ¬(CompletelyRegularSpace TopologyByExample.ArensSquare) :=
  propLogic42 _ _ _ fact50 fact56 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact58 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact59 : ¬(PreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic32 _ _ _ fact46 fact58 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.ArensSquare)))
theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition61 : Nonempty TopologyByExample.ArensSquare := by
  have h104 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  exact h104
theorem fact62 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h105 : Nonempty TopologyByExample.ArensSquare := condition61
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
theorem fact63 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic91 _ _ _ fact60 fact62 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
theorem fact64 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
theorem fact65 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
theorem fact66 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
theorem fact67 : LindelofSpace TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ArensSquare)))
theorem fact68 : ¬(LocallyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic22 _ _ _ fact48 fact64 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact69 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ArensSquare)))
theorem fact70 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic11 _ _ _ fact69 fact64 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact71 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact72 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ArensSquare)))
theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic27 _ _ _ fact69 fact62 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensSquare)))
theorem fact74 : ¬(PerfectlyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact75 : ¬(RegularSpace TopologyByExample.ArensSquare) :=
  propLogic8 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact76 : TopologicalSpace.SeparableSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ArensSquare)))
theorem fact77 : ¬(SeqCompactSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact78 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic17 _ _ _ fact45 fact75 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ArensSquare)))
theorem fact79 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
theorem fact80 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact81 : CompactSpace TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.compactSpace
theorem fact82 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_stronglyConnectedSpace
theorem fact83 : ¬(NormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic92 _ _ _ _ fact81 fact80 fact82 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact84 : ¬(CompletelyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact85 : T0Space TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.t0Space
theorem fact86 : ¬(T1Space TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_t1Space
theorem fact87 : ¬(R0Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic32 _ _ _ fact85 fact86 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact88 : ¬(RegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact89 : ¬(CompletelyRegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact90 : ¬(LocallyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic44 _ _ _ fact79 fact82 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact91 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact92 : ¬(T2Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact93 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact94 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic44 _ _ _ fact80 fact82 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact95 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact96 : SigmaCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact97 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact98 : ¬(TotallySeparatedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact99 : ¬(T25Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact100 : WeaklyLocallyCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact101 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic23 _ _ _ fact85 fact98 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact102 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact103 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact104 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact105 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact106 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact107 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact108 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact109 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic32 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact110 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact111 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact112 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact113 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact114 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact113 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact115 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact116 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact117 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact118 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact119 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact120 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact121 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact122 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact123 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact124 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact125 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact126 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact127 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact128 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact129 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact130 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact131 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact132 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact133 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact134 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact135 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact136 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic23 _ _ _ fact107 fact132 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact137 : Finite Bool :=
  have h220 : Finite Bool := inferInstance
  let : Finite Bool := h220
  (by
    let X := Bool
    let h_finite := h220
    exact (inferInstance))
theorem fact138 : CompactSpace Bool :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact139 : CompactSpace (ℕ → Bool) :=
  propLogic10 _ _ fact138 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact140 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact141 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h224 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h223 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact140 h224
    exact h223
theorem fact142 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact143 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact144 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic10 _ _ fact143 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact145 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact146 : ¬(Subsingleton Bool) :=
  have h233 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h233
  (by
    let X := Bool
    let h_nontrivial := h233
    exact (not_subsingleton X))
theorem fact147 : ¬(PreconnectedSpace Bool) :=
  propLogic8 _ _ _ fact145 fact146 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact148 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic9 _ _ fact147 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact149 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem fact150 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic13 _ _ fact146 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact151 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact152 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact153 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact154 : FirstCountableTopology (ℕ → Bool) :=
  propLogic10 _ _ fact153 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact155 : TopologyByExample.DoorSpace Bool :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition156 : Nonempty Bool := by
  have h251 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h251
  have h250 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h251
    exact (inferInstance))
  exact h250
theorem fact157 : TopologyByExample.HasClosedPoint Bool :=
  have _h252 : Nonempty Bool := condition156
  propLogic2 _ _ fact155 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem fact158 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic14 _ _ fact157 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact159 : SecondCountableTopology (ℕ → Bool) :=
  propLogic10 _ _ fact152 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact160 : LindelofSpace (ℕ → Bool) :=
  propLogic1 _ _ fact159 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact161 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ fact147 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact162 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact163 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ _ fact162 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact164 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact165 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic10 _ _ fact164 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact166 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact167 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact168 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic9 _ _ fact162 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact169 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact170 : RegularSpace Bool :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact171 : RegularSpace (ℕ → Bool) :=
  propLogic10 _ _ fact170 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact172 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact173 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic10 _ _ fact172 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact174 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact175 : SeqCompactSpace Bool :=
  propLogic38 _ _ _ fact138 fact174 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact176 : SeqCompactSpace (ℕ → Bool) :=
  propLogic10 _ _ fact175 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact177 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic93 _ _ fact138 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact178 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℕ → Bool)))
theorem fact179 : T0Space Bool :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact180 : T0Space (ℕ → Bool) :=
  propLogic10 _ _ fact179 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact181 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic38 _ _ _ fact145 fact137 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact182 : T1Space Bool :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact183 : T1Space (ℕ → Bool) :=
  propLogic10 _ _ fact182 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact184 : T2Space Bool :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact185 : T2Space (ℕ → Bool) :=
  propLogic10 _ _ fact184 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact187 : TotallyDisconnectedSpace Bool :=
  propLogic94 _ _ _ _ fact138 fact151 fact186 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact188 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic10 _ _ fact187 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact189 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact190 : TotallySeparatedSpace Bool :=
  propLogic40 _ _ _ fact189 fact147 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact191 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic10 _ _ fact190 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact192 : T25Space Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact193 : T25Space (ℕ → Bool) :=
  propLogic10 _ _ fact192 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact194 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic93 _ _ fact138 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact195 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact196 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic10 _ _ fact195 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact197 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact198 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CircleTwoOrigins) := TopologyByExample.WithOrigins.not_closedRetracts
theorem fact199 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact200 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact201 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact202 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact203 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact204 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic27 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact205 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact204 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact206 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact207 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact208 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact209 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact210 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact211 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact212 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact213 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_fixedPointProperty
theorem fact214 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition215 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h352 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h352
theorem fact216 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h353 : Nonempty TopologyByExample.CircleTwoOrigins := condition215
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact217 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact218 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact219 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact220 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact221 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact222 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact223 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact224 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact206 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact225 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact226 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact227 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic7 _ _ _ fact226 fact210 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact228 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact229 : ¬(Subsingleton TopologyByExample.CircleTwoOrigins) :=
  have _h376 : Nonempty TopologyByExample.CircleTwoOrigins := condition215
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact230 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact231 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic23 _ _ _ fact208 fact229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact232 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact233 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact234 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact235 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact236 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic20 _ _ _ fact219 fact200 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact237 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact105 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact238 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic26 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact239 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact122 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact240 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic27 _ _ _ fact238 fact239 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition241 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h402 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h402
theorem fact242 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h403 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  propLogic28 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact243 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact244 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact245 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact246 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact114 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact247 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic10 _ _ fact118 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact248 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact249 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic10 _ _ fact123 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact250 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact251 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact252 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h424 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact253 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact254 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact255 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact133 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact256 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic32 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact257 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h434 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  propLogic28 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact258 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact130 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact259 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact104 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact260 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic10 _ _ fact107 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact261 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h443 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact262 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h446 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  propLogic28 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact263 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h449 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  propLogic28 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact264 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact265 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact135 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact266 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h456 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact267 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact268 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact269 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact268 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact270 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic26 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact271 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact272 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact273 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact272 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact274 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic27 _ _ _ fact270 fact273 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition275 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h472 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h472
theorem fact276 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h473 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic28 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact277 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact278 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact279 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic29 _ _ fact278 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact280 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact281 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic34 _ _ _ fact278 fact280 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact282 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact283 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact284 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact283 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact285 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact286 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact287 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h490 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact288 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact289 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact290 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact291 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact292 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic27 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact293 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact292 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact294 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact295 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact296 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h505 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact297 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact298 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact299 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact300 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact299 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact301 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic32 _ _ _ fact298 fact300 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact302 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h517 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic28 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact303 : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countableSpread
theorem fact304 : ¬(HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact303 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact305 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact306 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact305 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact307 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic26 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact308 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact280 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact309 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact267 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact310 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h532 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact311 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h535 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic28 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact312 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h538 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic28 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact313 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact314 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact315 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic25 _ _ fact314 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact316 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h545 : Nonempty TopologyByExample.NovakSpace.Carrier := condition275
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact317 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact318 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact319 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h551 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h550 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact318 h551
    exact h550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact320 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h553 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h552 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact318 h553
    exact h552
theorem fact321 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact322 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic95 _ _ _ _ fact319 fact320 fact321 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact323 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic52 _ _ _ _ fact320 fact321 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact324 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact325 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact326 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact327 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic96 _ _ _ fact324 fact326 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact328 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact329 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact330 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact331 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact332 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact333 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic97 _ _ _ fact330 fact332 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition334 : Nonempty TopologyByExample.LongRay := by
  have h573 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h573
theorem fact335 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h574 : Nonempty TopologyByExample.LongRay := condition334
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact336 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic98 _ _ fact335 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact337 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact338 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact339 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact340 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h582 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h581 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic7 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact339 fact327 h582
    exact h581
theorem fact341 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact342 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic44 _ _ _ fact327 fact341 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact343 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact344 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic51 _ _ fact343 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact345 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact346 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic52 _ _ _ _ fact320 fact321 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact347 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic52 _ _ _ _ fact320 fact321 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact348 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact349 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact350 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact351 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic51 _ _ fact350 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact352 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ _ fact349 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact353 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact354 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic14 _ _ fact353 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact355 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact356 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact355 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact357 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact330 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact358 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic54 _ _ _ fact320 fact321 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact359 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
theorem fact360 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h614 : Nonempty TopologyByExample.LongRay := condition334
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
theorem fact361 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact326 fact360 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem fact362 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic51 _ _ fact361 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact363 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact364 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic51 _ _ fact363 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact365 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ _ _ fact320 fact321 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact366 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact367 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact368 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact326 fact367 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact369 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic51 _ _ fact368 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact370 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact371 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact372 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h637 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h637
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h637
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact373 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic99 _ _ _ _ fact371 fact370 fact372 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact374 : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.FixedOrders.closedRational
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition375 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h641 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h642 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h641
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h642
  have h640 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h641
    let h_nonempty := h642
    exact (inferInstance))
  exact h640
theorem fact376 : ¬(Subsingleton (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have _h643 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition375
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact377 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ fact373 fact376 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact378 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h647 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h647
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact379 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact380 : CompletelyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact381 : TopologyByExample.HasGenericPoint (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h655 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h655
    exact (TopologyByExample.ClosedRayTopologies.hasGenericPoint h_has_top))
theorem fact382 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.has-generic-point-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact383 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact384 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact385 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic6 _ _ _ fact382 fact384 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact386 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact385 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact387 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact388 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact389 : PreconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact390 : CountablyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact391 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact390 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact392 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact393 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact394 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have _h674 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition375
  propLogic0 _ _ _ fact378 fact371 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact395 : LindelofSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact396 : LocallyPathConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact370 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact397 : LocallyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact396 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact398 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact399 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact398 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact400 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact401 : NormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact380 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact402 : ¬(R0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ fact371 fact398 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact403 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact404 : TopologicalSpace.SeparableSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact405 : SeqCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ _ fact378 fact387 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact406 : SigmaCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact407 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact398 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact408 : ¬(TotallySeparatedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact409 : ¬(T25Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact410 : WeaklyLocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact411 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact412 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact413 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h715 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h715
  (by
    let X := ℕ
    let h_infinite := h715
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact414 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact413 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact415 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h719 : Countable ℕ := inferInstance
  let : Countable ℕ := h719
  have h720 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h720
  (by
    let X := ℕ
    let h_countable := h719
    let h_infinite := h720
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact416 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact417 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic32 _ _ _ fact414 fact416 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact418 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact419 : Countable (CofiniteTopology ℕ) :=
  have h726 : Countable ℕ := inferInstance
  let : Countable ℕ := h726
  (by
    let X := ℕ
    let h_countable := h726
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact420 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h729 : Countable ℕ := inferInstance
  let : Countable ℕ := h729
  (by
    let X := ℕ
    let h_countable := h729
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact421 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact422 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h732 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h732
  (by
    let X := ℕ
    let h_infinite := h732
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact423 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition424 : Nonempty (CofiniteTopology ℕ) := by
  have h734 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h734
  have h733 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h734
    exact (inferInstance))
  exact h733
theorem fact425 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h735 : Nonempty (CofiniteTopology ℕ) := condition424
  propLogic71 _ _ _ _ _ _ fact412 fact420 fact421 fact422 fact423 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact426 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact419 fact425 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact427 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h739 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h739
  (by
    let X := ℕ
    let h_infinite := h739
    exact (inferInstance))
theorem fact428 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact429 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact423 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact430 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact431 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h747 : Nonempty (CofiniteTopology ℕ) := condition424
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact432 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact433 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact434 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic44 _ _ _ fact427 fact415 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact435 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h756 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h756
  (by
    let X := ℕ
    let h_infinite := h756
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact436 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact435 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact437 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact438 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact439 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact435 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact440 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact438 fact439 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact441 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact442 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact443 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact444 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact427 fact429 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact445 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic38 _ _ _ fact419 fact421 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact446 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact435 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact447 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact448 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
theorem fact449 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact450 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact451 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact452 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact449 fact451 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact453 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact454 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact455 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact456 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact457 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact458 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact459 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact460 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition461 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h795 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h795
theorem fact462 : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare :=
  have _h796 : Nonempty TopologyByExample.ConeLexicographicSquare := condition461
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact463 : SigmaCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact464 : LindelofSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact465 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact466 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact467 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact450 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact468 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact469 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact449 fact451 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact470 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact471 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ _ fact451 fact470 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact472 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact473 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact472 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact474 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact475 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact474 fact456 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact476 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact477 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic6 _ _ _ fact465 fact466 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact478 : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic66 _ _ _ _ fact451 fact470 fact477 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact479 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact480 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact476 fact471 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact481 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact482 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact483 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition484 : Nonempty TopologyByExample.LeftRay := by
  have h834 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition485 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h836 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h836
theorem fact486 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h835 : Nonempty TopologyByExample.LeftRay := condition484
  have _h837 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact483 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact487 : ¬(CompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact486 («conditional_rule.countable-power-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact488 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact489 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h842 : Nonempty TopologyByExample.LeftRay := condition484
  propLogic51 _ _ fact488 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact490 : ¬(CompletelyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic12 _ _ fact489 («conditional_rule.countable-power-completely-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact491 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact492 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact493 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic32 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact494 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact493 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact495 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact496 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h853 : Nonempty TopologyByExample.LeftRay := condition484
  have _h854 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact495 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact497 : ¬(CompletelyRegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact496 («conditional_rule.countable-power-completely-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact498 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact499 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact500 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact501 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic38 _ _ _ fact499 fact500 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact502 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact498 fact501 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact503 : SeqCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic10 _ _ fact502 («conditional_rule.countable-power-sequentially-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact504 : CountablyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact505 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact506 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact507 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact505 fact506 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact508 : ExtremallyDisconnected (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic100 _ _ fact507 («conditional_rule.countable-power-extremally-disconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact509 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h871 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic51 _ _ fact481 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact510 : ¬(LindelofSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic12 _ _ fact509 («conditional_rule.countable-power-lindelof» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact511 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact512 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact511 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact513 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact506 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact514 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact512 fact513 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact515 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact516 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact517 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact506 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact518 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact519 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact516 fact518 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact520 : LocallyConnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic101 _ _ _ fact514 fact519 («conditional_rule.countable-power-locally-connected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact521 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact522 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact523 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h896 : Nonempty TopologyByExample.LeftRay := condition484
  have _h897 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact522 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact524 : ¬(TopologicalSpace.MetrizableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact523 («conditional_rule.countable-power-metrizable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact525 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact526 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact525 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact527 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact505 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact528 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic38 _ _ _ fact526 fact527 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact529 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact530 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic38 _ _ _ fact529 fact517 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact531 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact528 fact530 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact532 : TopologyByExample.UltraconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic10 _ _ fact531 («conditional_rule.countable-power-ultraconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact533 : NormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact534 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact535 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h918 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic51 _ _ fact534 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact536 : ¬(PerfectlyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic12 _ _ fact535 («conditional_rule.countable-power-perfectly-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact537 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h923 : Nonempty TopologyByExample.LeftRay := condition484
  have _h924 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact494 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact538 : ¬(RegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact537 («conditional_rule.countable-power-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact539 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact540 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h931 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic51 _ _ fact539 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact541 : ¬(SecondCountableTopology (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact540 («conditional_rule.countable-power-second-countable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact542 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact543 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact544 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact545 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact542 fact544 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact546 : TopologicalSpace.SeparableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic10 _ _ fact545 («conditional_rule.countable-power-separable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact547 : ¬(SigmaCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact486 («conditional_rule.countable-power-sigma-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact548 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact500 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact549 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact491 fact548 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact550 : T0Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic10 _ _ fact549 («conditional_rule.countable-power-t0» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact551 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h950 : Nonempty TopologyByExample.LeftRay := condition484
  have _h951 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact492 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact552 : ¬(T1Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact551 («conditional_rule.countable-power-t1» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact553 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h956 : Nonempty TopologyByExample.LeftRay := condition484
  have _h957 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact521 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact554 : ¬(T2Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact553 («conditional_rule.countable-power-t2» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact555 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact556 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h964 : Nonempty TopologyByExample.LeftRay := condition484
  have _h965 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact555 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact557 : ¬(TotallyDisconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact556 («conditional_rule.countable-power-totally-disconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact558 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact559 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h972 : Nonempty TopologyByExample.LeftRay := condition484
  have _h973 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact558 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact560 : ¬(TotallySeparatedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact559 («conditional_rule.countable-power-totally-separated» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact561 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact562 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h980 : Nonempty TopologyByExample.LeftRay := condition484
  have _h981 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact561 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact563 : ¬(T25Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact562 («conditional_rule.countable-power-urysohn» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact564 : ¬(WeaklyLocallyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact486 («conditional_rule.countable-power-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact565 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic23 _ _ _ fact491 fact558 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact566 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h990 : Nonempty TopologyByExample.LeftRay := condition484
  have _h991 : Nonempty TopologyByExample.PosetTwoZeros := condition485
  propLogic61 _ _ _ fact565 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact567 : ¬(ZeroDimensionalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic9 _ _ fact566 («conditional_rule.countable-power-zero-dimensional» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact568 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact569 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact570 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic42 _ _ _ fact568 fact569 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact571 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic3 _ _ fact569 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact572 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact573 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic1 _ _ fact568 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact574 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic38 _ _ _ fact572 fact573 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact575 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact576 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact575 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact577 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact578 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic42 _ _ _ fact574 fact577 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact579 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact580 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact581 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic5 _ _ _ fact568 fact580 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact582 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic27 _ _ _ fact581 fact569 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact583 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact584 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic11 _ _ _ fact580 fact575 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact585 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic42 _ _ _ fact583 fact584 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact586 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact585 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact587 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact578 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact588 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact575 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact589 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact590 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact591 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact582 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact592 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic2 _ _ fact572 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact593 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic19 _ _ _ fact583 fact592 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact594 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic7 _ _ _ fact592 fact581 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact595 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_sigmaCompactSpace
theorem fact596 : ¬(CompactSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact595 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact597 : TopologyByExample.GDeltaSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.gdeltaSpace
theorem fact598 : R0Space TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact597 (fun _ ↦ «conditional_rule.gdelta-space-implies-r0» (X := (TopologyByExample.DeletedRadius)))
theorem fact599 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_semiregularSpace
theorem fact600 : ¬(RegularSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact599 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedRadius)))
theorem fact601 : ¬(CompletelyRegularSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact600 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact602 : ¬(NormalSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ _ fact598 fact601 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact603 : ¬(CompletelyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact602 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact604 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace
theorem fact605 : PreconnectedSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact604 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact606 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_pseudocompactSpace
theorem fact607 : ¬(CountablyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact606 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedRadius)))
theorem fact608 : FirstCountableTopology TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.firstCountableTopology
theorem fact609 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_fixedPointProperty
theorem fact610 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace
theorem fact611 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact610 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedRadius)))
theorem fact612 : IsGδ (Set.diagonal TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact610 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.DeletedRadius)))
theorem fact613 : ∀ x : TopologyByExample.DeletedRadius, IsGδ ({x} : Set TopologyByExample.DeletedRadius) :=
  propLogic2 _ _ fact612 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.DeletedRadius)) (h1 := h1))
theorem fact614 : T1Space TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact613 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.DeletedRadius)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition615 : Nonempty TopologyByExample.DeletedRadius := by
  have h1057 : Nonempty TopologyByExample.DeletedRadius := inferInstance
  exact h1057
theorem fact616 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedRadius :=
  have _h1058 : Nonempty TopologyByExample.DeletedRadius := condition615
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedRadius)))
theorem fact617 : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_secondCountableTopology
theorem fact618 : ¬(IndiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact617 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact619 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.separableSpace
theorem fact620 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.metacompactSpace
theorem fact621 : LindelofSpace TopologyByExample.DeletedRadius :=
  propLogic68 _ _ _ fact619 fact620 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.DeletedRadius)))
theorem fact622 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.locallyArcConnectedSpace
theorem fact623 : LocallyPathConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact624 : LocallyConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact625 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedRadius) :=
  propLogic42 _ _ _ fact619 fact617 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact626 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact603 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact627 : ¬(SeqCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact607 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact628 : ¬(Subsingleton TopologyByExample.DeletedRadius) :=
  have _h1075 : Nonempty TopologyByExample.DeletedRadius := condition615
  propLogic4 _ _ fact609 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.DeletedRadius)))
theorem fact629 : T0Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedRadius)))
theorem fact630 : T25Space TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact611 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedRadius)))
theorem fact631 : T2Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact630 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedRadius)))
theorem fact632 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact605 fact628 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.DeletedRadius)))
theorem fact633 : ¬(TotallySeparatedSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedRadius)))
theorem fact634 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact621 fact595 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact635 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact605 fact618 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact636 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact637 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact638 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact637 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact639 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact640 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact641 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact640 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact642 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact641 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact643 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact644 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact645 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact646 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact647 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact648 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact647 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact649 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact648 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact650 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact636 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact651 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact652 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact636 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact653 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact636 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact654 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact653 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact655 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact647 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact656 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact641 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact657 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact658 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact639 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact659 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact660 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic38 _ _ _ fact646 fact650 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact661 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact662 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact649 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact663 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact664 : T0Space TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact665 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic6 _ _ _ fact646 fact655 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact666 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic17 _ _ _ fact663 fact655 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact667 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact668 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact666 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact669 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact666 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact670 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact652 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact671 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact642 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact672 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact673 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
theorem fact674 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic42 _ _ _ fact672 fact673 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact675 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact676 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact677 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact676 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact678 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact675 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact679 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact678 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact680 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic42 _ _ _ fact676 fact679 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact681 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact682 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact683 : LindelofSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact682 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact684 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact683 fact674 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact685 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact686 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact685 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact687 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact686 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact688 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.CompactTests.finiteSupport
theorem fact689 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic42 _ _ _ fact676 fact678 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact690 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact689 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact691 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact692 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact691 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact693 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact680 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact694 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic2 _ _ fact677 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact695 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact696 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact695 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact697 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact698 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact697 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact699 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic19 _ _ _ fact676 fact698 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact700 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact701 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ _ fact698 fact694 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact702 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic20 _ _ _ fact682 fact688 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact703 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact704 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact705 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact706 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact707 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact706 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact708 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic20 _ _ _ fact705 fact707 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact709 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic32 _ _ _ fact703 fact708 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact710 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact711 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic27 _ _ _ fact703 fact707 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact712 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact713 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic8 _ _ _ fact703 fact712 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact714 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact715 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact714 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition716 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1208 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1208
theorem fact717 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1209 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition716
  propLogic1 _ _ fact715 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact718 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic27 _ _ _ fact704 fact709 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact719 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact720 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact713 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact721 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact722 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact723 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact710 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact724 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic102 _ _ _ _ fact704 fact714 fact721 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact725 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact715 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact726 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic23 _ _ _ fact722 fact712 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact727 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact726 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact728 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact713 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact729 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ _ fact704 fact711 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact730 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ _ fact719 fact706 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact731 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact732 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact731 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition733 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1237 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1237
theorem fact734 : TopologyByExample.HasClosedPoint TopologyByExample.GillmanJerisonLambda :=
  have _h1238 : Nonempty TopologyByExample.GillmanJerisonLambda := condition733
  propLogic1 _ _ fact732 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact735 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
theorem fact736 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact735 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact737 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact736 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact738 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic103 _ _ _ fact734 fact737 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact739 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact740 : ¬(NormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic23 _ _ _ fact739 fact735 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact741 : ¬(CompletelyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact740 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact742 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic103 _ _ _ fact734 fact741 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact743 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact744 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic2 _ _ fact743 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact745 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ _ fact731 fact744 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact746 : CompletelyRegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ _ fact745 fact744 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact747 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic104 _ _ _ fact734 fact746 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact748 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact749 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic104 _ _ _ fact734 fact748 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact750 : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic103 _ _ _ fact734 fact736 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact751 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
theorem fact752 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic103 _ _ _ fact734 fact751 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact753 : ¬(LindelofSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic27 _ _ _ fact745 fact740 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact754 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic105 _ _ _ fact734 fact753 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact755 : ¬(LocallyConnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
theorem fact756 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic105 _ _ _ fact734 fact755 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact757 : ¬(PerfectlyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic4 _ _ fact735 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact758 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic105 _ _ _ fact734 fact757 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact759 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact760 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic105 _ _ _ fact734 fact740 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact761 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
theorem fact762 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic105 _ _ _ fact734 fact761 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact763 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic106 _ _ _ fact734 fact745 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact764 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic4 _ _ fact751 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact765 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic105 _ _ _ fact734 fact764 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact766 : TopologicalSpace.SeparableSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact767 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic106 _ _ _ fact734 fact766 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact768 : ¬(SeqCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic4 _ _ fact736 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact769 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic105 _ _ _ fact734 fact768 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact770 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic64 _ _ fact734 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact771 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic4 _ _ fact770 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact772 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic4 _ _ fact771 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact773 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic64 _ _ fact734 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact774 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic3 _ _ fact773 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact775 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic4 _ _ fact774 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact776 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact777 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic64 _ _ fact734 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact778 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact779 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact780 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic58 _ _ _ fact778 fact779 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact781 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact782 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact783 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact784 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact783 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact785 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic58 _ _ _ fact778 fact784 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition786 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1325 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1325
theorem fact787 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1326 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact788 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic59 _ _ _ fact778 fact787 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact789 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact790 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic58 _ _ _ fact778 fact789 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact791 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact792 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact791 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact793 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact792 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact794 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic58 _ _ _ fact778 fact793 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact795 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact796 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact795 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact797 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact798 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact797 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact799 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact798 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact800 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact801 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact802 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact791 fact801 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact803 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact802 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact804 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact800 fact803 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact805 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact804 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact806 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic62 _ _ _ fact778 fact805 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact807 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1360 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact808 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic62 _ _ _ fact778 fact807 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact809 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic3 _ _ fact808 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact810 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact811 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact810 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact812 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1370 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact813 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic62 _ _ _ fact778 fact812 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact814 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact791 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact815 : SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact814 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact816 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact817 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact816 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact818 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact817 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact819 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact820 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact819 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact821 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact822 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact821 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact823 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic64 _ _ fact778 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact824 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact825 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact826 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic60 _ _ _ fact778 fact825 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact827 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic22 _ _ _ fact826 fact808 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact828 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic64 _ _ fact778 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact829 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic3 _ _ fact828 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact830 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact827 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact831 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact827 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact832 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic64 _ _ fact778 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact833 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact834 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact833 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition835 : Nonempty TopologyByExample.ContinuumCube := by
  have h1416 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1416
theorem fact836 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1417 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic1 _ _ fact834 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact837 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact836 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact838 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact483 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact839 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic103 _ _ _ fact837 fact838 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact840 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact841 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact840 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact842 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic103 _ _ _ fact837 fact841 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact843 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact495 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact844 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic103 _ _ _ fact837 fact843 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact845 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact846 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact847 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact498 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact848 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact846 fact847 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact849 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic104 _ _ _ fact837 fact848 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact850 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact851 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic30 _ _ fact850 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact852 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic31 _ _ _ _ fact845 fact834 fact851 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact853 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact852 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact854 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic103 _ _ _ fact837 fact853 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact855 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact481 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact856 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact837 fact855 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact857 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact494 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact858 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact837 fact857 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact859 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact860 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact845 fact833 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact861 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact860 fact526 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact862 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact837 fact861 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact863 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact840 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact864 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact863 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact865 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact837 fact864 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact866 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact867 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact868 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact867 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact869 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact868 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact870 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact837 fact869 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact871 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact872 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact871 fact542 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact873 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact837 fact872 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact874 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact875 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact874 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact876 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact837 fact875 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact877 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact482 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact878 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact837 fact877 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact879 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ fact837 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact880 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact881 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact882 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact883 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact881 fact882 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact884 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact837 fact883 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact885 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic22 _ _ _ fact884 fact858 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact886 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact885 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact887 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact888 : TopologyByExample.PartitionTopologySpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact887 (fun _ ↦ «conditional_rule.indiscrete-implies-partition-topology» (X := (WithTopology (ℝ) ⊤)))
theorem fact889 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact888 (fun _ ↦ «conditional_rule.partition-topology-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact890 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact891 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact887 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact892 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact891 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact893 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact887 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact894 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact893 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact895 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact887 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact896 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact891 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact897 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1523 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1523
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1523
    exact (not_subsingleton X))
theorem fact898 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic32 _ _ _ fact887 fact897 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact899 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact900 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact899 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact901 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact887 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact902 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact903 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact902 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact904 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact905 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact901 fact897 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact906 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact907 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact887 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact908 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact907 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact909 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact889 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact910 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact911 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact899 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact912 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact913 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact899 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact914 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact887 fact897 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact915 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact916 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact895 fact898 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact917 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact905 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact918 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact905 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact919 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact920 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem fact921 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact922 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem fact923 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact922 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact924 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact923 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact925 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact924 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact926 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem fact927 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact928 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact927 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
theorem fact929 : ¬(CountablyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic11 _ _ _ fact928 fact921 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact930 : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
theorem fact931 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact930 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact932 : FirstCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact931 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact933 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact923 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem fact934 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact933 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition935 : Nonempty TopologyByExample.InfiniteBroom := by
  have h1585 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h1585
theorem fact936 : TopologyByExample.HasClosedPoint TopologyByExample.InfiniteBroom :=
  have _h1586 : Nonempty TopologyByExample.InfiniteBroom := condition935
  propLogic1 _ _ fact934 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.InfiniteBroom)))
theorem fact937 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem fact938 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact937 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact939 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem fact940 : ¬(LocallyPathConnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact939 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact941 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact923 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact942 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic5 _ _ _ fact941 fact933 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact943 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact931 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact944 : ¬(SeqCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic17 _ _ _ fact923 fact921 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact945 : T0Space TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact934 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InfiniteBroom)))
theorem fact946 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem fact947 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact948 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact947 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact949 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ _ fact926 fact938 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem fact950 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact951 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact952 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact953 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ _ fact950 fact952 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact954 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact955 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact956 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact957 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact956 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact958 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact957 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact959 : TopologyByExample.HasCutPoint TopologyByExample.IntegerBroom := TopologyByExample.CutMore.integerBroom
theorem fact960 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.has-cut-point-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact961 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact954 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact962 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact963 : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact962 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact964 : FirstCountableTopology TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.firstCountableTopology
theorem fact965 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition966 : Nonempty TopologyByExample.IntegerBroom := by
  have h1623 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1623
theorem fact967 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h1624 : Nonempty TopologyByExample.IntegerBroom := condition966
  propLogic0 _ _ _ fact954 fact965 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact968 : LindelofSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact950 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.IntegerBroom)))
theorem fact969 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact962 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact970 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact957 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact971 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact972 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact973 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact974 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact955 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact975 : SecondCountableTopology TopologyByExample.IntegerBroom :=
  propLogic38 _ _ _ fact950 fact964 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.IntegerBroom)))
theorem fact976 : TopologicalSpace.SeparableSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact950 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.IntegerBroom)))
theorem fact977 : SeqCompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ _ fact954 fact971 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact978 : SigmaCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact954 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact979 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic107 _ _ _ _ fact950 fact972 fact974 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact980 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact954 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact981 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic22 _ _ _ fact980 fact957 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact982 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic6 _ _ _ fact960 fact963 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IntegerBroom)))
theorem fact983 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact981 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact984 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact981 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact985 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact986 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact987 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact988 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact989 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact990 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact991 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact992 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact993 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic38 _ _ _ fact991 fact992 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact994 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact988 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact995 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact993 fact994 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact996 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact997 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact998 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact997 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact999 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact987 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1000 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact993 fact999 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1001 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic42 _ _ _ fact998 fact1000 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1002 : ContractibleSpace TopologyByExample.KhalimskyLine := TopologyByExample.HomotopyMore.khalimsky
theorem fact1003 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact986 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1004 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact1005 : TopologyByExample.HasIsolatedPoint TopologyByExample.KhalimskyLine :=
  propLogic108 _ _ _ fact997 fact1002 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-contractible» (X := (TopologyByExample.KhalimskyLine)) (h2 := h2))
theorem fact1006 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact994 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1007 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact992 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1008 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact1009 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic107 _ _ _ _ fact991 fact1005 fact999 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1010 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1009 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1011 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1010 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1012 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact1002 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1013 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact996 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1014 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic23 _ _ _ fact1007 fact995 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1015 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact992 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1016 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact989 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1017 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact992 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1018 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact991 fact999 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1019 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1018 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1020 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1010 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1021 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact1008 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1022 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact991 fact1006 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1023 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1024 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact1023 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1025 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1026 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1027 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1026 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1028 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic109 _ _ _ _ fact1024 fact1025 fact1027 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1029 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1030 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1723 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1722 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic1 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1029 h1723
    exact h1722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1031 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1726 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1725 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1029 h1726
    exact h1725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1032 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1727 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1724 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic1 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1031 h1727
    exact h1724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1033 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1731 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1730 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1031 h1731
    exact h1730
theorem fact1034 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1030 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1035 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact1033 fact1034 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1036 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact1035 fact1034 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1037 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1038 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1030 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1039 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.CozeroMore.not_lex_cube
theorem fact1040 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1039 (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1041 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact1040 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1042 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact1041 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1043 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1044 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1745 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1745
theorem fact1045 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1746 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1044
  propLogic1 _ _ fact1024 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1046 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1030 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1047 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact1046 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1048 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact1023 fact1042 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1049 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1032 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1050 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1028 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1051 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic27 _ _ _ fact1023 fact1050 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1052 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1026 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1053 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact1052 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1054 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1765 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1764 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic7 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1031 fact1038 h1765
    exact h1764
theorem fact1055 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact1024 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1056 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact1025 fact1040 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1057 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic66 _ _ _ _ fact1033 fact1034 fact1056 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1058 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1057 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1059 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ _ fact1055 fact1035 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1060 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1061 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic25 _ _ fact1060 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1062 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1063 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact1064 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1065 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1064 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1066 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1065 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1067 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1068 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1790 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1789 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1067 h1790
    exact h1789
theorem fact1069 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1068 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1070 : Nonempty TopologyByExample.OmegaOne := by
  have h1792 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1792
theorem fact1071 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1793 : Nonempty TopologyByExample.OmegaOne := condition1070
  propLogic1 _ _ fact1069 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1072 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1073 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem fact1074 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1073 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1075 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic25 _ _ fact1074 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1076 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic26 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1077 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1804 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1803 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1067 fact1065 h1804
    exact h1803
theorem fact1078 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1077 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1079 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1074 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1080 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic25 _ _ fact1079 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1081 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1082 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1081 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1083 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1813 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic67 _ _ fact800 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1084 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1085 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1818 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1086 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1087 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact800 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1088 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1089 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact1088 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1090 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1829 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1091 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1832 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1092 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1835 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1093 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1838 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1094 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1841 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1095 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1844 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1096 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic10 _ _ fact322 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1097 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h1849 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h1849
theorem fact1098 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1850 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1099 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1100 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic9 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1101 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1102 : LindelofSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1103 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic10 _ _ fact340 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1104 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic9 _ _ fact342 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1105 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1865 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1106 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1107 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1108 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1872 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1109 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1875 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1110 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic9 _ _ fact351 («conditional_rule.open-extension-second-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1111 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic9 _ _ fact352 («conditional_rule.open-extension-separable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1112 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic10 _ _ fact356 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1113 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1884 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1114 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1887 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1115 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1890 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1116 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1893 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1117 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1896 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1118 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1119 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1901 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1097
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1120 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1121 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1122 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic10 _ _ fact1121 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1123 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1124 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1125 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact1126 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1127 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic38 _ _ _ fact1125 fact1126 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1128 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact1129 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact1128 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1130 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic22 _ _ _ fact1127 fact1129 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1131 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic9 _ _ fact1130 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1132 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact1130 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1133 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic9 _ _ fact1132 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1134 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1135 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
theorem fact1136 : ¬(Countable TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic45 _ _ fact1135 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)) (h1 := h1))
theorem fact1137 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic20 _ _ _ fact1125 fact1136 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1138 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic9 _ _ fact1137 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1139 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact1140 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic10 _ _ fact1139 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1141 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1142 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact1126 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1143 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic10 _ _ fact1142 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1144 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1145 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1146 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1147 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1146 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1148 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ _ fact1147 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1149 : Nonempty TopologyByExample.RadialInterval := by
  have h1948 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h1948
theorem fact1150 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1949 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1151 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1152 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1153 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1154 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic25 _ _ fact1153 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1155 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1156 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1157 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1158 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1157 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1159 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1158 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1160 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ _ fact1159 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1161 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ _ fact1158 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1162 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1970 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1163 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1164 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1165 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1977 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1166 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1980 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1167 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1153 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1168 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic25 _ _ fact1167 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1169 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1170 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1146 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1171 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic110 _ _ _ fact1169 fact1170 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1172 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic25 _ _ fact1171 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1173 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1174 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1175 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1176 : T0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1175 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1177 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ _ fact1176 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1178 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2001 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1179 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2004 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1180 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2007 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1181 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2010 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1182 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2013 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1183 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1184 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2018 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1185 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic42 _ _ _ fact1146 fact1153 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1186 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic3 _ _ fact1185 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1187 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1147 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1188 : R0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1175 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1189 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic5 _ _ _ fact1187 fact1188 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1190 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1191 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1190 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1192 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic45 _ _ fact1169 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1193 : TopologyByExample.SeparableCompression TopologyByExample.RadialInterval := TopologyByExample.SeparableCompression.interval
theorem fact1194 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1193 (fun _ ↦ «conditional_rule.separable-compression-implies-submetrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1195 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1194 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
theorem fact1196 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h2039 : Nonempty TopologyByExample.RadialInterval := condition1149
  propLogic1 _ _ fact1175 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1197 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1192 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1198 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1189 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1199 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1185 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1200 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1197 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1201 : T25Space TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1195 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1202 : T2Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1201 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1203 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic20 _ _ _ fact1146 fact1153 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1204 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact1205 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1206 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1207 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1208 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h2056 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h2055 : CompletelyNormalSpace ℝ := propLogic1 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact1207 h2056
    exact h2055
theorem fact1209 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact1204 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact1210 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact1211 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact1210 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact1212 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact1213 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic11 _ _ _ fact1212 fact1205 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact1214 : ¬(CountablyCompactSpace ℝ) :=
  propLogic3 _ _ fact1213 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact1215 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1216 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1217 : Nonempty ℝ := by
  have h2067 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h2067
theorem fact1218 : ¬(Subsingleton ℝ) :=
  have _h2068 : Nonempty ℝ := condition1217
  propLogic4 _ _ fact1216 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact1219 : ¬(DiscreteTopology ℝ) :=
  propLogic34 _ _ _ fact1211 fact1218 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1220 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1221 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact1220 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1222 : FirstCountableTopology ℝ :=
  propLogic1 _ _ fact1221 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1223 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact1206 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1224 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2 _ _ fact1223 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1225 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic1 _ _ fact1224 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1226 : T2Space ℝ :=
  propLogic2 _ _ fact1215 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1227 : T1Space ℝ :=
  propLogic1 _ _ fact1226 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1228 : TopologyByExample.HasClosedPoint ℝ :=
  have _h2086 : Nonempty ℝ := condition1217
  propLogic1 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact1229 : ¬(IndiscreteTopology ℝ) :=
  propLogic4 _ _ fact1205 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact1230 : LindelofSpace ℝ :=
  propLogic1 _ _ fact1221 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1231 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1232 : LocallyConnectedSpace ℝ :=
  propLogic1 _ _ fact1231 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1233 : NormalSpace ℝ :=
  propLogic2 _ _ fact1208 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact1234 : PerfectlyNormalSpace ℝ :=
  propLogic2 _ _ fact1223 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact1235 : RegularSpace ℝ :=
  propLogic2 _ _ fact1209 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1236 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact1221 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact1237 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact1238 : SigmaCompactSpace ℝ :=
  propLogic1 _ _ fact1237 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact1239 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic2 _ _ fact1221 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact1240 : T0Space ℝ :=
  propLogic1 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1241 : T25Space ℝ :=
  propLogic2 _ _ fact1225 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1242 : WeaklyLocallyCompactSpace ℝ :=
  propLogic2 _ _ fact1237 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact1243 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic6 _ _ _ fact1211 fact1229 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact1244 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact1245 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact1246 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic111 _ _ _ fact1244 fact1245 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact1247 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1248 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
theorem fact1249 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1250 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact1247 fact1249 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1251 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1250 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1252 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1247 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1253 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact1254 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact1253 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact1255 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1256 : T1Space (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1249 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact1257 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic31 _ _ _ _ fact1247 fact1256 fact1246 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact1258 : NormalSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact1247 fact1249 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1259 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1260 : ¬(TopologyByExample.UltraconnectedSpace (Ultrafilter ℕ)) :=
  propLogic6 _ _ _ fact1247 fact1259 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact1261 : ¬(TopologyByExample.StronglyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic44 _ _ _ fact1258 fact1260 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Ultrafilter ℕ)))
theorem fact1262 : ¬(PreirreducibleSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact1261 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Ultrafilter ℕ)))
theorem fact1263 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1247 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact1264 : LindelofSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1263 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Ultrafilter ℕ)))
theorem fact1265 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic38 _ _ _ fact1255 fact1249 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1266 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1265 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1267 : ¬(LocallyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic22 _ _ _ fact1266 fact1254 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1268 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact1255 fact1249 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact1269 : TopologyByExample.TotallyPathDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1268 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1270 : ¬(LocallyPathConnectedSpace (Ultrafilter ℕ)) :=
  propLogic11 _ _ _ fact1269 fact1254 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1271 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1247 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1272 : RegularSpace (Ultrafilter ℕ) :=
  propLogic5 _ _ _ fact1249 fact1271 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1273 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact1257 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Ultrafilter ℕ)))
theorem fact1274 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1275 : T0Space (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1256 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)))
theorem fact1276 : T25Space (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1265 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Ultrafilter ℕ)))
theorem fact1277 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic48 _ _ _ _ fact1249 fact1266 fact1271 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1278 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1279 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact840 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1280 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact111 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1281 : ¬(PreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2171 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  have _h2172 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic28 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1282 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact114 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1283 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact846 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1284 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact116 fact1283 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1285 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact852 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1286 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1287 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1286 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1288 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact123 fact1287 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1289 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact120 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1290 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact121 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1291 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact126 fact860 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1292 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2195 : Nonempty TopologyByExample.AttachedDispersionFan := condition241
  have _h2196 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic28 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1293 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact128 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1294 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact110 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1295 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact868 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1296 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact129 fact871 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1297 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact130 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1298 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact104 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1299 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact135 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1300 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact801 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1301 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic61 _ _ _ fact1300 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1302 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1303 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1302 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1304 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic63 _ _ _ fact1303 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1305 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1306 : TopologyByExample.EmbedsInWGroup TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1305 (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1307 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1306 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1308 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1309 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic57 _ _ _ fact1307 fact1308 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1310 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2230 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2230
theorem fact1311 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2229 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  have _h2231 : Nonempty TopologyByExample.RealsContinuumPower := condition1310
  propLogic28 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1312 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact791 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1313 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact1312 fact1300 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1314 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic61 _ _ _ fact1313 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1315 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1316 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic63 _ _ _ fact1315 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1317 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1308 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1318 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic27 _ _ _ fact1317 fact1302 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1319 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic63 _ _ _ fact1318 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1320 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1321 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1320 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1322 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic57 _ _ _ fact797 fact1321 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1323 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic61 _ _ _ fact804 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1324 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic63 _ _ _ fact1302 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1325 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2256 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition786
  have _h2257 : Nonempty TopologyByExample.RealsContinuumPower := condition1310
  propLogic28 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1326 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1303 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1327 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic63 _ _ _ fact1326 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1328 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1329 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic57 _ _ _ fact1328 fact1317 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1330 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1315 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1331 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic63 _ _ _ fact1330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1332 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1333 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic57 _ _ _ fact816 fact1332 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1334 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact781 fact1300 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1335 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic61 _ _ _ fact1334 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1336 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic61 _ _ _ fact801 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1337 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1312 fact801 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1338 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic61 _ _ _ fact1337 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1339 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1340 : ¬(Finite ℕ) :=
  have h2287 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2287
  (by
    let X := ℕ
    let h_infinite := h2287
    exact (Infinite.not_finite))
theorem fact1341 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact1339 fact1340 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact1342 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic77 _ _ _ fact1341 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1343 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2293 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h2292 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1339 h2293
    exact h2292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1344 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h2294 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h2291 : CompletelyNormalSpace ℕ := propLogic1 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1343 h2294
    exact h2291
theorem fact1345 : CompletelyNormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact141 fact1344 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1346 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact1347 : CompletelyRegularSpace ℕ :=
  propLogic2 _ _ fact1346 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact1348 : CompletelyRegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact144 fact1347 («conditional_rule.sum-completely-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1349 : Nonempty (ℕ → Bool) := by
  have h2301 : Nonempty (ℕ → Bool) := inferInstance
  exact h2301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1350 : Nonempty ℕ := by
  have h2304 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2304
  have h2303 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2304
    exact (inferInstance))
  exact h2303
theorem fact1351 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2302 : Nonempty (ℕ → Bool) := condition1349
  have _h2305 : Nonempty ℕ := condition1350
  propLogic28 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1352 : Countable ℕ :=
  have h2311 : Countable ℕ := inferInstance
  let : Countable ℕ := h2311
  (by
    let X := ℕ
    let h_countable := h2311
    exact (inferInstance))
theorem fact1353 : LindelofSpace ℕ :=
  propLogic2 _ _ fact1352 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact1354 : ¬(CountablyCompactSpace ℕ) :=
  propLogic11 _ _ _ fact1353 fact1341 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact1355 : ¬(CountablyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic77 _ _ _ fact1354 («conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1356 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact1357 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact1356 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact1358 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact1357 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact1359 : FirstCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact154 fact1358 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1360 : TopologyByExample.HasClosedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic112 _ _ _ fact158 («conditional_rule.sum-has-closed-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1361 : LindelofSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact160 fact1353 («conditional_rule.sum-lindelof» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1362 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic78 _ _ _ fact161 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1363 : ¬(LocallyPathConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic78 _ _ _ fact163 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1364 : TopologyByExample.FullyT4Space ℕ :=
  propLogic2 _ _ fact1339 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact1365 : NormalSpace ℕ :=
  propLogic2 _ _ fact1364 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact1366 : NormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact166 fact1365 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1367 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact1339 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact1368 : ParacompactSpace ℕ :=
  propLogic2 _ _ fact1367 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact1369 : ParacompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact167 fact1368 («conditional_rule.sum-paracompact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1370 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2342 : Nonempty (ℕ → Bool) := condition1349
  have _h2343 : Nonempty ℕ := condition1350
  propLogic28 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1371 : RegularSpace ℕ :=
  propLogic2 _ _ fact1347 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact1372 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact171 fact1371 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1373 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact159 fact1357 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1374 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact1352 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact1375 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact173 fact1374 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1376 : ¬(SeqCompactSpace ℕ) :=
  propLogic17 _ _ _ fact1367 fact1341 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact1377 : ¬(SeqCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic77 _ _ _ fact1376 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1378 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact1352 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact1379 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact177 fact1378 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1380 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact1339 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1381 : T0Space ℕ :=
  propLogic2 _ _ fact1380 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1382 : T0Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact180 fact1381 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1383 : T2Space ℕ :=
  propLogic2 _ _ fact1367 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1384 : T1Space ℕ :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact1385 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact183 fact1384 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1386 : T2Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact185 fact1383 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1387 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact1339 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact1388 : TotallySeparatedSpace ℕ :=
  propLogic19 _ _ _ fact1387 fact1381 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact1389 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact1388 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact1390 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact188 fact1389 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1391 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact191 fact1388 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1392 : T25Space ℕ :=
  propLogic7 _ _ _ fact1381 fact1371 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact1393 : T25Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact193 fact1392 («conditional_rule.sum-urysohn» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1394 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact1339 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact1395 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact194 fact1394 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1396 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact196 fact1387 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1397 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2399 : Nonempty TopologyByExample.LongRay := condition334
  have _h2400 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic24 _ _ _ fact324 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1398 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact1397 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1399 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1400 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1399 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1401 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact1400 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1402 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongRay := TopologyByExample.PointGames.longRay.2
theorem fact1403 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1402 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1404 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact845 fact833 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1405 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1404 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1406 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1403 fact1405 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1407 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact323 fact1406 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1408 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1409 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact328 fact1408 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1410 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact333 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1411 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2423 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic12 _ _ fact332 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1412 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact1411 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1413 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1414 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1413 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1415 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1414 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1416 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1417 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1416 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1418 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1417 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1419 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1415 fact1418 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1420 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact340 fact1419 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1421 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact342 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1422 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact345 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1423 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact1399 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1424 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact344 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1425 : RegularSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1403 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1426 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact833 fact881 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1427 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1425 fact1426 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1428 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact347 fact1427 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1429 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact351 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1430 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact352 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1431 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1432 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact1431 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1433 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1434 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2464 : Nonempty TopologyByExample.LongRay := condition334
  have _h2465 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic24 _ _ _ fact1433 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1435 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact1434 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1436 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact834 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1437 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact355 fact1436 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1438 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact356 fact1437 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1439 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact330 fact834 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1440 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact357 fact1439 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1441 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact320 fact833 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1442 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact358 fact1441 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1443 : T25Space TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact355 fact1425 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1444 : T25Space TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact1436 fact1426 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1445 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1443 fact1444 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1446 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact365 fact1445 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1447 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1448 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1447 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1449 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact840 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1450 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact1451 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1450 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1452 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1405 fact1451 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1453 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1454 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1453 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1455 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact846 fact1454 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1456 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1454 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1457 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1283 fact1456 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1458 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact852 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1459 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact1460 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1459 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1461 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1460 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1462 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1463 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1462 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1464 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1463 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1465 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1418 fact1464 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1466 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1417 fact1463 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1467 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact863 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1468 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1467 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1469 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1470 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2527 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2526 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic1 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1469 h2527
    exact h2526
theorem fact1471 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1470 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1472 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact860 fact1471 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1473 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact863 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1474 : RegularSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1451 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1475 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1426 fact1474 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1476 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact868 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1477 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1478 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1477 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1479 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1478 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1480 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact874 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1481 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1460 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1482 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1481 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1483 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2552 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2551 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1469 h2552
    exact h2551
theorem fact1484 : T1Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1483 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1485 : T0Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1486 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1436 fact1485 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1487 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact834 fact1484 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1488 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact833 fact1483 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1489 : T25Space TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1485 fact1474 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1490 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1444 fact1489 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1491 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1492 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact881 fact1491 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1493 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1494 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1495 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1494 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1496 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1497 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact1496 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1498 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic79 _ _ _ fact1495 fact1497 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1499 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1500 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1499 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1501 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1502 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact1501 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1503 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic79 _ _ _ fact1500 fact1502 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1504 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1505 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1504 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1506 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1507 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ _ fact1501 fact1506 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1508 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic79 _ _ _ fact1505 fact1507 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1509 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1495 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1510 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact1497 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1511 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic79 _ _ _ fact1509 fact1510 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1512 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1513 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact1512 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1514 : ¬(TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic77 _ _ _ fact1513 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1515 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1516 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic77 _ _ _ fact1515 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1517 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2605 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2605
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2605
    exact (not_subsingleton X))
theorem fact1518 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1493 fact1517 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1519 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic78 _ _ _ fact1518 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1520 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1518 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1521 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic78 _ _ _ fact1520 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1522 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1523 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1524 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1523 fact1517 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1525 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic20 _ _ _ fact1522 fact1524 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1526 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic78 _ _ _ fact1525 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1527 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1493 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1528 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.IndiscreteCardinality.nat_not_finite
theorem fact1529 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic34 _ _ _ fact1499 fact1528 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact1530 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1527 fact1529 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1531 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic78 _ _ _ fact1530 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1532 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1525 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1533 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic78 _ _ _ fact1532 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1534 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1525 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1535 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic78 _ _ _ fact1534 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1536 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic79 _ _ _ fact1494 fact1496 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1537 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact1538 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact1537 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1539 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact1540 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact1541 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact1540 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1542 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic27 _ _ _ fact1539 fact1541 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1543 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact1542 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1544 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic32 _ _ _ fact1538 fact1543 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1545 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact1544 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1546 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic12 _ _ fact1545 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1547 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact1539 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1548 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact1547 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1549 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact1538 fact1541 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1550 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic42 _ _ _ fact1548 fact1549 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1551 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic76 _ _ fact1550 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1552 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1553 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic1 _ _ fact1552 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))))
theorem fact1554 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact1555 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact1554 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1556 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic10 _ _ fact1555 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1557 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact1558 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact1557 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1559 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact1558 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1560 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic9 _ _ fact1559 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1561 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1562 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact1537 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1563 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic2 _ _ fact1562 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1564 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact1538 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1565 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic44 _ _ _ fact1564 fact1542 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1566 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic12 _ _ fact1565 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1567 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic12 _ _ fact1544 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1568 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_closedRetracts
theorem fact1569 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact1568 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1570 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact1569 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1571 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact1548 fact1570 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1572 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic12 _ _ fact1571 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1573 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact1574 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic10 _ _ fact1573 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1575 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic73 _ _ fact1548 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1576 : T1Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic73 _ _ fact1547 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1577 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic12 _ _ fact1569 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1578 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic76 _ _ fact1570 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1579 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic73 _ _ fact1554 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1580 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1581 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact1580 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1582 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic12 _ _ fact1581 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1583 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1584 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1585 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic49 _ _ _ fact1583 fact1584 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1586 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ fact1585 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1587 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic33 _ _ _ fact1586 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1588 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic12 _ _ fact1587 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1589 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1590 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1589 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1591 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1592 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact1591 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1593 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact1590 fact1592 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1594 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic10 _ _ fact1593 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1595 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact1596 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic33 _ _ _ fact1595 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1597 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic9 _ _ fact1596 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1598 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1599 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 _ _ _ fact1590 fact1580 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1600 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact1599 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1601 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic9 _ _ fact1600 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1602 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1603 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1604 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1603 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1605 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1606 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic48 _ _ _ _ fact1602 fact1604 fact1605 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1607 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact1608 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic42 _ _ _ fact1606 fact1607 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1609 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact1608 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1610 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic12 _ _ fact1609 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1611 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1604 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1612 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact1607 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1613 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact1612 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1614 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact1611 fact1613 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1615 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact1614 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1616 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic12 _ _ fact1615 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1617 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1618 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1619 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1620 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ _ fact1618 fact1619 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1621 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact1617 fact1620 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1622 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1590 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1623 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact1592 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1624 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact1622 fact1623 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1625 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic75 _ _ _ fact1621 fact1624 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1626 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact1627 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1626 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1628 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact1627 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1629 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic12 _ _ fact1628 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1630 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact1631 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ _ fact1583 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact1632 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact1630 fact1631 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1633 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic10 _ _ fact1632 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1634 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact1589 fact1591 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1635 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic10 _ _ fact1634 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1636 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1599 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1637 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact1636 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1638 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic9 _ _ fact1637 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1639 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact1640 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1639 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1641 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1642 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact1641 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1643 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ _ fact1642 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1644 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact1640 fact1643 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1645 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic73 _ _ fact1644 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1646 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic76 _ _ fact1581 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1647 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1648 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1647 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1649 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic12 _ _ fact1648 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1650 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1651 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact1652 : ¬(TopologyByExample.CountableEndomorphisms (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.MoreEndomorphisms.ultrafilter (Filter.hyperfilter ℕ)
theorem fact1653 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1652 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1654 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact1651 fact1653 (fun _ _ ↦ «conditional_rule.hereditarily-connected-biconnected-implies-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1655 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ _ _ fact1650 fact1654 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1656 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic12 _ _ fact1655 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1657 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1658 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1657 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact1659 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1660 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1659 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1661 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact1660 fact1648 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1662 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic9 _ _ fact1661 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1663 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1664 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1665 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ _ fact1663 fact1664 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1666 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1647 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1667 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact1665 fact1666 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1668 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1667 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1669 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic9 _ _ fact1668 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1670 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ fact1660 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1671 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1650 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1672 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1671 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1673 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic38 _ _ _ fact1659 fact1664 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1674 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact1673 fact1666 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1675 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic12 _ _ fact1674 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1676 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1650 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1677 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ _ fact1659 fact1664 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1678 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact1677 fact1648 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1679 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ _ fact1676 fact1678 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1680 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic12 _ _ fact1679 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1681 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1655 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1682 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic9 _ _ fact1681 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1683 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1668 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1684 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic12 _ _ fact1683 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1685 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1659 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1686 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ fact1685 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1687 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1659 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1688 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ fact1687 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1689 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact1664 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1690 : T0Space (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic73 _ _ fact1689 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1691 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic76 _ _ fact1648 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1692 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1693 : T1Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact1692 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1694 : Nonempty TopologyByExample.Helly.Space := by
  have h2892 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h2892
theorem fact1695 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h2893 : Nonempty TopologyByExample.Helly.Space := condition1694
  propLogic1 _ _ fact1693 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1696 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1695 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1697 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact483 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1698 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic103 _ _ _ fact1696 fact1697 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1699 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic12 _ _ fact1698 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1700 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1701 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1700 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1702 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic103 _ _ _ fact1696 fact1701 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1703 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic12 _ _ fact1702 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1704 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact495 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1705 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic103 _ _ _ fact1696 fact1704 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1706 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic76 _ _ fact1705 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1707 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1708 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1707 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1709 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1708 fact847 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1710 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic104 _ _ _ fact1696 fact1709 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1711 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact1710 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1712 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1713 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1714 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1712 fact1713 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1715 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic104 _ _ _ fact1696 fact1714 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1716 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact1715 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1717 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact481 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1718 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact1696 fact1717 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1719 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic9 _ _ fact1718 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1720 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1721 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1720 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1722 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact1721 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1723 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1722 fact512 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1724 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact1696 fact1723 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1725 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic2 _ _ fact1724 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1726 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1721 fact511 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1727 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact1696 fact1726 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1728 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic14 _ _ fact1727 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1729 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact494 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1730 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact1696 fact1729 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1731 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact1730 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1732 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic12 _ _ fact1731 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1733 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact1707 fact1692 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1734 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1733 fact526 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1735 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact1696 fact1734 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1736 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1710 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1737 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic75 _ _ _ fact1735 fact1736 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1738 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact1700 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1739 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1738 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1740 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact1696 fact1739 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1741 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic9 _ _ fact1740 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1742 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic12 _ _ fact1730 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1743 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1744 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact1743 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1745 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1746 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact1696 fact1745 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1747 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic12 _ _ fact1746 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1748 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1749 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1748 fact542 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1750 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact1696 fact1749 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1751 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact1750 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1752 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1712 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1753 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1752 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1754 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact1753 fact1708 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1755 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1754 fact498 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1756 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact1696 fact1755 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1757 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact1756 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1758 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact482 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1759 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic105 _ _ _ fact1696 fact1758 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1760 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic9 _ _ fact1759 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1761 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ fact1696 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1762 : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic76 _ _ fact1761 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1763 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1761 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1764 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic76 _ _ fact1763 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1765 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1707 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1766 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1765 fact882 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1767 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic106 _ _ _ fact1696 fact1766 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1768 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic22 _ _ _ fact1767 fact1730 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1769 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic12 _ _ fact1768 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1770 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1768 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1771 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic76 _ _ fact1770 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1772 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic76 _ _ fact1698 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1773 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic12 _ _ fact1397 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1774 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic12 _ _ fact1400 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1775 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ fact1406 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1776 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic10 _ _ fact1408 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1777 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3042 : Nonempty TopologyByExample.LongRay := condition334
  propLogic12 _ _ fact852 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1778 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic9 _ _ fact1777 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1779 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1780 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic9 _ _ fact1411 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1781 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact1419 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1782 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1414 fact1417 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1783 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic14 _ _ fact1782 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1784 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3057 : Nonempty TopologyByExample.LongRay := condition334
  have _h3058 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic33 _ _ _ fact1467 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1785 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic12 _ _ fact1784 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1786 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic12 _ _ fact1399 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1787 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3065 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic12 _ _ fact343 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1788 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic9 _ _ fact1787 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1789 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact1427 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1790 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3072 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic12 _ _ fact350 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1791 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic12 _ _ fact1790 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1792 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3077 : Nonempty TopologyByExample.ContinuumCube := condition835
  propLogic12 _ _ fact349 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1793 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic9 _ _ fact1792 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1794 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic9 _ _ fact1431 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1795 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic9 _ _ fact1434 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1796 : T0Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ fact1437 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1797 : T1Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ fact1439 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1798 : T2Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact1441 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1799 : T25Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ fact1445 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1800 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic76 _ _ fact1397 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1801 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h3095 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h3095
theorem fact1802 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h3096 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1801
  propLogic28 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1803 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic61 _ _ _ fact1300 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1804 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic12 _ _ fact1803 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1805 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1806 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact782 fact1805 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1807 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic10 _ _ fact1806 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1808 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic1 _ _ fact1807 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1809 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1805 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1810 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1809 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1811 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1812 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1811 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1813 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact1810 fact1812 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1814 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact1307 fact1813 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1815 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic73 _ _ fact1814 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1816 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1817 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic1 _ _ fact1816 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1818 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic61 _ _ _ fact1313 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1819 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic9 _ _ fact1818 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1820 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1821 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact1820 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1822 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic9 _ _ fact1821 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1823 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1824 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1823 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1825 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact1312 fact1824 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1826 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic10 _ _ fact1825 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1827 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1828 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1827 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1829 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact797 fact1828 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1830 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic2 _ _ fact1829 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1831 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic61 _ _ _ fact804 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1832 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic12 _ _ fact1831 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1833 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1834 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1835 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1833 fact1834 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1836 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact1835 fact1810 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1837 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1838 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1805 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1839 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact1837 fact1838 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1840 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic75 _ _ _ fact1836 fact1839 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1841 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1813 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1842 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact1328 fact1841 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1843 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic2 _ _ fact1842 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1844 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact1820 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1845 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact1844 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1846 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic12 _ _ fact1845 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1847 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1848 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic57 _ _ _ fact816 fact1847 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1849 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic10 _ _ fact1848 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1850 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic61 _ _ _ fact1334 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1851 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic9 _ _ fact1850 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1852 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic61 _ _ _ fact801 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1853 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic9 _ _ fact1852 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1854 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic76 _ _ fact1803 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1855 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1447 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1856 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1855 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1857 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact450 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1858 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1857 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1859 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact453 fact1451 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1860 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ fact1859 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1861 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact456 fact1454 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1862 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic10 _ _ fact1861 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1863 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1864 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact458 fact1863 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1865 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic10 _ _ fact1864 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1866 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1460 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1867 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact1866 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1868 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact465 fact1464 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1869 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1868 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1870 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact466 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1871 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1870 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1872 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact468 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1873 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1872 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1874 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact469 fact1471 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1875 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact457 fact1456 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1876 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1874 fact1875 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1877 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact467 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1878 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact1877 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1879 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact471 fact1474 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1880 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1879 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1881 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact473 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1882 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1881 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1883 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact472 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1884 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact1883 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1885 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact475 fact1453 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1886 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic10 _ _ fact1885 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1887 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1481 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1888 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact1887 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1889 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact476 fact1485 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1890 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ fact1889 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1891 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact460 fact1484 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1892 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ fact1891 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1893 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact451 fact1483 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1894 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1893 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1895 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact480 fact1489 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1896 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ fact1895 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1897 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic76 _ _ fact1855 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1898 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact483 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1899 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic12 _ _ fact1898 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1900 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact418 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1901 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic63 _ _ _ fact1900 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1902 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic12 _ _ fact1901 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1903 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact495 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1904 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ fact1903 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1905 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1906 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact847 fact1905 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1907 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic10 _ _ fact1906 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1908 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact430 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1909 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1713 fact1908 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1910 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic10 _ _ fact1909 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1911 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact481 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1912 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic9 _ _ fact1911 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1913 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact433 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1914 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact512 fact1913 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1915 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic2 _ _ fact1914 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1916 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact434 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1917 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic63 _ _ _ fact1916 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1918 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic12 _ _ fact1917 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1919 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact522 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1920 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic12 _ _ fact1919 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1921 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1922 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact526 fact1921 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1923 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact847 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1924 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1925 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1923 fact1924 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1926 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic75 _ _ _ fact1922 fact1925 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1927 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact534 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1928 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic9 _ _ fact1927 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1929 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact494 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1930 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic12 _ _ fact1929 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1931 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact539 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1932 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic12 _ _ fact1931 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1933 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact441 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1934 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact542 fact1933 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1935 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic10 _ _ fact1934 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1936 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1937 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact498 fact1936 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1938 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic10 _ _ fact1937 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1939 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact482 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1940 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic9 _ _ fact1939 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1941 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact438 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1942 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact491 fact1941 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1943 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ fact1942 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1944 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1945 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ fact1944 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1946 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact521 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1947 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic12 _ _ fact1946 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1948 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact561 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1949 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ fact1948 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1950 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ fact1898 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1951 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1952 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1953 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic19 _ _ _ fact1951 fact1952 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1954 : T2Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1953 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1955 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1956 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic42 _ _ _ fact1954 fact1955 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1957 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic51 _ _ fact1956 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1958 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1955 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1959 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic51 _ _ fact1958 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1960 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1951 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1961 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic113 _ _ fact1960 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1962 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1963 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1962 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))))
theorem fact1964 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1965 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1964 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1966 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic29 _ _ fact1965 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1967 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1968 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic29 _ _ fact1967 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1969 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.VaughanSpace)))
theorem fact1970 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1960 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1971 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic27 _ _ _ fact1970 fact1955 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1972 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1971 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1973 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1958 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1974 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic42 _ _ _ fact1951 fact1973 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1975 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic51 _ _ fact1974 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1976 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic51 _ _ fact1955 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1977 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1973 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1978 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1970 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1979 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1980 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1979 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1981 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1980 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1982 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic51 _ _ fact1981 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1983 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1980 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1984 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1967 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1985 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1984 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1986 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic7 _ _ _ fact1985 fact1965 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1987 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic29 _ _ fact1986 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1988 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1971 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1989 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1988 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1990 : T0Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic113 _ _ fact1952 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.VaughanSpace)))
theorem fact1991 : T1Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1954 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1992 : T1Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic113 _ _ fact1991 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1993 : T2Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1954 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1994 : T25Space TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1953 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1995 : T25Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic113 _ _ fact1994 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1996 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic76 _ _ fact1956 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1997 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1953 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1998 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1955 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1999 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1998 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact2000 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic42 _ _ _ fact1997 fact1999 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact2001 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1974 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact2002 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact2000 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact2003 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2004 : Nonempty TopologyByExample.LongLine := by
  have h3474 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h3474
theorem fact2005 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3475 : Nonempty TopologyByExample.LongLine := condition2004
  propLogic1 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact2006 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic114 _ _ _ _ _ fact1045 fact2005 fact1447 («conditional_rule.wedge-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2007 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ _ _ fact1045 fact2005 fact1032 fact1470 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2008 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ _ _ fact1045 fact2005 fact1036 fact1451 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2009 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact2010 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact2009 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact2011 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ _ _ fact1045 fact2005 fact1037 fact2010 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2012 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ _ _ fact1045 fact2005 fact1038 fact1454 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2013 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ _ _ fact1045 fact2005 fact1043 fact1863 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2014 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic116 _ _ _ _ _ fact1045 fact2005 fact1460 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2015 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic117 _ _ _ _ _ fact1045 fact2005 fact1025 fact1464 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2016 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic118 _ _ _ _ _ fact1045 fact2005 fact1048 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2017 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic117 _ _ _ _ _ fact1045 fact2005 fact1049 fact1471 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2018 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic118 _ _ _ _ _ fact1045 fact2005 fact1051 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2019 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic118 _ _ _ _ _ fact1045 fact2005 fact1040 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2020 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic117 _ _ _ _ _ fact1045 fact2005 fact1035 fact1474 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2021 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic118 _ _ _ _ _ fact1045 fact2005 fact1053 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2022 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic118 _ _ _ _ _ fact1045 fact2005 fact1052 («conditional_rule.wedge-separable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2023 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic117 _ _ _ _ _ fact1045 fact2005 fact1054 fact1453 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2024 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic116 _ _ _ _ _ fact1045 fact2005 fact1481 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2025 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic117 _ _ _ _ _ fact1045 fact2005 fact1034 fact1491 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
