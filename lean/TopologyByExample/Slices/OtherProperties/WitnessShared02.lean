/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LambdaConnectedness
public import TopologyByExample.Spaces.LambdaCovering
public import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaLocalConnectedness
public import TopologyByExample.Spaces.LambdaMetacompactness
public import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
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
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(LindelofSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_lindelofSpace
theorem fact1 : ¬(SigmaCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact2 : ¬(CompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
theorem fact5 : ¬(NormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact6 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact7 : ¬(RegularSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_regularSpace
theorem fact8 : ¬(CompletelyRegularSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact9 : ¬(PreconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_preconnectedSpace
theorem fact10 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffPlank.not_countableChainCondition
theorem fact11 : ¬(CountablyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_firstCountableTopology
theorem fact13 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
theorem fact15 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact17 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact20 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact21 : T25Space TopologyByExample.AlexandroffPlank :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact22 : T2Space TopologyByExample.AlexandroffPlank :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact23 : T1Space TopologyByExample.AlexandroffPlank :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact24 : T0Space TopologyByExample.AlexandroffPlank :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact25 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact27 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact28 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic37 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact30 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact31 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact32 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact33 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact34 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact35 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic9 _ _ _ fact32 fact34 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact36 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact37 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact38 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic38 _ _ _ _ fact37 fact32 fact34 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact39 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact40 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact41 : NormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact42 : Countable TopologyByExample.Appert := inferInstance
theorem fact43 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact44 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact45 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic124 _ _ _ _ _ fact41 fact31 fact43 fact44 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact46 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact47 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic9 _ _ _ fact44 fact34 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact48 : LindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact49 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact48 fact39 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact50 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic42 _ _ _ _ fact42 fact32 fact41 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact51 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact52 : ¬(Finite TopologyByExample.Appert) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact53 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic35 _ _ _ fact37 fact32 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact54 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact53 fact34 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact55 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact56 : HereditarilyLindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.Appert)))
theorem fact57 : RegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact58 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert :=
  propLogic35 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact59 : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact60 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic39 _ _ _ fact44 fact34 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact61 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact62 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact63 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact64 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact65 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact66 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic10 _ _ _ fact37 fact52 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact67 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact68 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact69 : T25Space TopologyByExample.Appert :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact70 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact71 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact72 : T1Space TopologyByExample.ArensFort :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact73 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact74 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact75 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic38 _ _ _ _ fact70 fact72 fact74 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact76 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact77 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact78 : TotallyDisconnectedSpace TopologyByExample.ArensFort :=
  propLogic40 _ _ _ fact77 fact72 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact79 : ¬(PreconnectedSpace TopologyByExample.ArensFort) :=
  propLogic9 _ _ _ fact78 fact74 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact80 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact81 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact82 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact83 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact84 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact85 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact86 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact87 : ¬(CountablyCompactSpace TopologyByExample.ArensFort) :=
  propLogic9 _ _ _ fact83 fact86 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact88 : LindelofSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact89 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ArensFort) :=
  propLogic39 _ _ _ fact77 fact74 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact90 : ¬(LocallyConnectedSpace TopologyByExample.ArensFort) :=
  propLogic39 _ _ _ fact78 fact74 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact91 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensFort) :=
  propLogic8 _ _ _ fact71 fact89 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.ArensFort)))
theorem fact92 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact93 : ParacompactSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ _ fact81 fact88 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.ArensFort)))
theorem fact94 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensFort :=
  propLogic40 _ _ _ fact80 fact72 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact95 : ¬(Subsingleton TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact96 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensFort) :=
  propLogic15 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensFort)))
theorem fact97 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ArensFort)))
theorem fact99 : SigmaCompactSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensFort)))
theorem fact100 : T0Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact101 : T25Space TopologyByExample.ArensFort :=
  propLogic21 _ _ _ fact100 fact81 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact102 : ZeroDimensionalSpace TopologyByExample.ArensFort :=
  propLogic79 _ _ _ _ fact93 fact71 fact77 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ArensFort)))
theorem fact103 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
theorem fact104 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact105 : CompactSpace TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.compactSpace
theorem fact106 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_stronglyConnectedSpace
theorem fact107 : ¬(NormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic125 _ _ _ _ fact105 fact104 fact106 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact108 : ¬(CompletelyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact109 : T0Space TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.t0Space
theorem fact110 : ¬(T1Space TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_t1Space
theorem fact111 : ¬(R0Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic2 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact112 : ¬(RegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact111 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact113 : ¬(CompletelyRegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact114 : ¬(LocallyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic27 _ _ _ fact103 fact106 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact115 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact116 : ¬(T2Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact117 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact118 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic27 _ _ _ fact104 fact106 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact119 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact120 : SigmaCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact121 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact122 : ¬(TotallySeparatedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact123 : ¬(T25Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact124 : WeaklyLocallyCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact125 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic5 _ _ _ fact109 fact122 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact126 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact127 : ¬(Finite ℕ) :=
  have h203 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h203
  (by
    let X := ℕ
    let h_infinite := h203
    exact (Infinite.not_finite))
theorem fact128 : ¬(CompactSpace ℕ) :=
  propLogic33 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact129 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic53 _ _ fact128 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact130 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact131 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact132 : CompletelyRegularSpace (ℕ → ℕ) :=
  propLogic50 _ _ fact131 («conditional_rule.countable-power-completely-regular» (X := (ℕ)))
theorem fact133 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact134 : ¬(PreconnectedSpace ℕ) :=
  propLogic33 _ _ _ fact126 fact133 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact135 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic53 _ _ fact134 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact136 : Countable ℕ :=
  have h220 : Countable ℕ := inferInstance
  let : Countable ℕ := h220
  (by
    let X := ℕ
    let h_countable := h220
    exact (inferInstance))
theorem fact137 : LindelofSpace ℕ :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact138 : ¬(CountablyCompactSpace ℕ) :=
  propLogic8 _ _ _ fact137 fact128 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact139 : ¬(CountablyCompactSpace (ℕ → ℕ)) :=
  propLogic20 _ _ fact138 («conditional_rule.countable-power-countably-compact» (X := (ℕ)))
theorem fact140 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic126 _ _ fact133 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact141 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact142 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact143 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact144 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic50 _ _ fact143 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
theorem fact145 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact146 : T2Space ℕ :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact147 : T1Space ℕ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition148 : Nonempty ℕ := by
  have h241 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h241
  have h240 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h241
    exact (inferInstance))
  exact h240
theorem fact149 : TopologyByExample.HasClosedPoint ℕ :=
  have _h242 : Nonempty ℕ := condition148
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
theorem fact150 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic29 _ _ fact149 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
theorem fact151 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic50 _ _ fact142 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact152 : LindelofSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact153 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic75 _ _ _ fact134 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact154 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact155 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic77 _ _ _ fact154 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
theorem fact156 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic50 _ _ fact145 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact157 : ParacompactSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℕ)))
theorem fact158 : T2Space (ℕ → ℕ) :=
  propLogic50 _ _ fact146 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact159 : NormalSpace (ℕ → ℕ) :=
  propLogic7 _ _ _ fact157 fact158 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℕ)))
theorem fact160 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic53 _ _ fact154 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact161 : RegularSpace ℕ :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact162 : RegularSpace (ℕ → ℕ) :=
  propLogic50 _ _ fact161 («conditional_rule.countable-power-regular» (X := (ℕ)))
theorem fact163 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact164 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic50 _ _ fact163 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact165 : ¬(SeqCompactSpace ℕ) :=
  propLogic37 _ _ _ fact145 fact128 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact166 : ¬(SeqCompactSpace (ℕ → ℕ)) :=
  propLogic53 _ _ fact165 («conditional_rule.countable-power-sequentially-compact» (X := (ℕ)))
theorem fact167 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic65 _ _ fact128 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact168 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact169 : T0Space ℕ :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact170 : T0Space (ℕ → ℕ) :=
  propLogic50 _ _ fact169 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact171 : T1Space (ℕ → ℕ) :=
  propLogic50 _ _ fact147 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact172 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact173 : TotallySeparatedSpace ℕ :=
  propLogic6 _ _ _ fact172 fact169 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact174 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact175 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic50 _ _ fact174 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact176 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic50 _ _ fact173 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact177 : T25Space ℕ :=
  propLogic21 _ _ _ fact169 fact161 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact178 : T25Space (ℕ → ℕ) :=
  propLogic50 _ _ fact177 («conditional_rule.countable-power-urysohn» (X := (ℕ)))
theorem fact179 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic65 _ _ fact128 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact180 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic50 _ _ fact172 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact181 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact182 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact183 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact184 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact185 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact186 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact187 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact188 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact186 fact187 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact189 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact190 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact191 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact192 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact188 fact191 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact193 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact194 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact195 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact196 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact195 fact182 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact197 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact198 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic33 _ _ _ fact194 fact181 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact199 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact200 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact201 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact202 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition203 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h340 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h340
theorem fact204 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h341 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition203
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact205 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact206 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact207 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact208 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic71 _ _ _ _ fact193 fact183 fact181 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact209 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact210 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact189 fact199 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact211 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h353 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition203
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact212 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic15 _ _ _ fact189 fact211 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact213 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact214 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact215 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic37 _ _ _ fact183 fact182 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact216 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact217 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact218 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact193 fact199 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact219 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact220 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact221 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic37 _ _ _ fact213 fact208 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact222 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact193 fact207 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact223 : Finite Bool :=
  have h379 : Finite Bool := inferInstance
  let : Finite Bool := h379
  (by
    let X := Bool
    let h_finite := h379
    exact (inferInstance))
theorem fact224 : CompactSpace Bool :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact225 : CompactSpace (ℕ → Bool) :=
  propLogic50 _ _ fact224 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact226 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact227 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h383 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h382 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact226 h383
    exact h382
theorem fact228 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact229 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact228 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact230 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic50 _ _ fact229 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact231 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact232 : ¬(Subsingleton Bool) :=
  have h392 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h392
  (by
    let X := Bool
    let h_nontrivial := h392
    exact (not_subsingleton X))
theorem fact233 : ¬(PreconnectedSpace Bool) :=
  propLogic33 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact234 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic53 _ _ fact233 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact235 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem fact236 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic126 _ _ fact232 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact237 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact238 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact239 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact240 : FirstCountableTopology (ℕ → Bool) :=
  propLogic50 _ _ fact239 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact241 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact242 : T0Space Bool :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition243 : Nonempty Bool := by
  have h412 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h412
  have h411 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h412
    exact (inferInstance))
  exact h411
theorem fact244 : TopologyByExample.HasClosedPoint Bool :=
  have _h413 : Nonempty Bool := condition243
  propLogic35 _ _ _ fact224 fact242 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact245 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic29 _ _ fact244 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact246 : SecondCountableTopology (ℕ → Bool) :=
  propLogic50 _ _ fact238 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact247 : LindelofSpace (ℕ → Bool) :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact248 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic75 _ _ _ fact233 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact249 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact250 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ fact249 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact251 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact252 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic50 _ _ fact251 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact253 : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact254 : ParacompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact255 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic53 _ _ fact249 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact256 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact257 : RegularSpace Bool :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact258 : RegularSpace (ℕ → Bool) :=
  propLogic50 _ _ fact257 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact259 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact260 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic50 _ _ fact259 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact261 : SeqCompactSpace Bool :=
  propLogic40 _ _ _ fact224 fact241 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact262 : SeqCompactSpace (ℕ → Bool) :=
  propLogic50 _ _ fact261 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact263 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic78 _ _ fact224 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact264 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℕ → Bool)))
theorem fact265 : T0Space (ℕ → Bool) :=
  propLogic50 _ _ fact242 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact266 : T2Space Bool :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact267 : T1Space Bool :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact268 : T1Space (ℕ → Bool) :=
  propLogic50 _ _ fact267 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact269 : T2Space (ℕ → Bool) :=
  propLogic50 _ _ fact266 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact270 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact271 : TotallyDisconnectedSpace Bool :=
  propLogic79 _ _ _ _ fact224 fact237 fact270 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact272 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic50 _ _ fact271 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact273 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact274 : TotallySeparatedSpace Bool :=
  propLogic80 _ _ _ fact273 fact233 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact275 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic50 _ _ fact274 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact276 : T25Space Bool :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact277 : T25Space (ℕ → Bool) :=
  propLogic50 _ _ fact276 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact278 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic78 _ _ fact224 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact279 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact280 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic50 _ _ fact279 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact281 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact282 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact283 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact284 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact285 : PerfectlyNormalSpace Circle :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact286 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact287 : CompletelyRegularSpace Circle :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact288 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact289 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact290 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact291 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact292 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact293 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact294 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact295 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact296 : FrechetUrysohnSpace Circle :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact297 : TopologyByExample.SubmetrizableSpace Circle :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Circle)))
theorem fact298 : TopologyByExample.FunctionallyHausdorffSpace Circle :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Circle)))
theorem fact299 : T2Space Circle :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact300 : T1Space Circle :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition301 : Nonempty Circle := by
  have h513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h513
theorem fact302 : TopologyByExample.HasClosedPoint Circle :=
  have _h514 : Nonempty Circle := condition301
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Circle)))
theorem fact303 : SigmaCompactSpace Circle :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact304 : LindelofSpace Circle :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Circle)))
theorem fact305 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact306 : LocallyConnectedSpace Circle :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact307 : LocallyPathConnectedSpace Circle :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact308 : NormalSpace Circle :=
  propLogic35 _ _ _ fact283 fact299 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact309 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact310 : RegularSpace Circle :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact311 : TopologicalSpace.SeparableSpace Circle :=
  propLogic21 _ _ _ fact292 fact283 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact312 : SecondCountableTopology Circle :=
  propLogic35 _ _ _ fact284 fact311 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact313 : SequentialSpace Circle :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact314 : SeqCompactSpace Circle :=
  propLogic21 _ _ _ fact313 fact291 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact315 : T0Space Circle :=
  propLogic21 _ _ _ fact311 fact290 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact316 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact317 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact318 : T25Space Circle :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Circle)))
theorem fact319 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact320 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic127 _ _ _ _ _ fact283 fact299 fact284 fact293 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact321 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact322 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact323 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact324 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact325 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact326 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact327 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact328 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact329 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic11 _ _ _ fact327 fact328 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact330 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact331 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic128 _ _ _ _ fact324 fact326 fact330 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact332 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic39 _ _ _ fact323 fact331 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact333 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact332 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact334 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact335 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact336 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact337 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact338 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact339 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact340 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic33 _ _ _ fact324 fact339 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact341 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic37 _ _ _ fact336 fact335 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact342 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact343 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact344 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic5 _ _ _ fact324 fact342 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact345 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h589 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h589
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact346 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h591 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h592 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h591
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h592
  have h593 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h591
    let h_uncountable := h592
    exact (inferInstance))
  let : Infinite ℝ := h593
  (by
    let X := ℝ
    let h_continuum := h591
    let h_uncountable := h592
    let h_infinite := h593
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact347 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact348 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact349 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact350 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact351 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact352 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact353 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact354 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h607 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h608 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h607
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h608
  (by
    let X := ℝ
    let h_continuum := h607
    let h_uncountable := h608
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact355 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic10 _ _ _ fact353 fact354 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact356 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic67 _ _ _ _ _ fact349 fact351 fact352 fact355 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact357 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact358 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact359 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h618 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h619 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h618
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h619
  have h620 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h618
    let h_uncountable := h619
    exact (inferInstance))
  let : Infinite ℝ := h620
  (by
    let X := ℝ
    let h_continuum := h618
    let h_uncountable := h619
    let h_infinite := h620
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact360 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact361 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic33 _ _ _ fact358 fact360 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact362 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact363 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h625 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h626 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h625
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h626
  have h627 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h625
    let h_uncountable := h626
    exact (inferInstance))
  let : Infinite ℝ := h627
  (by
    let X := ℝ
    let h_continuum := h625
    let h_uncountable := h626
    let h_infinite := h627
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition364 : Nonempty (CofiniteTopology ℝ) := by
  have h630 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h631 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h630
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h631
  have h632 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h630
    let h_uncountable := h631
    exact (inferInstance))
  let : Infinite ℝ := h632
  have h629 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h630
    let h_uncountable := h631
    let h_infinite := h632
    exact (inferInstance))
  exact h629
theorem fact365 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h633 : Nonempty (CofiniteTopology ℝ) := condition364
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact366 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h636 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h637 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h636
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h637
  have h638 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h636
    let h_uncountable := h637
    exact (inferInstance))
  let : Infinite ℝ := h638
  (by
    let X := ℝ
    let h_continuum := h636
    let h_uncountable := h637
    let h_infinite := h638
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact367 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact368 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact369 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h644 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h644
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact370 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact371 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact372 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact373 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact345 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact374 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact375 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact376 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact377 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic10 _ _ _ fact363 fact376 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact378 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact379 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact380 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic5 _ _ _ fact358 fact378 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact381 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact382 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact383 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact384 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact385 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact383 fact384 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact386 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact387 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact388 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact389 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact390 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic5 _ _ _ fact388 fact389 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact391 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic129 _ _ _ _ _ fact385 fact384 fact386 fact390 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact392 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact393 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact394 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact395 : R0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact396 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact385 fact395 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact397 : ¬(DiscreteTopology TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact398 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic9 _ _ _ fact386 fact397 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact399 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact400 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact401 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic8 _ _ _ fact400 fact392 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact402 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact403 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic39 _ _ _ fact386 fact397 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact404 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact405 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic8 _ _ _ fact404 fact397 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact406 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic3 _ _ fact398 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact407 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact408 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact409 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic37 _ _ _ fact382 fact392 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact410 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic21 _ _ _ fact388 fact407 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact411 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic130 _ _ _ _ fact384 fact386 fact390 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact412 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact413 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact414 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact415 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact414 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact416 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact417 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact418 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact419 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact420 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact421 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ _ fact418 fact420 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact422 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact423 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact424 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ _ fact421 fact423 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact425 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact426 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact427 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact428 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic9 _ _ _ fact425 fact427 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact429 : ¬(CountablyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic8 _ _ _ fact418 fact413 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact430 : FirstCountableTopology TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompleteErdos)))
theorem fact431 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic39 _ _ _ fact425 fact427 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact432 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact433 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact434 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact435 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact436 : ¬(SeqCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic37 _ _ _ fact415 fact413 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact437 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact438 : T25Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact439 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic130 _ _ _ _ fact420 fact425 fact426 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition440 : Nonempty Prop := by
  have h767 : Nonempty Prop := inferInstance
  exact h767
theorem fact441 : ¬(CompactSpace (ℕ × Prop)) :=
  have _h766 : Nonempty ℕ := condition148
  have _h768 : Nonempty Prop := condition440
  propLogic12 _ _ _ fact128 («conditional_rule.product-compact» (X := (ℕ)) (Y := (Prop)))
theorem fact442 : CompletelyNormalSpace Prop := inferInstance
theorem fact443 : CompletelyNormalSpace (ℕ × Prop) :=
  have _h771 : Nonempty ℕ := condition148
  propLogic61 _ _ _ fact126 fact442 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact444 : T0Space Prop := inferInstance
theorem fact445 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact446 : ¬(R0Space Prop) :=
  propLogic2 _ _ _ fact444 fact445 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact447 : ¬(RegularSpace Prop) :=
  propLogic3 _ _ fact446 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact448 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact449 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h780 : Nonempty ℕ := condition148
  have _h781 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact448 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact450 : ¬(PreconnectedSpace (ℕ × Prop)) :=
  have _h784 : Nonempty ℕ := condition148
  have _h785 : Nonempty Prop := condition440
  propLogic12 _ _ _ fact134 («conditional_rule.product-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact451 : ¬(CountablyCompactSpace (ℕ × Prop)) :=
  have _h788 : Nonempty Prop := condition440
  propLogic20 _ _ fact138 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact452 : Finite Prop := inferInstance
theorem fact453 : CompactSpace Prop :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact454 : LindelofSpace (ℕ × Prop) :=
  propLogic131 _ _ _ _ _ fact137 fact453 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact455 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact456 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact457 : LocallyConnectedSpace Prop :=
  propLogic0 _ _ fact456 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact458 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic21 _ _ _ fact455 fact457 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact459 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact460 : LocallyPathConnectedSpace ℕ :=
  propLogic4 _ _ fact459 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact461 : LocallyPathConnectedSpace (ℕ × Prop) :=
  propLogic21 _ _ _ fact460 fact456 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact462 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact463 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact462 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact464 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h811 : Nonempty ℕ := condition148
  have _h812 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact463 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
theorem fact465 : NormalSpace Prop :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact466 : NormalSpace (ℕ × Prop) :=
  have _h817 : Nonempty ℕ := condition148
  propLogic63 _ _ _ fact126 fact465 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact467 : TopologyByExample.PSpace ℕ :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact468 : AlexandrovDiscrete Prop :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact469 : TopologyByExample.PSpace Prop :=
  propLogic4 _ _ fact468 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact470 : TopologyByExample.PSpace (ℕ × Prop) :=
  propLogic21 _ _ _ fact467 fact469 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (Prop)))
theorem fact471 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × Prop)) :=
  have _h828 : Nonempty ℕ := condition148
  have _h829 : Nonempty Prop := condition440
  propLogic12 _ _ _ fact154 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact472 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact473 : ¬(PerfectlyNormalSpace (ℕ × Prop)) :=
  have _h834 : Nonempty ℕ := condition148
  propLogic20 _ _ fact472 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact474 : ¬(RegularSpace (ℕ × Prop)) :=
  have _h837 : Nonempty ℕ := condition148
  have _h838 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact447 («conditional_rule.product-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact475 : SecondCountableTopology Prop :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact476 : TopologicalSpace.SeparableSpace Prop :=
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact477 : TopologicalSpace.SeparableSpace (ℕ × Prop) :=
  propLogic21 _ _ _ fact163 fact476 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (Prop)))
theorem fact478 : ¬(SeqCompactSpace (ℕ × Prop)) :=
  propLogic3 _ _ fact451 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ × Prop)))
theorem fact479 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact480 : SigmaCompactSpace Prop :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact481 : SigmaCompactSpace (ℕ × Prop) :=
  propLogic21 _ _ _ fact479 fact480 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact482 : T0Space (ℕ × Prop) :=
  propLogic21 _ _ _ fact169 fact444 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact483 : ¬(T1Space (ℕ × Prop)) :=
  have _h857 : Nonempty ℕ := condition148
  have _h858 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact445 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
theorem fact484 : ¬(T2Space (ℕ × Prop)) :=
  have _h861 : Nonempty ℕ := condition148
  have _h862 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact462 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
theorem fact485 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact486 : ¬(TotallyDisconnectedSpace (ℕ × Prop)) :=
  have _h867 : Nonempty ℕ := condition148
  have _h868 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact485 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (Prop)))
theorem fact487 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact488 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h873 : Nonempty ℕ := condition148
  have _h874 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact487 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
theorem fact489 : ¬(T25Space Prop) :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact490 : ¬(T25Space (ℕ × Prop)) :=
  have _h879 : Nonempty ℕ := condition148
  have _h880 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact489 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (Prop)))
theorem fact491 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact492 : WeaklyLocallyCompactSpace Prop :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact493 : WeaklyLocallyCompactSpace (ℕ × Prop) :=
  propLogic21 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact494 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic5 _ _ _ fact444 fact487 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact495 : ¬(ZeroDimensionalSpace (ℕ × Prop)) :=
  have _h891 : Nonempty ℕ := condition148
  have _h892 : Nonempty Prop := condition440
  propLogic84 _ _ _ fact494 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (Prop)))
theorem fact496 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact497 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h897 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h897
  have h898 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h897
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h898
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h897
    let h_infinite := h898
    exact (Infinite.not_finite))
theorem fact498 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic33 _ _ _ fact496 fact497 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact499 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact500 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact499 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact501 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact502 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic33 _ _ _ fact496 fact501 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact503 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h909 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h909
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h909
    exact (not_countable))
theorem fact504 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 _ _ _ fact496 fact503 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact505 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic8 _ _ _ fact496 fact503 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact506 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact507 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic39 _ _ _ fact506 fact498 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact508 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact509 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact508 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact510 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact511 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition512 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h928 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h928
  have h929 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h928
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h929
  have h927 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h928
    let h_infinite := h929
    exact (inferInstance))
  exact h927
theorem fact513 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h930 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition512
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact514 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic3 _ _ fact505 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact515 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact516 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact517 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact515 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact518 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact506 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact519 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic3 _ _ fact502 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact520 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact521 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact522 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic11 _ _ _ fact521 fact503 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact523 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact524 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic37 _ _ _ fact508 fact498 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact525 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic3 _ _ fact514 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact526 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact527 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ _ fact499 fact526 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact528 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact529 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic21 _ _ _ fact526 fact520 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact530 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact531 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact532 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact533 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact534 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact535 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact536 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact537 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact536 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact538 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact539 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact540 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact541 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact542 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact543 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact542 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact544 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact545 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact546 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact547 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact548 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact549 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact550 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact542 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact551 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact536 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact552 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact553 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact534 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact554 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact555 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic40 _ _ _ fact541 fact545 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact556 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact557 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact544 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact558 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact559 : T0Space TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact554 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact560 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic10 _ _ _ fact541 fact550 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact561 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic37 _ _ _ fact558 fact550 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact562 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact560 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact563 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact561 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact564 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact561 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact565 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact547 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact566 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact537 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact567 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h1027 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1027
  (by
    let X := ℝ
    let h_uncountable := h1027
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact568 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact567 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact569 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition570 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h1033 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1033
  have h1032 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1033
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1032
theorem fact571 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h1034 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact572 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact573 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact574 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact575 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic32 _ _ _ _ fact571 fact572 fact574 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact576 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ fact568 fact575 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact577 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact576 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition578 : Nonempty (WithTopology Bool ⊤) := by
  have h1044 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1044
  have h1043 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1044
    exact (inferInstance))
  exact h1043
theorem fact579 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1045 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic20 _ _ fact577 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact580 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact581 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1054 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1054
  (by
    let X := ℝ
    let h_uncountable := h1054
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact582 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact581 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact583 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic33 _ _ _ fact568 fact582 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact584 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact580 fact583 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact585 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1058 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1059 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic69 _ _ _ fact584 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact586 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact568 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact587 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact588 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact587 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact589 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic35 _ _ _ fact586 fact588 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact590 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact591 : TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact592 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
theorem fact593 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact594 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact593 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact595 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic34 _ _ _ _ _ fact569 fact591 fact592 fact594 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact596 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1076 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic20 _ _ fact595 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact597 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact567 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact598 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact587 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact599 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact600 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic35 _ _ _ fact597 fact599 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact601 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic35 _ _ _ fact590 fact569 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact602 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact603 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact604 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact603 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact605 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact602 fact604 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact606 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1095 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1096 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic69 _ _ _ fact605 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact607 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1099 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic20 _ _ fact576 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact608 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact602 fact582 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact609 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1104 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1105 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic69 _ _ _ fact608 («conditional_rule.product-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact610 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact567 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact611 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1114 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1114
  (by
    let X := ℝ
    let h_uncountable := h1114
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
theorem fact612 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact611 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact613 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ _ _ fact610 fact612 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact614 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact615 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1118 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1119 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic69 _ _ _ fact614 («conditional_rule.product-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact616 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1124 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1124
  (by
    let X := ℝ
    let h_uncountable := h1124
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact617 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact616 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact618 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1126 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic20 _ _ fact617 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact619 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1129 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic20 _ _ fact616 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact620 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1134 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1134
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1134
    exact (not_subsingleton X))
theorem fact621 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact587 fact620 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact622 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1136 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1137 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic70 _ _ _ fact621 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact623 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact621 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact624 : ¬(T1Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1142 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1143 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic70 _ _ _ fact623 («conditional_rule.product-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact625 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1146 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1147 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic69 _ _ _ fact594 («conditional_rule.product-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact626 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact594 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact627 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1152 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1153 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic69 _ _ _ fact626 («conditional_rule.product-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact628 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic38 _ _ _ _ fact590 fact569 fact604 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact629 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1158 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition570
  have _h1159 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic69 _ _ _ fact628 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact630 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition631 : Nonempty ℝ := by
  have h1162 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1162
theorem fact632 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1163 : Nonempty ℝ := condition631
  have _h1164 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic12 _ _ _ fact630 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact633 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact634 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact633 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact635 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic21 _ _ _ fact634 fact588 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact636 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact637 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic8 _ _ _ fact636 fact630 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact638 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact639 : ¬(CountablyCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1175 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic20 _ _ fact638 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact640 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact641 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact640 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact642 : LindelofSpace ℝ :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact643 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact644 : LindelofSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic131 _ _ _ _ _ fact642 fact643 («conditional_rule.product-lindelof-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact645 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact587 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact646 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact647 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic33 _ _ _ fact646 fact620 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact648 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact645 fact647 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact649 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact648 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact650 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1193 : Nonempty ℝ := condition631
  have _h1194 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic84 _ _ _ fact649 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact651 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact641 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact652 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact653 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact654 : TopologicalSpace.SeparableSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic21 _ _ _ fact651 fact653 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact655 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact656 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact655 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact657 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact658 : SigmaCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic21 _ _ _ fact656 fact657 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact659 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1210 : Nonempty ℝ := condition631
  have _h1211 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic84 _ _ _ fact621 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact660 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1214 : Nonempty ℝ := condition631
  have _h1215 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic84 _ _ _ fact623 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact661 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1218 : Nonempty ℝ := condition631
  have _h1219 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic84 _ _ _ fact648 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact662 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic2 _ _ _ fact587 fact620 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact663 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact588 fact662 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact664 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1226 : Nonempty ℝ := condition631
  have _h1227 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic84 _ _ _ fact663 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact665 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact648 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact666 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1232 : Nonempty ℝ := condition631
  have _h1233 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic84 _ _ _ fact665 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact667 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact648 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact668 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1238 : Nonempty ℝ := condition631
  have _h1239 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic84 _ _ _ fact667 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact669 : WeaklyLocallyCompactSpace ℝ :=
  propLogic4 _ _ fact655 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact670 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact671 : WeaklyLocallyCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic21 _ _ _ fact669 fact670 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact672 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact630 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact673 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic10 _ _ _ fact634 fact672 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact674 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1252 : Nonempty ℝ := condition631
  have _h1253 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic12 _ _ _ fact673 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact675 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition676 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h1256 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h1256
theorem fact677 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h1257 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition676
  propLogic1 _ _ fact675 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact678 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact679 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
theorem fact680 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic9 _ _ _ fact678 fact679 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact681 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact682 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact683 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact682 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact684 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact681 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact685 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact684 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact686 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic9 _ _ _ fact682 fact685 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact687 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact688 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact689 : LindelofSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact690 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ _ fact689 fact680 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact691 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact692 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact691 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact693 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact692 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact694 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic9 _ _ _ fact682 fact684 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact695 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact696 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact697 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact696 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact698 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact686 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact699 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact683 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact700 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact687 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact701 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact700 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact702 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact703 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact704 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ _ fact682 fact703 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact705 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact704 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact706 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic21 _ _ _ fact703 fact699 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact707 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic37 _ _ _ fact699 fact677 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact708 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact709 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact708 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact710 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact711 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact712 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic83 _ _ _ fact710 fact711 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact713 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic28 _ _ fact712 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact714 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact713 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact715 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact716 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact717 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ _ fact715 fact716 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact718 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ _ fact717 fact716 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact719 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact720 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact721 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic23 _ _ _ _ fact719 fact720 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact722 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact718 fact721 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact723 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact724 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact723 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact725 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact726 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact725 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact727 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact724 fact726 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact728 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact724 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact729 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact726 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact730 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact728 fact729 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact731 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact732 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact731 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact733 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact732 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact734 : ¬(DiscreteTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact733 («conditional_rule.sum-discrete» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact735 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact736 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact735 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact737 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact724 fact708 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact738 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact737 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact739 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact740 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact739 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact741 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic44 _ _ _ _ fact715 fact740 fact716 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact742 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ _ fact741 fact731 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact743 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact742 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact744 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact740 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact745 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ _ fact744 fact733 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact746 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact745 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact747 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact732 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact748 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact749 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic23 _ _ _ _ fact719 fact720 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact750 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact748 fact749 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact751 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact731 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact752 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic23 _ _ _ _ fact719 fact720 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact753 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact717 fact752 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact754 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact755 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact756 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic17 _ _ fact755 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact757 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact754 fact756 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact758 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact759 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact760 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact759 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact761 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact762 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic17 _ _ fact710 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact763 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact761 fact762 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact764 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact723 fact725 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact765 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact737 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact766 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ _ _ fact765 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact767 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact754 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact768 : T0Space TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact755 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact769 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic17 _ _ fact768 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact770 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact767 fact769 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact771 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact715 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact772 : T1Space TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact719 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact773 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic17 _ _ fact772 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact774 : T1Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact771 fact773 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact775 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic30 _ _ _ fact719 fact720 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact776 : T2Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact715 fact775 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact777 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic40 _ _ _ fact756 fact773 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact778 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact740 fact777 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact779 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact780 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact779 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact781 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic44 _ _ _ _ fact719 fact780 fact720 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact782 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic132 _ _ _ fact781 fact720 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact783 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic6 _ _ _ fact782 fact769 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact784 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact739 fact783 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact785 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact739 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact786 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic31 _ _ _ fact719 fact720 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact787 : T25Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact785 fact786 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact788 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact789 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact788 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact790 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact716 fact789 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact791 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ fact741 fact782 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact792 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact793 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact794 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact795 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact796 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact795 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact797 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact798 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact799 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic35 _ _ _ fact797 fact798 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact800 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact799 fact794 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact801 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ _ fact796 fact800 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact802 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact801 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact803 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact804 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact803 fact794 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact805 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic39 _ _ _ fact795 fact804 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact806 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact807 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic35 _ _ _ fact792 fact798 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact808 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact807 fact806 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact809 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact808 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact810 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact795 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact811 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic40 _ _ _ fact797 fact798 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact812 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact811 fact806 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact813 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact805 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact814 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact815 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact816 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact817 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact798 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact818 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
theorem fact819 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact818 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact820 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact819 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact821 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact822 : ¬(NormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ _ fact821 fact818 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact823 : ¬(CompletelyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact822 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact824 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact825 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact826 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact825 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact827 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ _ fact824 fact826 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact828 : CompletelyRegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ _ fact827 fact826 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact829 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact830 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
theorem fact831 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact824 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition832 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1494 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1494
theorem fact833 : TopologyByExample.HasClosedPoint TopologyByExample.GillmanJerisonLambda :=
  have _h1495 : Nonempty TopologyByExample.GillmanJerisonLambda := condition832
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact834 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
theorem fact835 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact834 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact836 : ¬(LindelofSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic15 _ _ _ fact827 fact822 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact837 : ¬(LocallyConnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
theorem fact838 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact839 : ¬(PerfectlyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact818 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact840 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact841 : TopologicalSpace.SeparableSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact842 : ¬(SeqCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact819 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact843 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact844 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
theorem fact845 : ¬(TotallyDisconnectedSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact844 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact846 : ¬(TotallySeparatedSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact845 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact847 : T25Space TopologyByExample.GillmanJerisonLambda :=
  propLogic21 _ _ _ fact843 fact827 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact848 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic10 _ _ _ fact829 fact835 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact849 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact850 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact851 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact852 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact853 : TopologyByExample.RealcompactSpace TopologyByExample.Helly.Space :=
  propLogic35 _ _ _ fact850 fact852 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.Helly.Space)))
theorem fact854 : CompletelyRegularSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact853 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact855 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact849 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact856 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact855 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact857 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact858 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact857 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact859 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact860 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact859 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact861 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact850 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact862 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact861 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact863 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic37 _ _ _ fact860 fact858 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact864 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact865 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact864 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact866 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact852 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition867 : Nonempty TopologyByExample.Helly.Space := by
  have h1542 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1542
theorem fact868 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1543 : Nonempty TopologyByExample.Helly.Space := condition867
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact869 : SigmaCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact850 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact870 : LindelofSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact869 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Helly.Space)))
theorem fact871 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact872 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact871 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact873 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact874 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact851 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact875 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact874 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact876 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic35 _ _ _ fact850 fact852 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact877 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact850 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact878 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact852 fact877 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact879 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact880 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact865 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact881 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic21 _ _ _ fact880 fact861 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact882 : T0Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact883 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact856 fact863 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact884 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact883 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact885 : T25Space TopologyByExample.Helly.Space :=
  propLogic21 _ _ _ fact882 fact878 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact886 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact873 fact874 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact887 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic58 _ _ _ fact833 fact820 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact888 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic58 _ _ _ fact833 fact823 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact889 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic61 _ _ _ fact833 fact828 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact890 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic61 _ _ _ fact833 fact829 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact891 : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic58 _ _ _ fact833 fact819 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact892 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic58 _ _ _ fact833 fact830 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact893 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ _ fact833 fact836 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact894 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ _ fact833 fact837 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact895 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ _ fact833 fact839 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact896 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic1 _ _ fact895 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact897 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ _ fact833 fact822 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact898 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ _ fact833 fact834 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact899 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic63 _ _ _ fact833 fact827 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact900 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ _ fact833 fact840 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact901 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic63 _ _ _ fact833 fact841 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact902 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ _ fact833 fact842 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact903 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic55 _ _ fact833 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact904 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic3 _ _ fact903 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact905 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic3 _ _ fact904 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact906 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic55 _ _ fact833 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact907 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic1 _ _ fact906 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact908 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic3 _ _ fact907 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact909 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact910 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic55 _ _ fact833 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact911 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem fact912 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact911 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact913 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem fact914 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact913 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact915 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact916 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact915 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact917 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem fact918 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact919 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact918 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
theorem fact920 : ¬(CountablyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic8 _ _ _ fact919 fact912 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact921 : FirstCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact914 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact922 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem fact923 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact922 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition924 : Nonempty TopologyByExample.InfiniteBroom := by
  have h1646 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h1646
theorem fact925 : TopologyByExample.HasClosedPoint TopologyByExample.InfiniteBroom :=
  have _h1647 : Nonempty TopologyByExample.InfiniteBroom := condition924
  propLogic0 _ _ fact923 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.InfiniteBroom)))
theorem fact926 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem fact927 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact926 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact928 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem fact929 : ¬(LocallyPathConnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact928 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact930 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact931 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic7 _ _ _ fact930 fact922 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact932 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic21 _ _ _ fact914 fact919 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact933 : ¬(SeqCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic37 _ _ _ fact914 fact912 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact934 : T0Space TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact923 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InfiniteBroom)))
theorem fact935 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem fact936 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact935 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact937 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact938 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic10 _ _ _ fact917 fact927 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem fact939 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact940 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact941 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic1 _ _ fact940 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact942 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact943 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact944 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact945 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact946 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact947 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact948 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic7 _ _ _ fact946 fact947 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact949 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact950 : R0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact949 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact951 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic7 _ _ _ fact948 fact950 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact952 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact939 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact953 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact952 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact954 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact955 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact954 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact956 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic8 _ _ _ fact955 fact941 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact957 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact954 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact958 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact959 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact958 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact960 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact947 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition961 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h1706 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h1706
theorem fact962 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h1707 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition961
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact963 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact964 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact941 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact965 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact966 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact967 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact966 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact968 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact954 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact969 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic37 _ _ _ fact943 fact941 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact970 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact971 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact963 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact972 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact971 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact973 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact959 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact974 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact975 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic10 _ _ _ fact953 fact964 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact976 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact977 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition978 : Nonempty TopologyByExample.KirchSpace := by
  have h1731 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1731
theorem fact979 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1732 : Nonempty TopologyByExample.KirchSpace := condition978
  propLogic3 _ _ fact977 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact980 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic33 _ _ _ fact976 fact979 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact981 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact982 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact983 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact984 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact985 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic133 _ _ _ _ fact981 fact982 fact984 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact986 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact985 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact987 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact982 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact988 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact987 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact989 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact990 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic39 _ _ _ fact988 fact989 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact991 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact990 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact992 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact993 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic36 _ _ _ fact992 fact979 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact994 : LindelofSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact976 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KirchSpace)))
theorem fact995 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact996 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic40 _ _ _ fact976 fact987 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact997 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact996 fact993 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact998 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact999 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact982 fact980 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1000 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact991 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1001 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic40 _ _ _ fact976 fact981 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
theorem fact1002 : TopologicalSpace.SeparableSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact976 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KirchSpace)))
theorem fact1003 : ¬(SeqCompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact985 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1004 : SigmaCompactSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact976 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1005 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact987 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact1006 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact992 fact979 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1007 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact1008 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact1009 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic37 _ _ _ fact982 fact984 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1010 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1011 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact1012 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1013 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1012 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1014 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1015 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1016 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1017 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1018 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic2 _ _ _ fact1016 fact1017 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1019 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1018 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1020 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1021 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact1022 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1021 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1023 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1024 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1023 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1025 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1024 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1026 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1025 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact1027 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact1028 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1027 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1029 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1030 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact1031 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1011 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1032 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic134 _ _ _ fact1030 fact1031 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact1033 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1034 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1033 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1035 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1017 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1036 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1035 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1037 : NormalSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1015 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1038 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1018 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1039 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1012 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1040 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1041 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1042 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1017 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1043 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1035 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1044 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic40 _ _ _ fact1037 fact1041 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1045 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1035 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1046 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1047 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ _ fact1016 fact1043 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact1048 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1049 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1050 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1832 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h1831 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1049 h1832
    exact h1831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1051 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1836 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h1835 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1049 h1836
    exact h1835
theorem fact1052 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1053 : RegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1051 fact1052 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1054 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1053 fact1052 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1055 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1056 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1057 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1058 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1059 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1058 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1060 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1059 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1061 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1062 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1061 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1063 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact1064 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1065 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1051 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1066 : Nonempty TopologyByExample.LongLine := by
  have h1852 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h1852
theorem fact1067 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h1853 : Nonempty TopologyByExample.LongLine := condition1066
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1068 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1061 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1069 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic11 _ _ _ fact1059 fact1048 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1070 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1071 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1070 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1072 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1071 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1073 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1050 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1074 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1057 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1075 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1074 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact1076 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1069 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1077 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1078 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact1056 fact1063 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact1079 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1078 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact1080 : T25Space TopologyByExample.LongLine :=
  propLogic21 _ _ _ fact1077 fact1053 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1081 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact1056 fact1068 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact1082 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1083 : Nonempty TopologyByExample.LongRay := by
  have h1882 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1882
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1084 : Nonempty TopologyByExample.ContinuumCube := by
  have h1884 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1884
theorem fact1085 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1883 : Nonempty TopologyByExample.LongRay := condition1083
  have _h1885 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic12 _ _ _ fact1082 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1086 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1087 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact1086 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1088 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1089 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1893 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1892 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1088 h1893
    exact h1892
theorem fact1090 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1091 : RegularSpace TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact1089 fact1090 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1092 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact1091 fact1090 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1093 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact1094 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact1095 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic35 _ _ _ fact1093 fact1094 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1096 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1095 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1097 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1092 fact1096 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1098 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact1099 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact1098 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact1100 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact1101 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1100 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1102 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1101 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1103 : PreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1099 fact1102 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1104 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1105 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact1106 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact1107 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic18 _ _ fact1106 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1108 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ _ fact1093 fact1105 fact1107 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1109 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1916 : Nonempty TopologyByExample.LongRay := condition1083
  propLogic20 _ _ fact1108 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1110 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact1089 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1111 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1922 : Nonempty TopologyByExample.LongRay := condition1083
  propLogic0 _ _ fact1110 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact1112 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1925 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic0 _ _ fact1105 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact1113 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1111 fact1112 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1114 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1087 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1115 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact1116 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact1115 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact1117 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact1116 fact1082 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact1118 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1935 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic20 _ _ fact1117 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1119 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1120 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1119 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1121 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact1120 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1122 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1123 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1122 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1124 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1123 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1125 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1121 fact1124 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1126 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1120 fact1123 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1127 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1128 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1127 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1129 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1130 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1954 : Nonempty TopologyByExample.LongRay := condition1083
  have _h1955 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic84 _ _ _ fact1129 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1131 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1098 fact1101 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1132 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1133 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1960 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic20 _ _ fact1132 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1134 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1135 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact1094 fact1134 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1136 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1091 fact1135 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1137 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1138 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1137 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1139 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1138 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1140 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1973 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic20 _ _ fact1139 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1141 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1976 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic20 _ _ fact1138 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1142 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1143 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1117 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1144 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1981 : Nonempty TopologyByExample.LongRay := condition1083
  have _h1982 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic12 _ _ _ fact1143 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1145 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact1110 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1146 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1105 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1147 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1145 fact1146 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1148 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1110 fact1105 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1149 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1089 fact1094 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1150 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1151 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic27 _ _ _ fact1093 fact1150 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1152 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1151 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact1153 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact1102 fact1152 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact1154 : ¬(TotallyDisconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2001 : Nonempty TopologyByExample.LongRay := condition1083
  have _h2002 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic84 _ _ _ fact1153 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1155 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1153 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1156 : ¬(TotallySeparatedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2007 : Nonempty TopologyByExample.LongRay := condition1083
  have _h2008 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic84 _ _ _ fact1155 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1157 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1086 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1158 : T25Space TopologyByExample.LongRay :=
  propLogic21 _ _ _ fact1145 fact1091 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1159 : T25Space TopologyByExample.ContinuumCube :=
  propLogic21 _ _ _ fact1146 fact1135 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1160 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1158 fact1159 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1161 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact1090 fact1134 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1162 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact1124 fact1128 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1163 : ¬(ZeroDimensionalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2023 : Nonempty TopologyByExample.LongRay := condition1083
  have _h2024 : Nonempty TopologyByExample.ContinuumCube := condition1084
  propLogic84 _ _ _ fact1162 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1164 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1165 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ fact1164 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1166 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1167 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1168 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2032 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h2031 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1167 h2032
    exact h2031
theorem fact1169 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1170 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact1168 fact1169 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1171 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact1170 fact1169 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1172 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1171 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1173 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1168 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1174 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1175 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1176 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1175 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1177 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic134 _ _ _ fact1174 fact1176 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact1178 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic128 _ _ _ _ fact1173 fact1177 fact1176 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1179 : ¬(PreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ fact1178 («conditional_rule.countable-power-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1180 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1181 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1180 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1182 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2051 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h2048 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic21 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1167 fact1181 h2051
    exact h2048
theorem fact1183 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1182 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1184 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1185 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1184 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1186 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1187 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1186 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1188 : Nonempty TopologyByExample.OmegaOne := by
  have h2060 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h2060
theorem fact1189 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h2061 : Nonempty TopologyByExample.OmegaOne := condition1188
  propLogic0 _ _ fact1173 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1190 : TopologyByExample.HasClosedPoint (ℕ → TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1189 («conditional_rule.countable-power-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1191 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact1181 fact1164 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1192 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic20 _ _ fact1191 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1193 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic75 _ _ _ fact1178 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1194 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ _ fact1174 fact1176 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1195 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact1168 fact1194 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1196 : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic77 _ _ _ fact1195 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1197 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1198 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1197 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1199 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ fact1198 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1200 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1201 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ fact1195 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1202 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1166 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1203 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1170 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1204 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1205 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1204 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1206 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1205 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1207 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ fact1206 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1208 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ fact1205 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1209 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic65 _ _ fact1164 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1210 : T0Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1211 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1210 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1212 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1173 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1213 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1168 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact1214 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic40 _ _ _ fact1174 fact1173 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1215 : TotallyDisconnectedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1214 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1216 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic44 _ _ _ _ fact1168 fact1214 fact1169 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1217 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ _ fact1216 fact1210 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1218 : TotallySeparatedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1217 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1219 : T25Space TopologyByExample.OmegaOne :=
  propLogic21 _ _ _ fact1210 fact1170 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1220 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1219 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1221 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic65 _ _ fact1164 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1222 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic50 _ _ fact1216 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1223 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ («conditional_rule.open-extension-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1224 : CountablyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1225 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1226 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact1225 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1227 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1228 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic50 _ _ fact1227 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1229 : FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ fact1228 («conditional_rule.open-extension-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1230 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1231 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h2142 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2142
  have h2143 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2142
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2143
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2142
    let h_infinite := h2143
    exact (Infinite.not_finite))
theorem fact1232 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1233 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact1225 fact1232 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact1234 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic75 _ _ _ fact1233 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1235 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ fact1234 («conditional_rule.open-extension-locally-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1236 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact1233 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1237 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic77 _ _ _ fact1236 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1238 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ fact1237 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1239 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1240 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h2161 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2161
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2161
    exact (not_countable))
theorem fact1241 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 _ _ _ fact1225 fact1240 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact1242 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact1241 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact1243 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic53 _ _ fact1242 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact1244 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ fact1243 («conditional_rule.open-extension-separable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1245 : SeqCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ («conditional_rule.open-extension-sequentially-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1246 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact1225 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact1247 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1248 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic50 _ _ fact1247 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1249 : T0Space (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ fact1248 («conditional_rule.open-extension-t0» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1250 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1251 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1252 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1253 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic13 _ _ fact809 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1254 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1255 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ fact810 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1256 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic13 _ _ fact812 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1257 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1258 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ fact815 («conditional_rule.open-extension-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1259 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1260 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ fact817 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1261 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1262 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1263 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1262 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1264 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1265 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2203 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2202 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1264 h2203
    exact h2202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1266 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2207 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2206 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1264 h2207
    exact h2206
theorem fact1267 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1268 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1266 fact1267 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1269 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1268 fact1267 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1270 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1271 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1270 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1272 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1273 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1274 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1275 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1274 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1276 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1277 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1266 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1278 : Nonempty TopologyByExample.OpenLongRay := by
  have h2217 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2217
theorem fact1279 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2218 : Nonempty TopologyByExample.OpenLongRay := condition1278
  propLogic0 _ _ fact1277 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1280 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1281 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1280 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1282 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1283 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ _ fact1273 fact1282 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1284 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1285 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1284 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1286 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1285 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1287 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1280 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1288 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1265 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1289 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1272 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1290 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1289 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1291 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1262 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1292 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1283 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1293 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1277 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1294 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact1271 fact1275 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1295 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1294 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1296 : T25Space TopologyByExample.OpenLongRay :=
  propLogic21 _ _ _ fact1293 fact1268 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1297 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact1271 fact1281 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1298 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1299 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1300 : CompactSpace Unit :=
  propLogic66 _ _ _ fact1298 fact1299 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1301 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1300 fact643 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1302 : Subsingleton Unit := inferInstance
theorem fact1303 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact1302 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1304 : PerfectlyNormalSpace Unit :=
  propLogic4 _ _ fact1303 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1305 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact1304 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1306 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact587 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1307 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1306 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1308 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1305 fact1307 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1309 : Nonempty Unit := by
  have h2267 : Nonempty Unit := inferInstance
  exact h2267
theorem fact1310 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2268 : Nonempty Unit := condition1309
  have _h2269 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic16 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1311 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1312 : CountablyCompactSpace Unit :=
  propLogic4 _ _ fact1300 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1313 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1314 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1312 fact1313 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1315 : DiscreteTopology Unit :=
  propLogic0 _ _ fact1302 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1316 : ExtremallyDisconnected Unit :=
  propLogic4 _ _ fact1315 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1317 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact587 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1318 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1317 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1319 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1316 fact1318 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1320 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact1299 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1321 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact1320 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1322 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact652 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1323 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1321 fact1322 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1324 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1325 : T0Space Unit :=
  propLogic4 _ _ fact1324 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact1326 : TopologyByExample.HasClosedPoint Unit :=
  have _h2299 : Nonempty Unit := condition1309
  propLogic35 _ _ _ fact1300 fact1325 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1327 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic136 _ _ _ fact1326 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1328 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2303 : Nonempty Unit := condition1309
  have _h2304 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic16 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1329 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1311 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1330 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1331 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact1330 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1332 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1331 fact599 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1333 : LocallyPathConnectedSpace Unit :=
  propLogic4 _ _ fact1330 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1334 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1333 fact598 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1335 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic70 _ _ _ fact649 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1336 : T2Space Unit :=
  propLogic4 _ _ fact1330 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1337 : NormalSpace Unit :=
  propLogic35 _ _ _ fact1300 fact1336 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1338 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact587 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1339 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1338 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1340 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1337 fact1339 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1341 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2329 : Nonempty Unit := condition1309
  have _h2330 : Nonempty (WithTopology Bool ⊤) := condition578
  propLogic16 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1342 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1320 fact652 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1343 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1311 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1344 : SeqCompactSpace Unit :=
  propLogic4 _ _ fact1303 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1345 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic40 _ _ _ fact643 fact646 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1346 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1344 fact1345 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1347 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1311 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1348 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic70 _ _ _ fact621 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1349 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic70 _ _ _ fact623 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1350 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic70 _ _ _ fact648 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1351 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic70 _ _ _ fact663 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1352 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic70 _ _ _ fact665 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1353 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic70 _ _ _ fact667 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1354 : WeaklyLocallyCompactSpace Unit :=
  propLogic4 _ _ fact1300 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1355 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic135 _ _ _ fact1354 fact670 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1356 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact1357 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1356 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1358 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact1359 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1358 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1360 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1361 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic39 _ _ _ fact1357 fact1360 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1362 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1361 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1363 : Nonempty TopologyByExample.ConcentricCircles := by
  have h2371 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h2371
theorem fact1364 : ¬(CompletelyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2372 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic28 _ _ fact1362 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1365 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h2375 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h2375
theorem fact1366 : ¬(CompletelyRegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2376 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2377 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1360 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1367 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact1368 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1367 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1369 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact1370 : FirstCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic7 _ _ _ fact1368 fact1369 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1371 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact1372 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact1373 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact1372 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1374 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact1373 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1375 : LindelofSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic107 _ _ _ _ _ fact1371 fact1374 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1376 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1377 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2392 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2393 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1376 («conditional_rule.product-metrizable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1378 : ¬(NormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2396 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic28 _ _ fact1361 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1379 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1362 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1380 : ¬(PerfectlyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2401 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic28 _ _ fact1379 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1381 : ¬(RegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2404 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2405 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1359 («conditional_rule.product-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1382 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact1383 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact1382 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1384 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1385 : ¬(SecondCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2412 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  propLogic28 _ _ fact1384 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1386 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2415 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  propLogic28 _ _ fact1383 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1387 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1356 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1388 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact1389 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact1388 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1390 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact1389 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1391 : T0Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic7 _ _ _ fact1387 fact1390 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1392 : T1Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic7 _ _ _ fact1356 fact1389 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1393 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_coherentSpace
theorem fact1394 : ¬(TopologyByExample.KCSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1393 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1395 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1394 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1396 : ¬(T2Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2432 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2433 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1395 («conditional_rule.product-t2» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1397 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact1398 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact1397 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1399 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1398 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1400 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact1401 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact1402 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic11 _ _ _ fact1400 fact1401 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1403 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1402 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1404 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic10 _ _ _ fact1399 fact1403 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1405 : ¬(TotallyDisconnectedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2446 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2447 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1404 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1406 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1395 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1407 : ¬(TotallySeparatedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2452 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2453 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1406 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1408 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1395 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1409 : ¬(T25Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2458 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2459 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1408 («conditional_rule.product-urysohn» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1410 : ¬(ZeroDimensionalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2462 : Nonempty TopologyByExample.CircleTwoOrigins := condition1365
  have _h2463 : Nonempty TopologyByExample.ConcentricCircles := condition1363
  propLogic59 _ _ _ fact1402 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1411 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact1412 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h2470 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2470
  (by
    let X := ℝ
    let h_uncountable := h2470
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact1413 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic10 _ _ _ fact1411 fact1412 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1414 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact1413 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1415 : Nonempty (TopologyByExample.Fortissimo ℝ) := by
  have h2473 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  exact h2473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1416 : Nonempty (ℕ → Bool) := by
  have h2475 : Nonempty (ℕ → Bool) := inferInstance
  exact h2475
theorem fact1417 : ¬(CompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2474 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1415
  have _h2476 : Nonempty (ℕ → Bool) := condition1416
  propLogic59 _ _ _ fact1414 («conditional_rule.product-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1418 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact1419 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h2484 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2484
  (by
    let X := ℝ
    let h_uncountable := h2484
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact1420 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic10 _ _ _ fact1419 fact1412 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact1421 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1420 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1422 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic37 _ _ _ fact1418 fact1421 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1423 : ¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic137 _ _ _ _ _ _ _ _ _ fact1422 fact268 fact240 fact236 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1424 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic8 _ _ _ fact1418 fact1414 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1425 : ¬(CountablyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2492 : Nonempty (ℕ → Bool) := condition1416
  propLogic28 _ _ fact1424 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1426 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact1419 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1427 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact1428 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1427 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1429 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact1428 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1430 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo ℝ) :=
  propLogic6 _ _ _ fact1426 fact1411 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1431 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic10 _ _ _ fact1418 fact1413 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1432 : ¬(FrechetUrysohnSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic47 _ _ _ _ _ fact1426 fact1429 fact1430 fact1431 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1433 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact1432 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1434 : ¬(FirstCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2510 : Nonempty (ℕ → Bool) := condition1416
  propLogic28 _ _ fact1433 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1435 : LindelofSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic138 _ _ _ _ _ fact1418 fact225 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1436 : ¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2515 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1415
  have _h2516 : Nonempty (ℕ → Bool) := condition1416
  propLogic57 _ _ _ fact248 («conditional_rule.product-locally-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1437 : ¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2519 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1415
  have _h2520 : Nonempty (ℕ → Bool) := condition1416
  propLogic57 _ _ _ fact250 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1438 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1420 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1439 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic36 _ _ _ fact1418 fact1438 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1440 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2527 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1415
  have _h2528 : Nonempty (ℕ → Bool) := condition1416
  propLogic59 _ _ _ fact1439 («conditional_rule.product-metrizable» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1441 : ¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2531 : Nonempty (ℕ → Bool) := condition1416
  propLogic28 _ _ fact1422 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1442 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic36 _ _ _ fact1426 fact1413 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1443 : ¬(SecondCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2536 : Nonempty (ℕ → Bool) := condition1416
  propLogic28 _ _ fact1442 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1444 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2539 : Nonempty (ℕ → Bool) := condition1416
  propLogic28 _ _ fact1438 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1445 : ¬(SeqCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic3 _ _ fact1425 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))))
theorem fact1446 : ¬(SigmaCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2544 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1415
  have _h2545 : Nonempty (ℕ → Bool) := condition1416
  propLogic59 _ _ _ fact1413 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1447 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact1426 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1448 : T0Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic7 _ _ _ fact1447 fact265 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1449 : R0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1429 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1450 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic40 _ _ _ fact1449 fact1447 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1451 : T1Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic7 _ _ _ fact1450 fact268 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1452 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic21 _ _ _ fact1447 fact1429 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1453 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1452 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1454 : T2Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic7 _ _ _ fact1453 fact269 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1455 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic6 _ _ _ fact1427 fact1447 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1456 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1455 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1457 : TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic7 _ _ _ fact1456 fact272 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1458 : T25Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic7 _ _ _ fact1452 fact277 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1459 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2572 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1415
  have _h2573 : Nonempty (ℕ → Bool) := condition1416
  propLogic59 _ _ _ fact1431 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1460 : Nonempty TopologyByExample.LeftRay := by
  have h2576 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h2576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1461 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2578 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2578
theorem fact1462 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2577 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2579 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1014 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1463 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1464 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2582 : Nonempty TopologyByExample.LeftRay := condition1460
  propLogic28 _ _ fact1463 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1465 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2585 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2586 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1020 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1466 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1467 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1466 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1468 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1467 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1469 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1022 fact1468 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1470 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1027 fact1466 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1471 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2597 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic28 _ _ fact1012 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1472 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1466 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1473 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1034 fact1472 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1474 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2604 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2605 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1036 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1475 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2608 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic28 _ _ fact1038 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1476 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2611 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2612 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1019 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1477 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2615 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic28 _ _ fact1039 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1478 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1479 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1478 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1480 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1040 fact1479 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1481 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1482 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1483 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact1481 fact1482 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1484 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1023 fact1483 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1485 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1482 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1486 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1016 fact1485 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1487 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2630 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2631 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1017 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1488 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2634 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2635 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1035 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1489 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2638 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2639 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1042 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1490 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2642 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2643 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1043 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1491 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1492 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact1491 fact1467 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1493 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1044 fact1492 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1494 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2650 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2651 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1045 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1495 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2654 : Nonempty TopologyByExample.LeftRay := condition1460
  have _h2655 : Nonempty TopologyByExample.PosetTwoZeros := condition1461
  propLogic59 _ _ _ fact1047 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1496 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1497 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1498 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1496 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1499 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1498 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1500 : ¬(∀ s : Set TopologyByExample.RadialPlane, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic45 _ _ fact1497 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1501 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_frechetUrysohnSpace
theorem fact1502 : ¬(FirstCountableTopology TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1501 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1503 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1504 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1503 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1505 : ¬(LindelofSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact1500 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialPlane)))
theorem fact1506 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1507 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1506 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1508 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1507 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1509 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1510 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1509 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1511 : ¬(SecondCountableTopology TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact1502 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialPlane)))
theorem fact1512 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1513 : ¬(SigmaCompactSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact1505 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialPlane)))
theorem fact1514 : T25Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1504 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1515 : T2Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1514 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1516 : T1Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1515 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
theorem fact1517 : T0Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1516 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1518 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic37 _ _ _ fact1515 fact1510 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1519 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact1520 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1521 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1522 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h2690 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h2689 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact1521 h2690
    exact h2689
theorem fact1523 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact1519 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact1524 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1525 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact1526 : ¬(Subsingleton ℝ) :=
  have _h2695 : Nonempty ℝ := condition631
  propLogic3 _ _ fact1525 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact1527 : ¬(DiscreteTopology ℝ) :=
  propLogic36 _ _ _ fact634 fact1526 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1528 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1529 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact1520 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1530 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic4 _ _ fact1529 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1531 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic0 _ _ fact1530 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1532 : T2Space ℝ :=
  propLogic4 _ _ fact1524 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1533 : T1Space ℝ :=
  propLogic0 _ _ fact1532 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1534 : TopologyByExample.HasClosedPoint ℝ :=
  have _h2711 : Nonempty ℝ := condition631
  propLogic0 _ _ fact1533 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact1535 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1536 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact1535 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1537 : NormalSpace ℝ :=
  propLogic4 _ _ fact1522 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact1538 : PerfectlyNormalSpace ℝ :=
  propLogic4 _ _ fact1529 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact1539 : RegularSpace ℝ :=
  propLogic4 _ _ fact1523 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1540 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic4 _ _ fact641 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact1541 : T0Space ℝ :=
  propLogic0 _ _ fact1533 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1542 : T25Space ℝ :=
  propLogic4 _ _ fact1531 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1543 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact1544 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact1545 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic139 _ _ _ fact1543 fact1544 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact1546 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1547 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact1548 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1549 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1548 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1550 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1551 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1546 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1552 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact1553 : ¬(DiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1552 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1554 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1555 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1554 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1556 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic19 _ _ _ _ fact1546 fact1555 fact1545 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1557 : SigmaCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1546 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1558 : LindelofSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1557 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1559 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact1547 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1560 : ¬(LocallyConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic9 _ _ _ fact1548 fact1559 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1561 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1562 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1561 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1563 : ¬(LocallyPathConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ _ fact1562 fact1553 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1564 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic35 _ _ _ fact1546 fact1554 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1565 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1549 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1566 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic3 _ _ fact1550 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1567 : ¬(SecondCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1566 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1568 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1569 : T0Space TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1555 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1570 : TotallySeparatedSpace TopologyByExample.StoneCechRemainder :=
  propLogic6 _ _ _ fact1548 fact1569 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1571 : TotallyDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1570 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1572 : T25Space TopologyByExample.StoneCechRemainder :=
  propLogic21 _ _ _ fact1569 fact1565 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1573 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1546 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1574 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1014 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1575 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1576 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1575 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1577 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1020 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1578 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1579 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1578 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1580 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic60 _ _ _ fact1579 fact1024 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1581 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1579 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1582 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic60 _ _ _ fact1581 fact1025 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1583 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1584 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic60 _ _ _ fact1583 fact1029 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1585 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1012 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1586 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1587 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic60 _ _ _ fact1586 fact1034 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1588 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1589 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1588 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1590 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1575 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1591 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1590 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1592 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1591 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1593 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1594 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic35 _ _ _ fact1578 fact1593 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1595 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic60 _ _ _ fact1594 fact1037 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1596 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1590 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1597 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1019 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1598 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1599 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1598 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1600 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1599 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1601 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1598 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1602 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1583 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1603 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1602 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1604 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic21 _ _ _ fact1603 fact1579 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1605 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic60 _ _ _ fact1604 fact1023 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1606 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1013 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1607 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1593 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1608 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1607 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1609 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic60 _ _ _ fact1608 fact1016 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1610 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1017 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1611 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1035 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1612 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1045 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1613 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1014 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1614 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1613 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1615 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ _ fact1127 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1616 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1020 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1617 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1616 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1618 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1619 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1620 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic60 _ _ _ fact1024 fact1619 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1621 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1618 fact1620 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1622 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1618 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1623 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1624 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic60 _ _ _ fact1025 fact1623 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1625 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1622 fact1624 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1626 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ _ fact1108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1627 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1012 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1628 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1627 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1629 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1630 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic50 _ _ fact1629 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1631 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic60 _ _ _ fact1034 fact1630 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1632 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1124 fact1631 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1633 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2877 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2877
  (by
    let X := ℕ
    let h_infinite := h2877
    exact (inferInstance))
theorem fact1634 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2879 : Countable ℕ := inferInstance
  let : Countable ℕ := h2879
  have h2880 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2880
  (by
    let X := ℕ
    let h_countable := h2879
    let h_infinite := h2880
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1635 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact1633 fact1634 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1636 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic53 _ _ fact1635 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1637 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic57 _ _ _ fact1636 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1638 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1637 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1639 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ _ fact1129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1640 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic35 _ _ _ fact1093 fact1094 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1641 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1642 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic60 _ _ _ fact1037 fact1641 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1643 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1640 fact1642 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1644 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ _ fact1128 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1645 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1019 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1646 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1645 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1647 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1108 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact1648 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ _ fact1647 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1649 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1650 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1651 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic50 _ _ fact1650 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1652 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic60 _ _ _ fact1040 fact1651 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1653 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1649 fact1652 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1654 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic76 _ _ _ fact1150 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1655 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1013 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1656 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1655 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1657 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1658 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1657 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1659 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic50 _ _ fact1658 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1660 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic60 _ _ _ fact1016 fact1659 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1661 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1146 fact1660 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1662 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1017 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1663 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1662 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1664 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1035 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1665 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1664 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1666 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic59 _ _ _ fact1045 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1667 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1666 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1668 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1669 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic60 _ _ _ fact1046 fact1668 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1670 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1134 fact1669 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1671 : ¬(CompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic59 _ _ _ fact709 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1672 : ¬(CompletelyNormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic59 _ _ _ fact714 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1673 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1674 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1673 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1675 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1674 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1676 : CompletelyRegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic60 _ _ _ fact722 fact1675 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1677 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1678 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1677 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1679 : CountablyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic60 _ _ _ fact727 fact1678 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1680 : ¬(LindelofSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic59 _ _ _ fact738 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1681 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1673 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1682 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1681 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1683 : NormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic60 _ _ _ fact750 fact1682 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1684 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1675 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1685 : RegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic60 _ _ _ fact753 fact1684 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1686 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1687 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic40 _ _ _ fact1677 fact1686 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1688 : SeqCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic60 _ _ _ fact764 fact1687 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1689 : ¬(SigmaCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic59 _ _ _ fact766 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1690 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2982 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2982
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2982
    exact (not_subsingleton X))
theorem fact1691 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic10 _ _ _ fact1673 fact1690 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1692 : ¬(T0Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic57 _ _ _ fact1691 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1693 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact1691 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1694 : ¬(T1Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic57 _ _ _ fact1693 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1695 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1673 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1696 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic33 _ _ _ fact1686 fact1690 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1697 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic11 _ _ _ fact1695 fact1696 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1698 : ¬(T2Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic57 _ _ _ fact1697 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1699 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1673 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1700 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic2 _ _ _ fact1673 fact1690 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1701 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic10 _ _ _ fact1699 fact1700 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1702 : ¬(TotallyDisconnectedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic57 _ _ _ fact1701 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1703 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact1697 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1704 : ¬(TotallySeparatedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic57 _ _ _ fact1703 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1705 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact1697 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1706 : ¬(T25Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic57 _ _ _ fact1705 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1707 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1677 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1708 : WeaklyLocallyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic60 _ _ _ fact790 fact1707 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1709 : ZeroDimensionalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic60 _ _ _ fact791 fact1674 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1710 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1711 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1712 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic35 _ _ _ fact1710 fact1711 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1713 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1714 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1675 fact1713 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1715 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1710 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1716 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1678 fact1715 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1717 : NormalSpace (Ultrafilter ℕ) :=
  propLogic35 _ _ _ fact1710 fact1711 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1718 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1682 fact1717 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1719 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1710 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1720 : RegularSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ _ fact1711 fact1719 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1721 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1684 fact1720 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1722 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1723 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1722 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact1724 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1725 : TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1723 fact1724 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1726 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1727 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic72 _ _ _ fact1726 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1728 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic76 _ _ _ fact1691 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1729 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic76 _ _ _ fact1693 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1730 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic76 _ _ _ fact1697 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1731 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic76 _ _ _ fact1701 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1732 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic76 _ _ _ fact1703 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1733 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic76 _ _ _ fact1705 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1734 : WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1707 fact1719 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1735 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1736 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic40 _ _ _ fact1735 fact1711 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1737 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1736 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1738 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic44 _ _ _ _ fact1711 fact1737 fact1719 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1739 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1674 fact1738 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1740 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic20 _ _ fact39 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Appert)))
theorem fact1741 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic50 _ _ fact50 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1742 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic0 _ _ fact1741 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1743 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact46 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1744 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic14 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1745 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic0 _ _ fact1744 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1746 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic53 _ _ fact49 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1747 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic14 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1748 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic50 _ _ fact48 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1749 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic20 _ _ fact60 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Appert)))
theorem fact1750 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic86 _ _ _ fact41 fact51 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1751 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Appert)))
theorem fact1752 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic53 _ _ fact66 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1753 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic50 _ _ fact43 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1754 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact68 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Appert)))
theorem fact1755 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact32 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Appert)))
theorem fact1756 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Appert)))
theorem fact1757 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact69 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1758 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic81 _ _ fact39 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1759 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1085 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1760 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1087 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1761 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic82 _ _ fact1097 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1762 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ fact1104 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1763 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact1109 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1764 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic14 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1765 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact1118 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1766 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact1125 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1767 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact1126 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1768 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1130 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1769 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1086 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1770 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact1133 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1771 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact1136 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1772 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1140 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1773 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact1141 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1774 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact1142 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1775 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact1144 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1776 : T0Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic82 _ _ fact1147 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1777 : T1Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic82 _ _ fact1148 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1778 : T2Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact1149 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1779 : T25Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic82 _ _ fact1160 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1780 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic81 _ _ fact1085 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1781 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h3151 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h3151
theorem fact1782 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h3152 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1781
  propLogic16 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1783 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact1784 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact1785 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic10 _ _ _ fact1783 fact1784 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1786 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1785 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1787 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h3160 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h3160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1788 : Nonempty TopologyByExample.FortissimoSierpinski := by
  have h3162 : Nonempty TopologyByExample.FortissimoSierpinski := inferInstance
  exact h3162
theorem fact1789 : ¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3161 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  have _h3163 : Nonempty TopologyByExample.FortissimoSierpinski := condition1788
  propLogic72 _ _ _ fact1786 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1790 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1789 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1791 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact1792 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1791 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1793 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1794 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact1793 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1795 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact1796 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact1795 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1797 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact1798 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 _ _ fact1797 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1799 : ¬(CompletelyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic103 _ _ _ _ _ _ _ _ _ fact1792 fact1794 fact1796 fact1798 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1800 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1799 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1801 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1791 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1802 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1801 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1803 : ¬(CompletelyRegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3184 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  have _h3185 : Nonempty TopologyByExample.FortissimoSierpinski := condition1788
  propLogic72 _ _ _ fact1802 («conditional_rule.product-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1804 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic81 _ _ fact1803 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1805 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic14 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1806 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic0 _ _ fact1805 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))))
theorem fact1807 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact1808 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1807 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1809 : ¬(CountablyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3196 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  propLogic28 _ _ fact1808 («conditional_rule.product-countably-compact-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1810 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic53 _ _ fact1809 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1811 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact1812 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1811 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1813 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1812 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1814 : ¬(FirstCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3205 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  propLogic28 _ _ fact1813 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1815 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic53 _ _ fact1814 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1816 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1817 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact1818 : LindelofSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic105 _ _ _ _ _ fact1816 fact1817 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1819 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic50 _ _ fact1818 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1820 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3214 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  have _h3215 : Nonempty TopologyByExample.FortissimoSierpinski := condition1788
  propLogic76 _ _ _ fact1797 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1821 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1820 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1822 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact1797 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1823 : ¬(LocallyPathConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3222 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  have _h3223 : Nonempty TopologyByExample.FortissimoSierpinski := condition1788
  propLogic76 _ _ _ fact1822 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1824 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1823 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1825 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1826 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact1825 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1827 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact1828 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic4 _ _ fact1827 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1829 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic4 _ _ fact1828 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1830 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact1831 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic0 _ _ fact1830 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1832 : NormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic106 _ _ _ _ _ _ _ _ _ _ _ fact1816 fact1826 fact1795 fact1829 fact1831 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1833 : ParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic104 _ _ _ fact1816 fact1830 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1834 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic0 _ _ fact1833 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1835 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic86 _ _ _ fact1832 fact1834 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1836 : ¬(PerfectlyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3244 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  propLogic28 _ _ fact1792 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1837 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic53 _ _ fact1836 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1838 : ¬(RegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3249 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  have _h3250 : Nonempty TopologyByExample.FortissimoSierpinski := condition1788
  propLogic72 _ _ _ fact1801 («conditional_rule.product-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1839 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1838 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1840 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic4 _ _ fact1827 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1841 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic36 _ _ _ fact1840 fact1785 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1842 : ¬(SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3259 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  propLogic28 _ _ fact1841 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1843 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1842 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1844 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic10 _ _ _ fact1827 fact1784 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact1845 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1844 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1846 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3268 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  propLogic28 _ _ fact1845 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1847 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic53 _ _ fact1846 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1848 : ¬(SeqCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic3 _ _ fact1809 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1849 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic53 _ _ fact1848 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1850 : ¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3277 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1787
  have _h3278 : Nonempty TopologyByExample.FortissimoSierpinski := condition1788
  propLogic72 _ _ _ fact1785 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1851 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic53 _ _ fact1850 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1852 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic81 _ _ fact1789 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1853 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic57 _ _ _ fact1085 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1854 : ¬(CompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1853 («conditional_rule.uniform-cone-compact-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1855 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h3293 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3293
  (by
    let X := ℕ
    let h_infinite := h3293
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1856 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1855 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1857 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1634 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1858 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ _ fact1856 fact1857 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1859 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1858 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1860 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1859 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1861 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1860 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1862 : Countable (CofiniteTopology ℕ) :=
  have h3305 : Countable ℕ := inferInstance
  let : Countable ℕ := h3305
  (by
    let X := ℕ
    let h_countable := h3305
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1863 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1864 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h3309 : Countable ℕ := inferInstance
  let : Countable ℕ := h3309
  (by
    let X := ℕ
    let h_countable := h3309
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1865 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h3311 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3311
  (by
    let X := ℕ
    let h_infinite := h3311
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1866 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1867 : Nonempty (CofiniteTopology ℕ) := by
  have h3313 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3313
  have h3312 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3313
    exact (inferInstance))
  exact h3312
theorem fact1868 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h3314 : Nonempty (CofiniteTopology ℕ) := condition1867
  propLogic99 _ _ _ _ _ _ fact1863 fact1864 fact1657 fact1865 fact1866 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1869 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic33 _ _ _ fact1862 fact1868 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1870 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1869 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1871 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic81 _ _ fact1870 («conditional_rule.uniform-cone-completely-regular» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1872 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1863 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1873 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic60 _ _ _ fact1872 fact1104 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1874 : CountablyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic50 _ _ fact1873 («conditional_rule.uniform-cone-countably-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1875 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic57 _ _ _ fact1109 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1876 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic53 _ _ fact1875 («conditional_rule.uniform-cone-first-countable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1877 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic57 _ _ _ fact1118 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1878 : ¬(LindelofSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic53 _ _ fact1877 («conditional_rule.uniform-cone-lindelof» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1879 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic60 _ _ _ fact1629 fact1125 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1880 : LocallyConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact1879 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1881 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1635 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1882 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1881 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1883 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h3345 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3345
  (by
    let X := ℕ
    let h_infinite := h3345
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1884 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1883 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1885 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1884 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1886 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1885 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1887 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1858 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1888 : ¬(NormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1887 («conditional_rule.uniform-cone-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1889 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1859 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1890 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1889 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1891 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic53 _ _ fact1890 («conditional_rule.uniform-cone-perfectly-normal» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1892 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1883 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1893 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic33 _ _ _ fact1658 fact1892 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1894 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1893 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1895 : ¬(RegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1894 («conditional_rule.uniform-cone-regular-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1896 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic57 _ _ _ fact1140 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1897 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1896 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1898 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic57 _ _ _ fact1141 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1899 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic53 _ _ fact1898 («conditional_rule.uniform-cone-separable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1900 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic57 _ _ _ fact1142 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1901 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic53 _ _ fact1900 («conditional_rule.uniform-cone-sequentially-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1902 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic57 _ _ _ fact1144 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1903 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic53 _ _ fact1902 («conditional_rule.uniform-cone-sigma-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1904 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic60 _ _ _ fact1658 fact1147 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1905 : T0Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ fact1904 («conditional_rule.uniform-cone-t0» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1906 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic60 _ _ _ fact1657 fact1148 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1907 : T1Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ fact1906 («conditional_rule.uniform-cone-t1» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1908 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1883 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1909 : ¬(T2Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1908 («conditional_rule.uniform-cone-t2-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1910 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ _ fact1892 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1911 : ¬(T25Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic81 _ _ fact1910 («conditional_rule.uniform-cone-urysohn» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1912 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic81 _ _ fact1853 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1913 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic57 _ _ _ fact1048 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1914 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1913 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1915 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic59 _ _ _ fact1127 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1916 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1915 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1917 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1096 fact1054 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1918 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1917 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1919 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1618 fact1059 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1920 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic50 _ _ fact1919 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1921 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic59 _ _ _ fact1108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1922 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1921 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1923 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic57 _ _ _ fact1069 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1924 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1923 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1925 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1124 fact1072 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1926 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1925 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1927 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1123 fact1071 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1928 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic29 _ _ fact1927 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1929 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic59 _ _ _ fact1129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1930 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1929 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1931 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1640 fact1073 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1932 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1622 fact1060 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1933 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic86 _ _ _ fact1931 fact1932 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1934 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic59 _ _ _ fact1128 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1935 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1934 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1936 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1135 fact1053 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1937 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1936 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1938 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic59 _ _ _ fact1647 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1939 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1938 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1940 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic57 _ _ _ fact1074 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1941 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1940 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1942 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic59 _ _ _ fact1150 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1943 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1942 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1944 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic57 _ _ _ fact1076 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1945 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1944 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1946 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1146 fact1077 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1947 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1946 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1948 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1105 fact1065 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1949 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1948 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1950 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1094 fact1051 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1951 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1950 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1952 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic60 _ _ _ fact1159 fact1080 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1953 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1952 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1954 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic81 _ _ fact1913 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1955 : T1Space TopologyByExample.CountableBouquet := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1956 : Nonempty TopologyByExample.CountableBouquet := by
  have h3487 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h3487
theorem fact1957 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h3488 : Nonempty TopologyByExample.CountableBouquet := condition1956
  propLogic0 _ _ fact1955 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1958 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic112 _ _ _ _ _ fact204 fact1957 fact182 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1959 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1960 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1959 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1961 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic114 _ _ _ _ _ fact204 fact1957 fact185 fact1960 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1962 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1960 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1963 : R0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1955 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1964 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic7 _ _ _ fact1962 fact1963 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1965 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic114 _ _ _ _ _ fact204 fact1957 fact192 fact1964 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1966 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1967 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1966 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1968 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic114 _ _ _ _ _ fact204 fact1957 fact193 fact1967 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1969 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic112 _ _ _ _ _ fact204 fact1957 fact196 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1970 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1971 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic113 _ _ _ _ _ fact204 fact1957 fact1970 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1972 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1973 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1972 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1974 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic115 _ _ _ _ _ fact204 fact1957 fact195 fact1973 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1975 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1976 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1975 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1977 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic115 _ _ _ _ _ fact204 fact1957 fact209 fact1976 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1978 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic116 _ _ _ _ _ fact204 fact1957 fact210 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1979 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic115 _ _ _ _ _ fact204 fact1957 fact188 fact1962 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1980 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic116 _ _ _ _ _ fact204 fact1957 fact212 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1981 : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic115 _ _ _ _ _ fact204 fact1957 fact184 fact1959 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1982 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1964 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1983 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic115 _ _ _ _ _ fact204 fact1957 fact213 fact1982 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1984 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact1970 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1985 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic117 _ _ _ _ _ fact204 fact1957 fact1984 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1986 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1987 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic115 _ _ _ _ _ fact204 fact1957 fact214 fact1986 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1988 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic116 _ _ _ _ _ fact204 fact1957 fact215 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1989 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic116 _ _ _ _ _ fact204 fact1957 fact181 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1990 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic116 _ _ _ _ _ fact204 fact1957 fact221 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1991 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic14 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1992 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1993 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic88 _ _ _ _ _ fact1112 fact1991 fact1093 fact1992 («conditional_rule.wedge-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1994 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic140 _ _ _ _ _ fact1112 fact1991 fact1127 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1995 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3553 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition203
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1996 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic87 _ _ _ _ _ fact1112 fact1991 fact1995 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1997 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1998 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic88 _ _ _ _ _ fact1112 fact1991 fact1618 fact1997 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1999 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic140 _ _ _ _ _ fact1112 fact1991 fact1108 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2000 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact2001 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact2000 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact2002 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic14 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2003 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic90 _ _ _ _ _ fact1112 fact1991 fact2001 fact2002 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2004 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic50 _ _ fact209 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2005 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic90 _ _ _ _ _ fact1112 fact1991 fact1124 fact2004 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2006 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic53 _ _ fact210 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2007 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic89 _ _ _ _ _ fact1112 fact1991 fact2006 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2008 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic91 _ _ _ _ _ fact1112 fact1991 fact1129 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2009 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic14 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2010 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic90 _ _ _ _ _ fact1112 fact1991 fact1640 fact2009 («conditional_rule.wedge-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2011 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic91 _ _ _ _ _ fact1112 fact1991 fact1128 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2012 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3588 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition203
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2013 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic89 _ _ _ _ _ fact1112 fact1991 fact2012 («conditional_rule.wedge-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2014 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic91 _ _ _ _ _ fact1112 fact1991 fact1647 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2015 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic50 _ _ fact214 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2016 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic90 _ _ _ _ _ fact1112 fact1991 fact1649 fact2015 («conditional_rule.wedge-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2017 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic91 _ _ _ _ _ fact1112 fact1991 fact1150 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2018 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic14 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2019 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic90 _ _ _ _ _ fact1112 fact1991 fact2000 fact2018 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2020 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic50 _ _ fact217 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2021 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic90 _ _ _ _ _ fact1112 fact1991 fact1146 fact2020 («conditional_rule.wedge-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2022 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3609 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition203
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2023 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic89 _ _ _ _ _ fact1112 fact1991 fact2022 («conditional_rule.wedge-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2024 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3614 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition203
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2025 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic89 _ _ _ _ _ fact1112 fact1991 fact2024 («conditional_rule.wedge-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2026 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3619 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition203
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2027 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic89 _ _ _ _ _ fact1112 fact1991 fact2026 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2028 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic14 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2029 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic90 _ _ _ _ _ fact1112 fact1991 fact1134 fact2028 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
