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
import TopologyByExample.Operators.SmythPowerdomain
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntervalTwoPoints
import TopologyByExample.Spaces.KnasterKuratowskiFan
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
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtentEmbeddings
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
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointAttachment
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.UpperMetacompactness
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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(LindelofSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_lindelofSpace
theorem fact1 : ¬(SigmaCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact2 : ¬(CompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
theorem fact5 : ¬(NormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic2 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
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
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact17 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlexandroffPlank) :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact20 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact21 : T25Space TopologyByExample.AlexandroffPlank :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact22 : T2Space TopologyByExample.AlexandroffPlank :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact23 : T1Space TopologyByExample.AlexandroffPlank :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact24 : T0Space TopologyByExample.AlexandroffPlank :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact25 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact27 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact28 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact30 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact31 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact32 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact33 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact34 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact35 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact36 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact37 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic6 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact38 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact39 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact40 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact41 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact42 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact43 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact44 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact45 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact46 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact47 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact48 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact49 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact50 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact51 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact52 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact53 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact54 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact56 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact57 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact58 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact59 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact60 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact61 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact62 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact63 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact64 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ _ fact35 fact60 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact65 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact66 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h91 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h91
  have h92 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h91
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h92
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h91
    let h_infinite := h92
    exact (Infinite.not_finite))
theorem fact67 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact68 : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact67 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact69 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact70 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact69 («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact71 : PerfectlyNormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact72 : CompletelyNormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact73 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact74 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact75 : CompletelyRegularSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact74 («conditional_rule.countable-power-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact76 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact77 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact65 fact76 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact78 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact77 («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact79 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact80 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact79 fact67 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact81 : ¬(CountablyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact80 («conditional_rule.countable-power-countably-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact82 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact83 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact82 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact84 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h129 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h129
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h129
    exact (not_countable))
theorem fact85 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic12 _ _ _ fact65 fact84 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact86 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact87 : ¬(LindelofSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact86 («conditional_rule.countable-power-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact88 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact77 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact89 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact90 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact89 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact91 : ParacompactSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact92 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact93 : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact92 («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact94 : NormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic15 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact95 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact89 («conditional_rule.countable-power-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact96 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact97 : RegularSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact96 («conditional_rule.countable-power-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact98 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact99 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ fact98 fact84 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact100 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact99 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact101 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic10 _ _ _ fact65 fact84 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact102 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact103 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact102 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact104 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact69 fact67 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact105 : ¬(SeqCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact104 («conditional_rule.countable-power-sequentially-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact106 : ¬(SigmaCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ fact67 («conditional_rule.countable-power-sigma-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact107 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact108 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact109 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact108 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact110 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact111 : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact110 («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact112 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact73 fact108 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact113 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact114 : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact113 («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact115 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact112 («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact116 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact108 fact96 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact117 : T25Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact116 («conditional_rule.countable-power-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact118 : ¬(WeaklyLocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ fact67 («conditional_rule.countable-power-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact119 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact120 : ¬(Finite ℕ) :=
  have h199 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h199
  (by
    let X := ℕ
    let h_infinite := h199
    exact (Infinite.not_finite))
theorem fact121 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact122 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact121 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact123 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact124 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact125 : CompletelyRegularSpace (ℕ → ℕ) :=
  propLogic9 _ _ fact124 («conditional_rule.countable-power-completely-regular» (X := (ℕ)))
theorem fact126 : ¬(Subsingleton ℕ) :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact127 : ¬(PreconnectedSpace ℕ) :=
  propLogic7 _ _ _ fact119 fact126 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact128 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact127 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact129 : Countable ℕ :=
  have h218 : Countable ℕ := inferInstance
  let : Countable ℕ := h218
  (by
    let X := ℕ
    let h_countable := h218
    exact (inferInstance))
theorem fact130 : LindelofSpace ℕ :=
  propLogic3 _ _ fact129 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact131 : ¬(CountablyCompactSpace ℕ) :=
  propLogic12 _ _ _ fact130 fact121 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact132 : ¬(CountablyCompactSpace (ℕ → ℕ)) :=
  propLogic11 _ _ fact131 («conditional_rule.countable-power-countably-compact» (X := (ℕ)))
theorem fact133 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic20 _ _ fact126 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact134 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact135 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact136 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact137 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic9 _ _ fact136 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
theorem fact138 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact139 : T2Space ℕ :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact140 : T1Space ℕ :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition141 : Nonempty ℕ := by
  have h239 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h239
  have h238 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h239
    exact (inferInstance))
  exact h238
theorem fact142 : TopologyByExample.HasClosedPoint ℕ :=
  have _h240 : Nonempty ℕ := condition141
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
theorem fact143 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic21 _ _ fact142 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
theorem fact144 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic9 _ _ fact135 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact145 : LindelofSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact146 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic13 _ _ _ fact127 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact147 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact148 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact147 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
theorem fact149 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic9 _ _ fact138 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact150 : ParacompactSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℕ)))
theorem fact151 : T2Space (ℕ → ℕ) :=
  propLogic9 _ _ fact139 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact152 : NormalSpace (ℕ → ℕ) :=
  propLogic15 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℕ)))
theorem fact153 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact147 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact154 : RegularSpace ℕ :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact155 : RegularSpace (ℕ → ℕ) :=
  propLogic9 _ _ fact154 («conditional_rule.countable-power-regular» (X := (ℕ)))
theorem fact156 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact129 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact157 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic9 _ _ fact156 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact158 : ¬(SeqCompactSpace ℕ) :=
  propLogic5 _ _ _ fact138 fact121 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact159 : ¬(SeqCompactSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact158 («conditional_rule.countable-power-sequentially-compact» (X := (ℕ)))
theorem fact160 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic17 _ _ fact121 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact161 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact162 : T0Space ℕ :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact163 : T0Space (ℕ → ℕ) :=
  propLogic9 _ _ fact162 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact164 : T1Space (ℕ → ℕ) :=
  propLogic9 _ _ fact140 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact165 : TotallySeparatedSpace ℕ :=
  propLogic18 _ _ _ fact123 fact162 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact166 : TotallyDisconnectedSpace ℕ :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact167 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic9 _ _ fact166 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact168 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic9 _ _ fact165 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact169 : T25Space ℕ :=
  propLogic19 _ _ _ fact162 fact154 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact170 : T25Space (ℕ → ℕ) :=
  propLogic9 _ _ fact169 («conditional_rule.countable-power-urysohn» (X := (ℕ)))
theorem fact171 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic17 _ _ fact121 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact172 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic9 _ _ fact123 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact173 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.BingExampleG.closed_discrete_continuum
theorem fact174 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
theorem fact175 : ¬(CompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact176 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact177 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact178 : CompletelyRegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact179 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_perfectlyNormalSpace
theorem fact180 : ¬(IndiscreteTopology TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact181 : ¬(PreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic22 _ _ _ fact177 fact180 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact182 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BingExampleG.not_countableChainCondition
theorem fact183 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic23 _ _ fact173 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact184 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic0 _ _ fact183 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact185 : ¬(CountablyCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact186 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact187 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_firstCountableTopology
theorem fact188 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_metacompactSpace
theorem fact189 : ¬(ParacompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact190 : ¬(LindelofSpace TopologyByExample.BingExampleG.Space) :=
  propLogic24 _ _ _ fact186 fact189 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact191 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic22 _ _ _ fact177 fact179 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact192 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact193 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact194 : NormalSpace TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact195 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact196 : RegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact197 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact198 : ¬(SecondCountableTopology TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact199 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact200 : ¬(SeqCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact201 : ¬(SigmaCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact202 : T0Space TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact203 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space :=
  propLogic18 _ _ _ fact177 fact202 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact204 : T2Space TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact205 : T1Space TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact206 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact207 : T25Space TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact208 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic8 _ _ fact33 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact209 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic25 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact210 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic8 _ _ fact50 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact211 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic26 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition212 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h361 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h361
theorem fact213 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h362 : Nonempty TopologyByExample.AttachedDispersionFan := condition212
  propLogic27 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact214 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact215 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact216 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact217 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic8 _ _ fact42 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact218 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic9 _ _ fact46 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact219 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact220 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic9 _ _ fact51 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact221 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic25 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact222 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact223 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h383 : Nonempty TopologyByExample.AttachedDispersionFan := condition212
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact224 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact225 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact226 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic8 _ _ fact61 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact227 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic6 _ _ _ fact225 fact226 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact228 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h393 : Nonempty TopologyByExample.AttachedDispersionFan := condition212
  propLogic27 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact229 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic8 _ _ fact58 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact230 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic8 _ _ fact32 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact231 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic9 _ _ fact35 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact232 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h402 : Nonempty TopologyByExample.AttachedDispersionFan := condition212
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact233 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h405 : Nonempty TopologyByExample.AttachedDispersionFan := condition212
  propLogic27 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact234 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h408 : Nonempty TopologyByExample.AttachedDispersionFan := condition212
  propLogic27 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact235 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact236 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic8 _ _ fact63 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact237 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h415 : Nonempty TopologyByExample.AttachedDispersionFan := condition212
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h419 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h420 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h419
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h420
  have h418 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h419
    let h_nonempty := h420
    exact (inferInstance))
  exact h418
theorem fact239 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h421 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact240 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h425 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h425
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact241 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact240 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact242 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact243 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact242 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact244 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact245 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h434 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact246 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact247 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact248 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact249 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact240 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact250 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact249 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact251 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact252 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact253 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact252 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact254 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact255 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h453 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic28 _ _ _ fact240 fact254 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact256 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact257 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact240 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact258 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact259 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact258 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact260 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact261 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact262 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h468 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact263 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact264 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact265 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact264 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact266 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact265 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact267 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h478 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact268 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h483 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h483
  have h484 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h483
    let h_countable_bounded := h484
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact269 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact270 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic8 _ _ fact269 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact271 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact272 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic28 _ _ _ fact240 fact264 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact273 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact272 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact274 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact257 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact275 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact254 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact276 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h498 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact277 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h501 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact278 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h504 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact279 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact280 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact240 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact281 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact280 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact282 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h513 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition238
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact283 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact284 : Finite Bool :=
  have h518 : Finite Bool := inferInstance
  let : Finite Bool := h518
  (by
    let X := Bool
    let h_finite := h518
    exact (inferInstance))
theorem fact285 : CompactSpace Bool :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact286 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact283 fact285 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact287 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact288 : RegularSpace unitInterval :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact289 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact290 : CompletelyRegularSpace unitInterval :=
  propLogic15 _ _ _ fact288 fact289 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact291 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact292 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact293 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact294 : CompletelyRegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact290 fact293 («conditional_rule.sum-completely-regular» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition295 : Nonempty unitInterval := by
  have h535 : Nonempty unitInterval := inferInstance
  exact h535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition296 : Nonempty Bool := by
  have h538 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h538
  have h537 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h538
    exact (inferInstance))
  exact h537
theorem fact297 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h536 : Nonempty unitInterval := condition295
  have _h539 : Nonempty Bool := condition296
  propLogic27 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact298 : CountablyCompactSpace unitInterval :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact299 : CountablyCompactSpace Bool :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact300 : CountablyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact298 fact299 («conditional_rule.sum-countably-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact301 : FirstCountableTopology unitInterval :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact302 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact303 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact302 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact304 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact303 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact305 : FirstCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact301 fact304 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact306 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact307 : T0Space Bool :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact308 : TopologyByExample.HasClosedPoint Bool :=
  have _h561 : Nonempty Bool := condition296
  propLogic28 _ _ _ fact285 fact307 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact309 : TopologyByExample.HasClosedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic30 _ _ _ fact308 («conditional_rule.sum-has-closed-point» (X := (unitInterval)) (Y := (Bool)))
theorem fact310 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact311 : SecondCountableTopology unitInterval :=
  propLogic3 _ _ fact310 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact312 : LindelofSpace unitInterval :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (unitInterval)))
theorem fact313 : LindelofSpace Bool :=
  propLogic4 _ _ fact303 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact314 : LindelofSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact312 fact313 («conditional_rule.sum-lindelof» (X := (unitInterval)) (Y := (Bool)))
theorem fact315 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact316 : LocallyConnectedSpace unitInterval :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact317 : LocallyConnectedSpace Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact318 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact316 fact317 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact319 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact320 : LocallyPathConnectedSpace unitInterval :=
  propLogic3 _ _ fact319 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact321 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact322 : LocallyPathConnectedSpace Bool :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact323 : LocallyPathConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact320 fact322 («conditional_rule.sum-locally-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact324 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact325 : TopologicalSpace.MetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact287 fact324 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (Bool)))
theorem fact326 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact327 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h593 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h592 : CompletelyNormalSpace unitInterval := propLogic4 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact326 h593
    exact h592
theorem fact328 : NormalSpace unitInterval :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact329 : TopologyByExample.FullyT4Space Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact330 : NormalSpace Bool :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact331 : NormalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact328 fact330 («conditional_rule.sum-normal» (X := (unitInterval)) (Y := (Bool)))
theorem fact332 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h601 : Nonempty unitInterval := condition295
  have _h602 : Nonempty Bool := condition296
  propLogic27 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact333 : RegularSpace Bool :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact334 : RegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact288 fact333 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (Bool)))
theorem fact335 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact311 fact303 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact336 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact337 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic31 _ _ fact336 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact338 : TopologicalSpace.SeparableSpace Bool :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact339 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact337 fact338 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact340 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h618 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h617 : SeqCompactSpace unitInterval := propLogic19 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact326 fact298 h618
    exact h617
theorem fact341 : SeqCompactSpace Bool :=
  propLogic32 _ _ _ fact285 fact306 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact342 : SeqCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact340 fact341 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact343 : SigmaCompactSpace unitInterval :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact344 : SigmaCompactSpace Bool :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact345 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact343 fact344 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact346 : T2Space unitInterval :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact347 : T1Space unitInterval :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact348 : T0Space unitInterval :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact349 : T0Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact348 fact307 («conditional_rule.sum-t0» (X := (unitInterval)) (Y := (Bool)))
theorem fact350 : T2Space Bool :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact351 : T1Space Bool :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact352 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact347 fact351 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
theorem fact353 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact346 fact350 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
theorem fact354 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact355 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact356 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic33 _ _ _ fact355 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
theorem fact357 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact358 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic33 _ _ _ fact357 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
theorem fact359 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact360 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact361 : T25Space unitInterval :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact362 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact363 : ¬(Subsingleton Bool) :=
  have h665 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h665
  (by
    let X := Bool
    let h_nontrivial := h665
    exact (not_subsingleton X))
theorem fact364 : ¬(PreconnectedSpace Bool) :=
  propLogic7 _ _ _ fact291 fact363 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact365 : TotallySeparatedSpace Bool :=
  propLogic34 _ _ _ fact362 fact364 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact366 : T25Space Bool :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact367 : T25Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact361 fact366 («conditional_rule.sum-urysohn» (X := (unitInterval)) (Y := (Bool)))
theorem fact368 : WeaklyLocallyCompactSpace Bool :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact369 : WeaklyLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic29 _ _ _ fact289 fact368 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact370 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic2 _ _ _ fact348 fact357 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact371 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic33 _ _ _ fact370 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
theorem fact372 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact373 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h680 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h680
  (by
    let X := ℝ
    let h_uncountable := h680
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact374 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact375 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact376 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic35 _ _ _ fact372 fact375 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact377 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h689 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h689
  (by
    let X := ℝ
    let h_uncountable := h689
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact378 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact379 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition380 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h695 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h695
  have h694 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h695
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h694
theorem fact381 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h696 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition380
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact382 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact381 fact376 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact383 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact378 fact382 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact384 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact383 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact385 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact386 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact387 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ _ fact378 fact386 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact388 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ _ fact385 fact387 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact389 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact390 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h713 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h713
  (by
    let X := ℝ
    let h_uncountable := h713
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact391 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact392 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact393 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact392 fact376 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact394 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ _ fact377 fact393 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact395 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact396 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic28 _ _ _ fact372 fact379 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact397 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact396 fact395 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact398 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact399 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact400 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact401 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact400 fact395 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact402 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic24 _ _ _ fact392 fact390 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact403 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic26 _ _ _ fact400 fact386 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact404 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact405 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact406 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact407 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact408 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ _ fact385 fact407 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact409 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact410 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic36 _ _ _ fact372 fact391 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact411 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ _ fact399 fact395 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact412 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact413 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic37 _ _ _ _ fact372 fact379 fact395 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact414 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ fact385 fact412 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact415 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact416 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact417 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact418 : R0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact417 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact419 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact420 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact421 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact422 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic10 _ _ _ fact418 fact421 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact423 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact422 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact424 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact425 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic32 _ _ _ fact424 fact417 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact426 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact427 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact428 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic22 _ _ _ fact425 fact427 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact429 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact430 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact429 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact431 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact432 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic16 _ _ _ fact430 fact416 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact433 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic10 _ _ _ fact425 fact427 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact434 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact435 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact436 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact437 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact423 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact438 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact439 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact440 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact441 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact417 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact442 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact443 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic10 _ _ _ fact442 fact420 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact444 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact445 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact446 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact447 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h805 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h805
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact448 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h807 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h808 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h807
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h808
  have h809 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h807
    let h_uncountable := h808
    exact (inferInstance))
  let : Infinite ℝ := h809
  (by
    let X := ℝ
    let h_continuum := h807
    let h_uncountable := h808
    let h_infinite := h809
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact449 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact450 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h815 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h816 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h815
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h816
  have h817 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h815
    let h_uncountable := h816
    exact (inferInstance))
  let : Infinite ℝ := h817
  (by
    let X := ℝ
    let h_continuum := h815
    let h_uncountable := h816
    let h_infinite := h817
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact451 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact450 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact452 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact453 : R0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact454 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h826 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h827 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h826
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h827
  (by
    let X := ℝ
    let h_continuum := h826
    let h_uncountable := h827
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact455 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact454 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact456 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact457 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic16 _ _ _ fact453 fact456 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact458 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact451 fact457 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact459 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact460 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact461 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h839 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h840 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h839
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h840
  have h841 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h839
    let h_uncountable := h840
    exact (inferInstance))
  let : Infinite ℝ := h841
  (by
    let X := ℝ
    let h_continuum := h839
    let h_uncountable := h840
    let h_infinite := h841
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact462 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact461 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact463 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact460 fact462 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact464 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact465 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h846 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h847 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h846
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h847
  have h848 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h846
    let h_uncountable := h847
    exact (inferInstance))
  let : Infinite ℝ := h848
  (by
    let X := ℝ
    let h_continuum := h846
    let h_uncountable := h847
    let h_infinite := h848
    exact (inferInstance))
theorem fact466 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition467 : Nonempty (CofiniteTopology ℝ) := by
  have h853 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h854 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h853
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h854
  have h855 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h853
    let h_uncountable := h854
    exact (inferInstance))
  let : Infinite ℝ := h855
  have h852 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h853
    let h_uncountable := h854
    let h_infinite := h855
    exact (inferInstance))
  exact h852
theorem fact468 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h856 : Nonempty (CofiniteTopology ℝ) := condition467
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact469 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact470 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact469 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact471 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h863 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h863
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact472 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact473 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact471 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact474 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact461 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact475 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact447 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact476 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic36 _ _ _ fact466 fact454 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact477 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact478 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact479 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact448 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact480 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic36 _ _ _ fact465 fact479 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact481 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact461 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact482 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact483 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ _ fact460 fact481 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact484 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact485 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
theorem fact486 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact487 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic28 _ _ _ fact484 fact486 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact488 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact487 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact489 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
theorem fact490 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact491 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact492 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
theorem fact493 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact494 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact495 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact486 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition496 : Nonempty TopologyByExample.ConcentricCircles := by
  have h898 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h898
theorem fact497 : TopologyByExample.HasClosedPoint TopologyByExample.ConcentricCircles :=
  have _h899 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConcentricCircles)))
theorem fact498 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact499 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact500 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact501 : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
theorem fact502 : ¬(LocallyPathConnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact501 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact503 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic36 _ _ _ fact484 fact492 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)))
theorem fact504 : NormalSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConcentricCircles)))
theorem fact505 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact506 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ _ fact500 fact498 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact507 : WeaklyLocallyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact508 : RegularSpace TopologyByExample.ConcentricCircles :=
  propLogic15 _ _ _ fact486 fact507 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact509 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact510 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact511 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)))
theorem fact512 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic19 _ _ _ fact511 fact491 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact513 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact514 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
theorem fact515 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact514 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact516 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact517 : T25Space TopologyByExample.ConcentricCircles :=
  propLogic19 _ _ _ fact513 fact508 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact518 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 _ _ _ fact513 fact516 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition519 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h943 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h943
  have h942 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h943
    exact (inferInstance))
  exact h942
theorem fact520 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h941 : Nonempty ℕ := condition141
  have _h944 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic38 _ _ _ fact121 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact521 : ¬(CompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact520 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact522 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact523 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact522 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact524 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact525 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact524 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact526 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic39 _ _ _ fact154 fact525 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact527 : RegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic9 _ _ fact526 («conditional_rule.countable-power-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact528 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact529 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic39 _ _ _ fact135 fact528 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact530 : SecondCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic9 _ _ fact529 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact531 : HereditarilyLindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact532 : PerfectlyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic18 _ _ _ fact527 fact531 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact533 : CompletelyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact532 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact534 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic39 _ _ _ fact124 fact524 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact535 : CompletelyRegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic9 _ _ fact534 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact536 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h975 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic40 _ _ fact131 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact537 : ¬(CountablyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic11 _ _ fact536 («conditional_rule.countable-power-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact538 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact539 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic39 _ _ _ fact136 fact538 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact540 : FirstCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic9 _ _ fact539 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact541 : LindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact542 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h988 : Nonempty ℕ := condition141
  have _h989 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic38 _ _ _ fact127 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact543 : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic13 _ _ _ fact542 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact544 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h994 : Nonempty ℕ := condition141
  have _h995 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic38 _ _ _ fact147 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact545 : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic14 _ _ _ fact544 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact546 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact522 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact547 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1005 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1005
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1005
    exact (not_subsingleton X))
theorem fact548 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic36 _ _ _ fact546 fact547 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact549 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact548 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact550 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1008 : Nonempty ℕ := condition141
  have _h1009 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic41 _ _ _ fact549 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact551 : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact550 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact552 : NormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic18 _ _ _ fact527 fact541 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact553 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact528 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact554 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic39 _ _ _ fact156 fact553 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact555 : TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic9 _ _ fact554 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact556 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact557 : ¬(SeqCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact556 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact558 : ¬(SigmaCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic17 _ _ fact520 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact559 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic36 _ _ _ fact522 fact547 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact560 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1030 : Nonempty ℕ := condition141
  have _h1031 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic41 _ _ _ fact559 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact561 : ¬(T0Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact560 («conditional_rule.countable-power-t0» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact562 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact563 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1038 : Nonempty ℕ := condition141
  have _h1039 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic41 _ _ _ fact562 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact564 : ¬(T1Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact563 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact565 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1044 : Nonempty ℕ := condition141
  have _h1045 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic41 _ _ _ fact548 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact566 : ¬(T2Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact565 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact567 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact522 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact568 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact522 fact547 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact569 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic36 _ _ _ fact567 fact568 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact570 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1056 : Nonempty ℕ := condition141
  have _h1057 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic41 _ _ _ fact569 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact571 : ¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact570 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact572 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact573 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1064 : Nonempty ℕ := condition141
  have _h1065 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic41 _ _ _ fact572 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact574 : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact573 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact575 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact576 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1072 : Nonempty ℕ := condition141
  have _h1073 : Nonempty (WithTopology (ℝ) ⊤) := condition519
  propLogic41 _ _ _ fact575 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact577 : ¬(T25Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic8 _ _ fact576 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact578 : ¬(WeaklyLocallyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic17 _ _ fact520 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact579 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic39 _ _ _ fact123 fact523 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact580 : ZeroDimensionalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic9 _ _ fact579 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact581 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic0 _ _ fact85 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact582 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact583 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact584 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact585 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact586 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact587 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact581 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact588 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact589 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact590 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact591 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact592 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact591 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact593 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact594 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic42 _ _ _ fact593 fact590 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact595 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact594 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact596 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact597 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact598 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact597 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact599 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact600 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact599 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact601 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic23 _ _ fact590 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact602 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact603 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact604 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact605 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact604 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact606 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact607 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition608 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h1117 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h1117
theorem fact609 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1118 : Nonempty TopologyByExample.EverywhereDoubledLine := condition608
  propLogic4 _ _ fact607 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact610 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact611 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic10 _ _ _ fact610 fact589 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact612 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact601 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact613 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact614 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact615 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact614 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact616 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic16 _ _ _ fact599 fact589 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact617 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact616 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact618 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact605 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact619 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact620 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact603 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact621 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact622 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact589 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact623 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact607 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact624 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic36 _ _ _ fact600 fact622 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact625 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact616 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact626 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact616 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact627 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact613 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact628 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic36 _ _ _ fact600 fact611 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact629 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact630 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1156 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1156
  have h1157 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1156
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1157
  have h1158 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1156
    let h_nontrivial := h1157
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1158
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1156
    let h_nontrivial := h1157
    let h_nonempty := h1158
    exact (inferInstance))
theorem fact631 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact632 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact633 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact634 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact635 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact636 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic26 _ _ _ fact633 fact635 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact637 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1168 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1168
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1168
    exact (not_countable))
theorem fact638 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ _ fact630 fact637 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact639 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact640 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact641 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ fact630 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact642 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact629 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact643 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact640 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition644 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1180 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1180
theorem fact645 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1181 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition644
  propLogic28 _ _ _ fact631 fact643 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact646 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact647 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact646 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact648 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact629 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact649 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact648 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact650 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact630 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact651 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic43 _ _ _ _ _ fact631 fact650 fact642 fact637 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact652 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact651 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact653 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact654 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact632 fact635 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact655 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact654 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact656 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact657 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact656 fact636 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact658 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact650 fact637 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact659 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact638 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact660 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic28 _ _ _ fact631 fact632 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact661 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic36 _ _ _ fact629 fact641 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact662 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact661 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact663 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact651 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact664 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact651 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact665 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact636 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact666 : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.arcConnectedSpace
theorem fact667 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) := TopologyByExample.FiniteSupportSequences.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition668 : Nonempty TopologyByExample.FiniteSupportSequences := by
  have h1224 : Nonempty TopologyByExample.FiniteSupportSequences := inferInstance
  exact h1224
theorem fact669 : ¬(BaireSpace TopologyByExample.FiniteSupportSequences) :=
  have _h1225 : Nonempty TopologyByExample.FiniteSupportSequences := condition668
  propLogic1 _ _ fact667 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact670 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.metrizableSpace
theorem fact671 : RegularSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact670 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact672 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic10 _ _ _ fact671 fact669 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact673 : ¬(CompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact674 : PerfectlyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact670 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact675 : CompletelyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact674 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact676 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact666 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact677 : PreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact678 : FirstCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact670 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact679 : T2Space TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact670 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact680 : T1Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact679 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact681 : TopologyByExample.HasClosedPoint TopologyByExample.FiniteSupportSequences :=
  have _h1248 : Nonempty TopologyByExample.FiniteSupportSequences := condition668
  propLogic4 _ _ fact680 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact682 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact667 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact683 : SigmaCompactSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
theorem fact684 : LindelofSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact683 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact685 : ParacompactSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact670 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact686 : NormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic15 _ _ _ fact685 fact679 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact687 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportSequences :=
  propLogic19 _ _ _ fact670 fact684 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact688 : SecondCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic28 _ _ _ fact670 fact687 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact689 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact690 : ¬(Subsingleton TopologyByExample.FiniteSupportSequences) :=
  have _h1265 : Nonempty TopologyByExample.FiniteSupportSequences := condition668
  propLogic0 _ _ fact682 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact691 : T0Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact680 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact692 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic36 _ _ _ fact677 fact690 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact693 : ¬(TotallySeparatedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact692 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact694 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ _ fact671 fact669 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact695 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic2 _ _ _ fact691 fact693 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact696 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h1278 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h1278
  (by
    let X := ℝ
    let h_uncountable := h1278
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact697 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact698 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h1283 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h1283
  (by
    let X := ℝ
    let h_uncountable := h1283
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact699 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic36 _ _ _ fact697 fact698 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact700 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact701 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact702 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ _ fact696 fact698 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact703 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact704 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic24 _ _ _ fact701 fact703 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact705 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact706 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact707 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact706 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact708 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic12 _ _ _ fact701 fact700 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact709 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic3 _ _ fact707 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact710 : R0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact709 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact711 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic3 _ _ fact696 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact712 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic3 _ _ fact711 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact713 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic32 _ _ _ fact710 fact712 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact714 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic44 _ _ _ _ fact713 fact696 fact705 (fun _ _ _ ↦ «conditional_rule.t1-first-countable-almost-discrete-implies-completely-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact715 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact716 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic5 _ _ _ fact701 fact715 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact717 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic24 _ _ _ fact711 fact699 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact718 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic19 _ _ _ fact712 fact709 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact719 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact718 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact720 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic18 _ _ _ fact706 fact712 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact721 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact722 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic36 _ _ _ fact701 fact699 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact723 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
theorem fact724 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact723 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact725 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact724 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact726 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact727 : ¬(NormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ _ fact726 fact723 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact728 : ¬(CompletelyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact729 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact730 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact731 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact732 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic15 _ _ _ fact729 fact731 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact733 : CompletelyRegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic15 _ _ _ fact732 fact731 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact734 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact735 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
theorem fact736 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact729 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition737 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1345 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1345
theorem fact738 : TopologyByExample.HasClosedPoint TopologyByExample.GillmanJerisonLambda :=
  have _h1346 : Nonempty TopologyByExample.GillmanJerisonLambda := condition737
  propLogic4 _ _ fact736 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact739 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
theorem fact740 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact739 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact741 : ¬(LindelofSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic26 _ _ _ fact732 fact727 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact742 : ¬(LocallyConnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
theorem fact743 : ¬(LocallyPathConnectedSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact742 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact744 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact735 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact745 : ¬(PerfectlyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact723 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact746 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact735 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact747 : TopologicalSpace.SeparableSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact748 : ¬(SeqCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact749 : ¬(SigmaCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact741 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact750 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact736 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact751 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
theorem fact752 : ¬(TotallyDisconnectedSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact751 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact753 : ¬(TotallySeparatedSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact752 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact754 : T25Space TopologyByExample.GillmanJerisonLambda :=
  propLogic19 _ _ _ fact750 fact732 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact755 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic36 _ _ _ fact734 fact740 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact756 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact757 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact758 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact759 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact760 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact761 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact760 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact762 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact759 fact761 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact763 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact756 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact764 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact763 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact765 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact766 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact767 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact768 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact769 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact770 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact769 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact771 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact772 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact771 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition773 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1395 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1395
theorem fact774 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1396 : Nonempty (Set.Ico (0 : ℝ) 1) := condition773
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact775 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact757 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact776 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact777 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact765 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact778 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact776 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact779 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact766 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact780 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact779 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact781 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact760 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact782 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact783 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1413 : Nonempty (Set.Ico (0 : ℝ) 1) := condition773
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact784 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact785 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ _ fact763 fact783 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact786 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact785 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact787 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact788 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact770 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact789 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic36 _ _ _ fact764 fact775 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact790 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact791 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact792 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic45 _ _ _ fact790 fact791 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact793 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact794 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact795 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact796 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact795 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact797 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic45 _ _ _ fact790 fact796 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition798 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1443 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1443
theorem fact799 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1444 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition798
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact800 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic46 _ _ _ fact790 fact799 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact801 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact802 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic45 _ _ _ fact790 fact801 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact803 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact804 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact803 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact805 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact804 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact806 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic45 _ _ _ fact790 fact805 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact807 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact808 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact807 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact809 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact810 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact809 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact811 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact810 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact812 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact813 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact814 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ _ fact803 fact813 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact815 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact814 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact816 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact812 fact815 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact817 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic8 _ _ fact816 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact818 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic48 _ _ _ fact790 fact817 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact819 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1478 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition798
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact820 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic48 _ _ _ fact790 fact819 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact821 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic1 _ _ fact820 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact822 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact823 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact822 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact824 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1488 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition798
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact825 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic48 _ _ _ fact790 fact824 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact826 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact803 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact827 : SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact826 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact828 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact803 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact829 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact828 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact830 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact829 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact831 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact832 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact831 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact833 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact834 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact833 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact835 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic49 _ _ fact790 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact836 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact835 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact837 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact838 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact790 fact837 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact839 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic10 _ _ _ fact838 fact820 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact840 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic49 _ _ fact790 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact841 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic1 _ _ fact840 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact842 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact839 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact843 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact839 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact844 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic49 _ _ fact790 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact845 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact846 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact845 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition847 : Nonempty TopologyByExample.ContinuumCube := by
  have h1534 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1534
theorem fact848 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1535 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic4 _ _ fact846 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact849 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact848 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact850 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact851 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact852 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact851 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact853 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact854 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic52 _ _ _ fact849 fact853 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact855 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact856 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact855 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact857 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic52 _ _ _ fact849 fact856 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact858 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact859 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact860 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic6 _ _ _ fact858 fact859 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact861 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact860 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact862 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact861 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact863 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact862 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact864 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic52 _ _ _ fact849 fact863 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact865 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact866 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact867 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact868 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact867 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact869 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact866 fact868 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact870 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact849 fact869 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact871 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact872 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic56 _ _ fact871 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact873 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic57 _ _ _ _ fact865 fact846 fact872 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact874 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact873 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact875 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic52 _ _ _ fact849 fact874 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact876 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact850 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact877 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact849 fact876 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact878 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact861 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact879 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact849 fact878 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact880 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact879 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact881 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic28 _ _ _ fact865 fact845 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact882 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact883 : NormalSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact882 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact884 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact881 fact883 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact885 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact849 fact884 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact886 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact855 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact887 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact886 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact888 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact849 fact887 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact889 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact873 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact890 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact889 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact891 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact849 fact890 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact892 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact893 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact894 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact892 fact893 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact895 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact849 fact894 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact896 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact897 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact896 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact898 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact849 fact897 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact899 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact851 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact900 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact849 fact899 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact901 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic49 _ _ fact849 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact902 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact901 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact903 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact904 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact905 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact903 fact904 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact906 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact849 fact905 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact907 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ _ fact906 fact879 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact908 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact907 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact909 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact910 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1633 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1633
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1633
    exact (not_subsingleton X))
theorem fact911 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact909 fact910 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact912 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact913 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact914 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact915 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact916 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact917 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact916 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact918 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact913 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact919 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact912 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact920 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact921 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact913 fact910 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact922 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact913 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact923 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact922 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact924 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact925 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact924 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact926 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact927 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact928 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact929 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact928 fact911 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact930 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact929 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact931 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact932 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact931 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact933 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact917 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact934 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact924 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact935 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic32 _ _ _ fact912 fact909 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact936 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact912 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact937 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic36 _ _ _ fact913 fact910 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact938 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact937 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact939 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic36 _ _ _ fact918 fact921 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact940 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact929 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact941 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact929 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact942 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact912 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact943 : CompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (WithTopology Bool ⊤)))
theorem fact944 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic60 _ _ fact915 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition945 : Nonempty (WithTopology Bool ⊤) := by
  have h1700 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1700
  have h1699 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1700
    exact (inferInstance))
  exact h1699
theorem fact946 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1701 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact947 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact948 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact949 : FirstCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic60 _ _ fact925 («conditional_rule.open-extension-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact950 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact951 : LindelofSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (WithTopology Bool ⊤)))
theorem fact952 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic60 _ _ fact927 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact953 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic60 _ _ fact926 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact954 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1718 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact955 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact956 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact957 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1725 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact958 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1728 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact959 : SecondCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic60 _ _ fact924 («conditional_rule.open-extension-second-countable» (X := (WithTopology Bool ⊤)))
theorem fact960 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic60 _ _ fact934 («conditional_rule.open-extension-separable» (X := (WithTopology Bool ⊤)))
theorem fact961 : SeqCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact962 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact963 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic61 _ _ fact937 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact964 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1741 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact965 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1744 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact966 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1747 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact967 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1750 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact968 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1753 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact969 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact970 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1758 : Nonempty (WithTopology Bool ⊤) := condition945
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact971 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact972 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact973 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact974 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact868 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact975 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact974 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact976 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact977 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic4 _ _ fact976 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact978 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact979 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact980 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact971 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact981 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic62 _ _ _ fact979 fact980 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact982 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact983 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact982 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact984 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact859 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact985 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact986 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact987 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact988 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact976 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact989 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact859 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact990 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact984 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact991 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic32 _ _ _ fact883 fact988 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact992 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact984 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact993 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ _ fact858 fact990 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact994 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact995 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact996 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact997 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact998 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact999 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic63 _ _ _ _ fact995 fact996 fact998 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1000 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1001 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1801 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1800 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1000 h1801
    exact h1800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1002 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1804 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1803 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic3 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1000 h1804
    exact h1803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1003 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1805 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1802 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1002 h1805
    exact h1802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1004 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1809 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1808 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic3 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1002 h1809
    exact h1808
theorem fact1005 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1001 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1006 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic15 _ _ _ fact1004 fact1005 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1007 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic15 _ _ _ fact1006 fact1005 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1008 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1009 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1001 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1010 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1011 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic36 _ _ _ fact1001 fact1010 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1012 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1011 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1013 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1014 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1823 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1823
theorem fact1015 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1824 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1014
  propLogic4 _ _ fact995 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1016 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1017 : ¬(IndiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1018 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1001 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1019 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1018 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1020 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact994 fact1012 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1021 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1003 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1022 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact999 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1023 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic26 _ _ _ fact994 fact1022 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1024 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ _ fact1019 fact1016 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1025 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1026 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1025 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1027 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1849 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1848 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic19 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1002 fact1009 h1849
    exact h1848
theorem fact1028 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact995 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1029 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic36 _ _ _ fact1008 fact1012 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1030 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact1029 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1031 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic19 _ _ _ fact1028 fact1006 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1032 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic36 _ _ _ fact1008 fact1017 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1033 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1034 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic8 _ _ fact1033 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1035 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h1863 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h1863
theorem fact1036 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1864 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1035
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1037 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1038 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1039 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic9 _ _ fact1038 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1040 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1041 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1042 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1043 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic9 _ _ fact1042 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1044 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1045 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic8 _ _ fact1044 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1046 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1879 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1035
  propLogic27 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1047 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1048 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1049 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1886 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1035
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1050 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1889 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1035
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1051 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1052 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1051 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1053 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic8 _ _ fact1052 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1054 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic8 _ _ fact1051 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1055 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1056 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1057 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1056 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1058 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1057 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1059 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic9 _ _ fact1058 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1060 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1906 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1035
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1061 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1909 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1035
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1062 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1912 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1035
  propLogic27 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1063 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1064 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1065 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1066 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1067 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic28 _ _ _ fact1065 fact1066 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1068 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1069 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1068 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1070 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact1067 fact1069 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1071 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1070 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1072 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic61 _ _ fact1071 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1073 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1074 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1075 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1074 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1076 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ fact1075 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1077 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1078 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic32 _ _ _ fact1077 fact1066 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1079 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact1078 fact1069 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1080 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic61 _ _ fact1079 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1081 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1082 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1077 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1083 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ fact1082 («conditional_rule.open-extension-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1084 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1085 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact1066 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1086 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ fact1085 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1087 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1088 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1089 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1090 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1091 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic60 _ _ fact1090 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1092 : Nonempty TopologyByExample.RadialInterval := by
  have h1961 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h1961
theorem fact1093 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1962 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1094 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1095 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1096 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1097 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic61 _ _ fact1096 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1098 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1099 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1100 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1101 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1100 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1102 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1101 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1103 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic60 _ _ fact1102 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1104 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic60 _ _ fact1101 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1105 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1983 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1106 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1107 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1108 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1990 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1109 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1993 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1110 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic0 _ _ fact1096 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1111 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic61 _ _ fact1110 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1112 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1113 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1114 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic64 _ _ _ fact1112 fact1113 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1115 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic61 _ _ fact1114 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1116 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1117 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1118 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1119 : T0Space TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1118 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1120 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic60 _ _ fact1119 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1121 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2014 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1122 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2017 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1123 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2020 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1124 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2023 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1125 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2026 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1126 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1127 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2031 : Nonempty TopologyByExample.RadialInterval := condition1092
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1128 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact1129 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact1130 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic18 _ _ _ fact1128 fact1129 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1131 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact1130 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1132 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic54 _ _ _ fact795 fact1131 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1133 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact1132 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1134 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h2043 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition798
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2043
  have h2042 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h2042
theorem fact1135 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2044 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1134
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1136 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact1137 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic54 _ _ _ fact804 fact1136 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1138 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact1137 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1139 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1140 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1141 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact1142 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact1141 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1143 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact1142 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1144 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic54 _ _ _ fact809 fact1143 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1145 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact1144 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1146 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic53 _ _ _ fact816 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1147 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic8 _ _ fact1146 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1148 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1149 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2069 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1134
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1150 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2072 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1134
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1151 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact1152 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic51 _ _ _ fact1151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1153 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic8 _ _ fact1152 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1154 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact1155 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic54 _ _ _ fact828 fact1154 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1156 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact1155 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1157 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1158 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1159 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact1160 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact1159 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1161 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact1162 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1161 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1163 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1164 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic10 _ _ _ fact1160 fact1163 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1165 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1164 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1166 : ¬(CompletelyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2097 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic40 _ _ fact1165 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1167 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h2100 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h2100
theorem fact1168 : ¬(CompletelyRegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2101 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2102 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1163 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1169 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact1170 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact1169 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1171 : FirstCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic15 _ _ _ fact1170 fact493 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1172 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact1173 : LindelofSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic65 _ _ _ _ _ fact1172 fact500 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1174 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1175 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2113 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2114 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1174 («conditional_rule.product-metrizable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1176 : ¬(NormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2117 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic40 _ _ fact1164 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1177 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1178 : ¬(PerfectlyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2122 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic40 _ _ fact1177 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1179 : ¬(RegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2125 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2126 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1162 («conditional_rule.product-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1180 : ¬(SecondCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2129 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  propLogic40 _ _ fact510 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1181 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2132 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  propLogic40 _ _ fact509 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1182 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact1159 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1183 : T0Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic15 _ _ _ fact1182 fact513 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1184 : T1Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic15 _ _ _ fact1159 fact495 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1185 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact1172 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1186 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic10 _ _ _ fact1185 fact1162 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1187 : ¬(T2Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2145 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2146 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1186 («conditional_rule.product-t2» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1188 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact1189 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact1188 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1190 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact1189 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1191 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact1192 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact1193 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic16 _ _ _ fact1191 fact1192 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1194 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1193 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1195 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic36 _ _ _ fact1190 fact1194 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1196 : ¬(TotallyDisconnectedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2159 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2160 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1195 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1197 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1198 : ¬(TotallySeparatedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2165 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2166 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1197 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1199 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1200 : ¬(T25Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2171 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2172 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1199 («conditional_rule.product-urysohn» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1201 : ¬(ZeroDimensionalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2175 : Nonempty TopologyByExample.CircleTwoOrigins := condition1167
  have _h2176 : Nonempty TopologyByExample.ConcentricCircles := condition496
  propLogic53 _ _ _ fact1193 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1202 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1203 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1204 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1202 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1205 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1204 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1206 : ¬(∀ s : Set TopologyByExample.RadialPlane, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic23 _ _ fact1203 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1207 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_frechetUrysohnSpace
theorem fact1208 : ¬(FirstCountableTopology TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1207 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1209 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1210 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1209 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1211 : ¬(LindelofSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1206 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialPlane)))
theorem fact1212 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1213 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1212 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1214 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1213 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1215 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1216 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1215 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1217 : ¬(SecondCountableTopology TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1208 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialPlane)))
theorem fact1218 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1219 : ¬(SigmaCompactSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1211 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialPlane)))
theorem fact1220 : T25Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1210 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1221 : T2Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1220 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1222 : T1Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
theorem fact1223 : T0Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1222 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1224 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ _ fact1221 fact1216 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1225 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1226 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1227 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1228 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h2211 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h2210 : CompletelyNormalSpace ℝ := propLogic4 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact1227 h2211
    exact h2210
theorem fact1229 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact1230 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact1229 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact1231 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact1232 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact1231 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact1233 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic12 _ _ _ fact1229 fact1225 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact1234 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact1233 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact1235 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1236 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1237 : Nonempty ℝ := by
  have h2222 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h2222
theorem fact1238 : ¬(Subsingleton ℝ) :=
  have _h2223 : Nonempty ℝ := condition1237
  propLogic0 _ _ fact1236 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact1239 : ¬(DiscreteTopology ℝ) :=
  propLogic24 _ _ _ fact1232 fact1238 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1240 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1241 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact1240 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1242 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact1241 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1243 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic3 _ _ fact1226 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1244 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic3 _ _ fact1243 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1245 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic4 _ _ fact1244 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1246 : T2Space ℝ :=
  propLogic3 _ _ fact1235 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1247 : T1Space ℝ :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1248 : TopologyByExample.HasClosedPoint ℝ :=
  have _h2241 : Nonempty ℝ := condition1237
  propLogic4 _ _ fact1247 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact1249 : ¬(IndiscreteTopology ℝ) :=
  propLogic0 _ _ fact1225 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact1250 : LindelofSpace ℝ :=
  propLogic4 _ _ fact1241 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1251 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1252 : LocallyConnectedSpace ℝ :=
  propLogic4 _ _ fact1251 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1253 : NormalSpace ℝ :=
  propLogic3 _ _ fact1228 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact1254 : PerfectlyNormalSpace ℝ :=
  propLogic3 _ _ fact1243 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact1255 : RegularSpace ℝ :=
  propLogic3 _ _ fact1230 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1256 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic3 _ _ fact1241 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact1257 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact1258 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact1257 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact1259 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic3 _ _ fact1241 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact1260 : T0Space ℝ :=
  propLogic4 _ _ fact1247 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1261 : T25Space ℝ :=
  propLogic3 _ _ fact1245 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1262 : WeaklyLocallyCompactSpace ℝ :=
  propLogic3 _ _ fact1257 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact1263 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic36 _ _ _ fact1232 fact1249 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact1264 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1265 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1264 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1266 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1267 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1266 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1268 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1269 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1270 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1269 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1271 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1272 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1271 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1273 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1274 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1264 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1275 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1276 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1277 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1276 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1278 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2282 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2282
theorem fact1279 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2283 : Nonempty TopologyByExample.RealsContinuumPower := condition1278
  propLogic4 _ _ fact1277 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1280 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1268 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1281 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic26 _ _ _ fact1280 fact1266 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1282 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1283 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1282 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1284 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1273 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1285 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1286 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic10 _ _ _ fact1276 fact1266 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1287 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1267 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1288 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1289 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1290 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic10 _ _ _ fact1276 fact1284 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1291 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1277 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1292 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic36 _ _ _ fact1270 fact1274 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1293 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1292 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1294 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic19 _ _ _ fact1291 fact1280 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1295 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic36 _ _ _ fact1283 fact1286 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1296 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2315 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2315
  have h2316 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2315
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2316
  have h2317 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2317
  have h2318 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2318
  have h2319 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2315
    let h_nonempty := h2316
    let h_no_bot := h2317
    let h_countable := h2318
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2315
    let h_nonempty := h2316
    let h_no_bot := h2317
    let h_countable := h2318
    let h_countable_coinitial := h2319
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1297 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1296 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1298 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1299 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1298 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1300 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1298 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1301 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1302 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2331 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2331
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2331
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1303 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ _ fact1301 fact1302 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1304 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic36 _ _ _ fact1300 fact1303 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1305 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1304 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1306 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2336 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2336
  (by
    let X := ℕᵒᵈ
    let h_countable := h2336
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1307 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2338 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2338
  have h2339 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2338
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2339
  have h2340 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2340
  have h2341 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2341
  have h2342 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2338
    let h_nonempty := h2339
    let h_no_bot := h2340
    let h_countable := h2341
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2338
    let h_nonempty := h2339
    let h_no_bot := h2340
    let h_countable := h2341
    let h_countable_coinitial := h2342
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1308 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact1307 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1309 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2346 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2346
  have h2347 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2346
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2346
    let h_countable_cofinal_below := h2347
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1310 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1298 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1311 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1310 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1312 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1299 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1313 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact1308 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1314 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic32 _ _ _ fact1306 fact1309 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1315 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1298 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1316 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1317 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic36 _ _ _ fact1311 fact1313 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1318 : Finite Prop := inferInstance
theorem fact1319 : AlexandrovDiscrete Prop :=
  propLogic4 _ _ fact1318 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1320 : CompactSpace Prop :=
  propLogic4 _ _ fact1318 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1321 : CompletelyNormalSpace Prop := inferInstance
theorem fact1322 : T0Space Prop := inferInstance
theorem fact1323 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1324 : ¬(R0Space Prop) :=
  propLogic6 _ _ _ fact1322 fact1323 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1325 : ¬(RegularSpace Prop) :=
  propLogic0 _ _ fact1324 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1326 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact1325 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1327 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1328 : PreconnectedSpace Prop :=
  propLogic4 _ _ fact1327 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1329 : CountablyCompactSpace Prop :=
  propLogic3 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact1330 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic3 _ _ fact1329 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact1331 : SecondCountableTopology Prop :=
  propLogic3 _ _ fact1318 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1332 : FirstCountableTopology Prop :=
  propLogic4 _ _ fact1331 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1333 : LindelofSpace Prop :=
  propLogic4 _ _ fact1331 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact1334 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1335 : LocallyConnectedSpace Prop :=
  propLogic4 _ _ fact1334 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1336 : ¬(T2Space Prop) :=
  propLogic0 _ _ fact1323 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1337 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact1336 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1338 : NormalSpace Prop :=
  propLogic3 _ _ fact1321 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1339 : TopologyByExample.PSpace Prop :=
  propLogic3 _ _ fact1319 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact1340 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact1324 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1341 : TopologyByExample.ScatteredSpace Prop :=
  propLogic28 _ _ _ fact1318 fact1322 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact1342 : TopologicalSpace.SeparableSpace Prop :=
  propLogic3 _ _ fact1331 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact1343 : SeqCompactSpace Prop :=
  propLogic32 _ _ _ fact1320 fact1341 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Prop)))
theorem fact1344 : SigmaCompactSpace Prop :=
  propLogic3 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact1345 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic0 _ _ fact1323 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1346 : ¬(TotallySeparatedSpace Prop) :=
  propLogic0 _ _ fact1336 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1347 : ¬(T25Space Prop) :=
  propLogic0 _ _ fact1336 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1348 : WeaklyLocallyCompactSpace Prop :=
  propLogic3 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact1349 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic2 _ _ _ fact1322 fact1346 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1350 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact33 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1351 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic51 _ _ _ fact855 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1352 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact39 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1353 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact42 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1354 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact866 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1355 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact44 fact1354 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1356 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic51 _ _ _ fact873 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1357 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1358 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1357 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1359 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact51 fact1358 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1360 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact48 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1361 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact49 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1362 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact53 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1363 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact54 fact881 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1364 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1365 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact38 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1366 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic51 _ _ _ fact889 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1367 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact57 fact892 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1368 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact58 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1369 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact32 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1370 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact846 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1371 : T0Space ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact35 fact1370 («conditional_rule.sum-t0» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1372 : ¬(T1Space ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact36 («conditional_rule.sum-t1» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1373 : ¬(T2Space ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact52 («conditional_rule.sum-t2» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1374 : ¬(T25Space ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ _ fact62 («conditional_rule.sum-urysohn» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1375 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1376 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact1375 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1377 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1378 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1377 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1379 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact795 fact1378 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1380 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1381 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1382 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic15 _ _ _ fact1380 fact1381 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1383 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact812 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1384 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1383 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1385 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic15 _ _ _ fact1382 fact1384 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1386 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1378 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1387 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1388 : R0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1387 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1389 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic15 _ _ _ fact1386 fact1388 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1390 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1385 fact1389 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1391 : Nonempty TopologyByExample.CountableBouquet := by
  have h2495 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h2495
theorem fact1392 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2494 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition798
  have _h2496 : Nonempty TopologyByExample.CountableBouquet := condition1391
  propLogic27 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1393 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact803 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1394 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact1393 fact1375 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1395 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact1394 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1396 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1397 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1377 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1398 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1396 fact1397 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1399 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1400 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic51 _ _ _ fact1399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1401 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1402 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1401 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1403 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1393 fact1402 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1404 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1405 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1404 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1406 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact809 fact1405 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1407 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact816 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1408 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1382 fact1386 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1409 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2525 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition798
  have _h2526 : Nonempty TopologyByExample.CountableBouquet := condition1391
  propLogic27 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1410 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact794 fact1377 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1411 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1412 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1389 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1413 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1411 fact1412 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1414 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact1399 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1415 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic51 _ _ _ fact1414 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1416 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1417 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact828 fact1416 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1418 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact793 fact1375 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1419 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact1418 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1420 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact813 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1421 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic36 _ _ _ fact1393 fact813 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1422 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact1421 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1423 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1424 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact1423 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1425 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1424 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1426 : ¬(CompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1425 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1427 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact855 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1428 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1427 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1429 : ¬(CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1428 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1430 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1431 : RegularSpace Circle :=
  propLogic3 _ _ fact1430 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1432 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1433 : WeaklyLocallyCompactSpace Circle :=
  propLogic3 _ _ fact1432 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact1434 : CompletelyRegularSpace Circle :=
  propLogic15 _ _ _ fact1431 fact1433 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
theorem fact1435 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic28 _ _ _ fact865 fact845 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1436 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1435 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1437 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1438 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2580 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2579 : T2Space TopologyByExample.LongLine := propLogic3 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1437 h2580
    exact h2579
theorem fact1439 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1440 : RegularSpace TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1438 fact1439 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1441 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1440 fact1439 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1442 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1436 fact1441 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1443 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ fact1442 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1444 : CompletelyRegularSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ _ fact1434 fact1443 («conditional_rule.sum-completely-regular» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1445 : Nonempty Circle := by
  have h2587 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h2587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1446 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := by
  have h2589 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := inferInstance
  exact h2589
theorem fact1447 : ¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  have _h2588 : Nonempty Circle := condition1445
  have _h2590 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := condition1446
  propLogic27 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1448 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact1432 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1449 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1450 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1449 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1451 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact866 fact1450 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1452 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic9 _ _ fact1451 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1453 : CountablyCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ _ fact1448 fact1452 («conditional_rule.sum-countably-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1454 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact873 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1455 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1454 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1456 : ¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1455 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1457 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic16 _ _ _ fact1450 fact1423 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1458 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact1457 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1459 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1458 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1460 : ¬(LindelofSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1459 («conditional_rule.sum-lindelof» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1461 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1462 : LocallyConnectedSpace Circle :=
  propLogic3 _ _ fact1461 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact1463 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1464 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact1463 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1465 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1464 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1466 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1467 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1466 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1468 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1467 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1469 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1465 fact1468 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1470 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1469 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1471 : LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ _ fact1462 fact1470 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1472 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact1473 : LocallyPathConnectedSpace Circle :=
  propLogic3 _ _ fact1472 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact1474 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1464 fact1467 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1475 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic21 _ _ fact1474 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1476 : LocallyPathConnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ _ fact1473 fact1475 («conditional_rule.sum-locally-path-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1477 : T2Space Circle :=
  propLogic3 _ _ fact1430 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1478 : NormalSpace Circle :=
  propLogic28 _ _ _ fact1432 fact1477 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1479 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2649 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2648 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1437 h2649
    exact h2648
theorem fact1480 : NormalSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1479 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1481 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact881 fact1480 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1482 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1450 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1483 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1354 fact1482 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1484 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic67 _ _ _ fact1481 fact1483 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1485 : NormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ _ fact1478 fact1484 («conditional_rule.sum-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1486 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  have _h2659 : Nonempty Circle := condition1445
  have _h2660 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := condition1446
  propLogic27 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1487 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact886 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1488 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1487 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1489 : ¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1488 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1490 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic15 _ _ _ fact845 fact903 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1491 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1490 fact1440 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1492 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1491 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1493 : RegularSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ _ fact1431 fact1492 («conditional_rule.sum-regular» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1494 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact889 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1495 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1494 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1496 : ¬(SecondCountableTopology ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1495 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1497 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1498 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1497 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1499 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact1498 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1500 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1499 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1501 : ¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1500 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1502 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact896 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1503 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1502 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1504 : ¬(SeqCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1503 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1505 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1457 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1506 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact1505 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1507 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1506 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1508 : ¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1507 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1509 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic68 _ _ fact1424 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1510 : ¬(WeaklyLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic51 _ _ _ fact1509 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1511 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1512 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1513 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact1512 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1514 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact862 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1515 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1516 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1515 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1517 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1516 fact868 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1518 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1519 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1518 fact978 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1520 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1521 : T1Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1520 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1522 : Nonempty TopologyByExample.Helly.Space := by
  have h2724 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h2724
theorem fact1523 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h2725 : Nonempty TopologyByExample.Helly.Space := condition1522
  propLogic4 _ _ fact1521 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1524 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1523 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1525 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact850 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1526 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1527 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1526 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1528 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1527 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1529 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1528 fact983 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1530 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1527 fact982 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1531 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic28 _ _ _ fact1515 fact1520 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1532 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1531 fact883 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1533 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1512 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1534 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact1533 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1535 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact861 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1536 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1537 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1536 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1538 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic53 _ _ _ fact1537 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1539 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1540 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1539 fact893 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1541 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1518 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1542 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1541 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1543 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic19 _ _ _ fact1542 fact1516 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1544 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1543 fact867 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1545 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic51 _ _ _ fact851 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1546 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1515 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1547 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1546 fact904 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1548 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1549 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1548 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1550 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1549 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1551 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1552 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1553 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic28 _ _ _ fact1551 fact1552 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1554 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1553 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1555 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic69 _ _ _ fact1550 fact1554 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1556 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1557 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1556 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1558 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1551 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1559 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic69 _ _ _ fact1557 fact1558 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1560 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1548 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1561 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1560 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1562 : NormalSpace (Ultrafilter ℕ) :=
  propLogic28 _ _ _ fact1551 fact1552 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1563 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic69 _ _ _ fact1561 fact1562 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1564 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1550 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1565 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1551 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1566 : RegularSpace (Ultrafilter ℕ) :=
  propLogic15 _ _ _ fact1552 fact1565 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1567 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic69 _ _ _ fact1564 fact1566 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1568 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1569 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1568 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact1570 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1571 : TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic69 _ _ _ fact1569 fact1570 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1572 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1573 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic41 _ _ _ fact1572 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1574 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2812 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2812
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2812
    exact (not_subsingleton X))
theorem fact1575 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic36 _ _ _ fact1548 fact1574 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1576 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic38 _ _ _ fact1575 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1577 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1575 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1578 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic38 _ _ _ fact1577 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1579 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1548 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1580 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1581 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic7 _ _ _ fact1580 fact1574 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1582 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic16 _ _ _ fact1579 fact1581 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1583 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic38 _ _ _ fact1582 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1584 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1548 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1585 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1548 fact1574 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1586 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic36 _ _ _ fact1584 fact1585 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1587 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic38 _ _ _ fact1586 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1588 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1582 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1589 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic38 _ _ _ fact1588 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1590 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1582 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1591 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic38 _ _ _ fact1590 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1592 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1556 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1593 : WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic69 _ _ _ fact1592 fact1565 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1594 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1595 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic32 _ _ _ fact1594 fact1552 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1596 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1595 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1597 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic70 _ _ _ _ fact1552 fact1596 fact1565 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1598 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic69 _ _ _ fact1549 fact1597 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1599 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic38 _ _ _ fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1600 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic69 _ _ _ fact868 fact802 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1601 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic38 _ _ _ fact850 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1602 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic69 _ _ _ fact983 fact811 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1603 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic41 _ _ _ fact818 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1604 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic69 _ _ _ fact893 fact830 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1605 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic38 _ _ _ fact851 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1606 : ¬(T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic41 _ _ _ fact835 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1607 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic41 _ _ _ fact836 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1608 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic69 _ _ _ fact904 fact838 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1609 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic11 _ _ fact1375 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1610 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact794 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1611 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1610 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1612 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic66 _ _ fact1385 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1613 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1614 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1613 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1615 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic8 _ _ fact1394 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1616 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact804 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1617 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1618 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact1393 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1619 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1620 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic11 _ _ fact816 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1621 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact1411 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1622 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact1381 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1623 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact803 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1624 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic71 _ _ _ _ fact1621 fact1622 fact1623 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1625 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic67 _ _ _ fact1382 fact1396 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1626 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic9 _ _ fact828 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1627 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic8 _ _ fact1418 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1628 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic8 _ _ fact813 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1629 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1383 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1630 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic66 _ _ fact1629 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1631 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic66 _ _ fact1383 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1632 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1633 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1632 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1634 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1633 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1635 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic66 _ _ fact1634 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1636 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic68 _ _ fact1375 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1637 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic11 _ _ fact376 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1638 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic11 _ _ fact384 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1639 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1640 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1639 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1641 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic8 _ _ fact393 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1642 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic8 _ _ fact398 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1643 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact392 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1644 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1645 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic11 _ _ fact401 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1646 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic11 _ _ fact383 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1647 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic8 _ _ fact404 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1648 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic11 _ _ fact409 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1649 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic8 _ _ fact390 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1650 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic8 _ _ fact410 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1651 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic66 _ _ fact385 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1652 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic68 _ _ fact376 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1653 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact1654 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact1653 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1655 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact1654 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1656 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact1657 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact1656 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1658 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact1657 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1659 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact1660 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact1659 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1661 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic66 _ _ fact1660 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1662 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact1663 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic4 _ _ fact1662 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))))
theorem fact1664 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact1665 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact1664 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact1666 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic8 _ _ fact1665 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1667 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact1668 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic9 _ _ fact1667 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Ellentuck)))
theorem fact1669 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Ellentuck)))
theorem fact1670 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact1671 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact1670 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact1672 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic8 _ _ fact1671 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact1673 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact1664 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact1674 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic22 _ _ _ fact1659 fact1673 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1675 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact1674 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1676 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact1674 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact1677 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact1676 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1678 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact1656 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1679 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic8 _ _ fact1673 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1680 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact1660 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1681 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic3 _ _ fact1680 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1682 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact1683 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact1682 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact1684 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact1683 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact1685 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact1684 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1686 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic8 _ _ fact1683 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact1687 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact1671 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact1688 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic8 _ _ fact1687 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1689 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact1690 : T0Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact1689 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact1691 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic66 _ _ fact1690 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact1692 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic66 _ _ fact1689 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Ellentuck)))
theorem fact1693 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic18 _ _ _ fact1659 fact1690 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact1694 : T2Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact1693 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact1695 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic3 _ _ fact1694 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact1696 : T25Space TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact1693 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact1697 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic66 _ _ fact1696 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact1698 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic68 _ _ fact1654 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1699 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic52 _ _ _ fact1524 fact1511 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1700 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact1699 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1701 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic52 _ _ _ fact1524 fact1513 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1702 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact1701 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1703 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic52 _ _ _ fact1524 fact1514 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1704 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic68 _ _ fact1703 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1705 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact1524 fact1517 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1706 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1705 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1707 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact1524 fact1519 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1708 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1707 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1709 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact1524 fact1525 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1710 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic8 _ _ fact1709 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1711 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1524 fact1529 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1712 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact1711 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1713 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1524 fact1530 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1714 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ fact1713 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1715 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact1524 fact1535 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1716 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1715 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1717 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact1716 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1718 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1524 fact1532 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1719 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic3 _ _ fact1705 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1720 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic67 _ _ _ fact1718 fact1719 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1721 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact1524 fact1534 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1722 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic8 _ _ fact1721 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1723 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact1715 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1724 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact1524 fact1538 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1725 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact1724 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1726 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1524 fact1540 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1727 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1726 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1728 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1524 fact1544 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1729 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1728 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1730 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact1524 fact1545 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1731 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic8 _ _ fact1730 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1732 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic49 _ _ fact1524 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1733 : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic68 _ _ fact1732 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1734 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact1732 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1735 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic68 _ _ fact1734 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1736 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact1524 fact1547 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1737 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ _ fact1736 fact1715 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1738 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact1737 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1739 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact1737 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1740 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic68 _ _ fact1739 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1741 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic68 _ _ fact1699 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1742 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1743 : Nonempty TopologyByExample.LongRay := by
  have h3127 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h3127
theorem fact1744 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3128 : Nonempty TopologyByExample.LongRay := condition1743
  have _h3129 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic72 _ _ _ fact1742 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1745 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1744 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1746 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1747 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact1746 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1748 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1747 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1749 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1750 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h3141 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h3140 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1749 h3141
    exact h3140
theorem fact1751 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1752 : RegularSpace TopologyByExample.LongRay :=
  propLogic15 _ _ _ fact1750 fact1751 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1753 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic15 _ _ _ fact1752 fact1751 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1754 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1753 fact1436 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1755 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic66 _ _ fact1754 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1756 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1757 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic9 _ _ fact1756 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1758 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3150 : Nonempty TopologyByExample.LongRay := condition1743
  propLogic11 _ _ fact873 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1759 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1758 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1760 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1761 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact1762 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1761 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact1763 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact1762 fact1742 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact1764 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3161 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic11 _ _ fact1763 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1765 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1764 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1766 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1767 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1766 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1768 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1767 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1769 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1768 fact1465 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1770 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1769 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1771 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1767 fact1464 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1772 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic21 _ _ fact1771 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1773 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact886 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1774 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3180 : Nonempty TopologyByExample.LongRay := condition1743
  have _h3181 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic73 _ _ _ fact1773 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1775 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1774 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1776 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1746 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1777 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1778 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3188 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic11 _ _ fact1777 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1779 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1778 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1780 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1752 fact1490 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1781 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1780 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1782 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1783 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1782 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1784 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1783 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1785 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3201 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic11 _ _ fact1784 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1786 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1785 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1787 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3206 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic11 _ _ fact1783 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1788 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1787 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1789 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1790 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1789 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1791 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1763 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1792 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3215 : Nonempty TopologyByExample.LongRay := condition1743
  have _h3216 : Nonempty TopologyByExample.ContinuumCube := condition847
  propLogic72 _ _ _ fact1791 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1793 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1792 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1794 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1750 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1795 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1794 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1796 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1795 fact1370 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1797 : T0Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic66 _ _ fact1796 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1798 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1794 fact846 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1799 : T1Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic66 _ _ fact1798 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1800 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1750 fact845 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1801 : T2Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1800 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1802 : T25Space TopologyByExample.LongRay :=
  propLogic19 _ _ _ fact1795 fact1752 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1803 : T25Space TopologyByExample.ContinuumCube :=
  propLogic19 _ _ _ fact1370 fact1490 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1804 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1802 fact1803 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1805 : T25Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic66 _ _ fact1804 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1806 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic68 _ _ fact1744 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1807 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h3246 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h3246
theorem fact1808 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h3247 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1807
  propLogic27 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1809 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ fact1376 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1810 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact1410 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1811 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1810 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1812 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic66 _ _ fact1390 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1813 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1814 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1813 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1815 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic8 _ _ fact1395 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1816 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic8 _ _ fact1400 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1817 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact1403 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1818 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1406 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1819 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ fact1407 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1820 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic67 _ _ _ fact1408 fact1398 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1821 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1413 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1822 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ fact1415 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1823 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact1417 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1824 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic8 _ _ fact1419 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1825 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic8 _ _ fact1420 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1826 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic68 _ _ fact1376 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1827 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact1423 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1828 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1827 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1829 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact1033 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1830 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1829 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1831 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1832 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic28 _ _ _ fact1831 fact1056 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1833 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1832 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1834 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1833 fact1441 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1835 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ fact1834 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1836 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1831 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1837 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1836 fact1450 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1838 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic9 _ _ fact1837 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1839 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1840 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1038 fact1839 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1841 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic9 _ _ fact1840 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1842 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact1457 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1843 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1842 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1844 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1042 fact1468 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1845 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1844 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1846 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact1044 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1847 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1846 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1848 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact1033 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1849 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1848 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1850 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact1849 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1851 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1850 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1852 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic28 _ _ _ fact1831 fact1056 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1853 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1852 fact1480 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1854 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1836 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1855 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1854 fact1482 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1856 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic67 _ _ _ fact1853 fact1855 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1857 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact1848 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1858 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1857 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1859 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1831 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1860 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact1056 fact1859 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1861 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1860 fact1440 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1862 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1861 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1863 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact1052 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1864 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1863 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1865 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact1051 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1866 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1865 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1867 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1038 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1868 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1867 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1869 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic19 _ _ _ fact1868 fact1836 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1870 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1869 fact1449 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1871 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic9 _ _ fact1870 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1872 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact1505 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1873 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1872 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1874 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1438 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1875 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1874 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1876 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1058 fact1875 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1877 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ fact1876 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1878 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1057 fact1874 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1879 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ fact1878 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1880 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1056 fact1438 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1881 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1880 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1882 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic19 _ _ _ fact1058 fact1860 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1883 : T25Space TopologyByExample.LongLine :=
  propLogic19 _ _ _ fact1875 fact1440 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1884 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact1882 fact1883 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1885 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ fact1884 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1886 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic68 _ _ fact1827 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1887 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1888 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1887 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1889 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h3412 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3412
  (by
    let X := ℕ
    let h_infinite := h3412
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1890 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1889 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1891 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h3416 : Countable ℕ := inferInstance
  let : Countable ℕ := h3416
  have h3417 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3417
  (by
    let X := ℕ
    let h_countable := h3416
    let h_infinite := h3417
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1892 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1891 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1893 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact1890 fact1892 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1894 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1893 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1895 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic8 _ _ fact1894 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1896 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic51 _ _ _ fact1895 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1897 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1896 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1898 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact862 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1899 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic68 _ _ fact1898 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1900 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1901 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact868 fact1900 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1902 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic9 _ _ fact1901 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1903 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h3439 : Countable ℕ := inferInstance
  let : Countable ℕ := h3439
  (by
    let X := ℕ
    let h_countable := h3439
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1904 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1903 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1905 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1904 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1906 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact978 fact1905 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1907 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic9 _ _ fact1906 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1908 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact850 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1909 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic8 _ _ fact1908 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1910 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1911 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1910 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1912 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact983 fact1911 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1913 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact1912 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1914 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h3460 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3460
  (by
    let X := ℕ
    let h_infinite := h3460
    exact (inferInstance))
theorem fact1915 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic35 _ _ _ fact1914 fact1891 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1916 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic8 _ _ fact1915 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1917 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic51 _ _ _ fact1916 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1918 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1917 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1919 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact985 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1920 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1919 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1921 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1922 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact883 fact1921 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1923 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1924 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact974 fact1923 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1925 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic67 _ _ _ fact1922 fact1924 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1926 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact986 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1927 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic8 _ _ fact1926 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1928 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact861 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1929 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1928 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1930 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact987 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1931 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1930 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1932 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1933 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1932 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1934 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact893 fact1933 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1935 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic9 _ _ fact1934 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1936 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1937 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact867 fact1936 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1938 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic9 _ _ fact1937 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1939 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact851 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1940 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic8 _ _ fact1939 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1941 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1942 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1941 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1943 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1942 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1944 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact858 fact1943 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1945 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ fact1944 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1946 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact859 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1947 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic68 _ _ fact1946 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1948 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1949 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1948 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1950 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic53 _ _ _ fact992 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1951 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic68 _ _ fact1950 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1952 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic68 _ _ fact1887 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1953 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1954 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1955 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1956 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1957 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1954 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1958 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1959 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic36 _ _ _ fact1957 fact1958 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1960 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic74 _ _ _ _ fact1955 fact1956 fact1959 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1961 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic1 _ _ fact1960 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1962 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact1956 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1963 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1964 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1963 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1965 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1953 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1966 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic7 _ _ _ fact1964 fact1965 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1967 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic22 _ _ _ fact1962 fact1966 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1968 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact1964 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1969 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h3552 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h3552
theorem fact1970 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h3553 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition1969
  propLogic4 _ _ fact1956 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1971 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1955 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1972 : LindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1955 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1973 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1963 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1974 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic32 _ _ _ fact1955 fact1956 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1975 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic26 _ _ _ fact1974 fact1965 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1976 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic35 _ _ _ fact1968 fact1975 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1977 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic2 _ _ _ fact1971 fact1959 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1978 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1958 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1979 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1955 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1980 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic32 _ _ _ fact1954 fact1955 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1981 : SigmaCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1954 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1982 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1954 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1983 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h3581 : Nonempty TopologyByExample.CountableBouquet := condition1391
  propLogic4 _ _ fact1387 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1984 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_finitelyGeneratedHomologySpace
theorem fact1985 : ¬(CompactSpace TopologyByExample.CountableBouquet) :=
  propLogic7 _ _ _ fact1404 fact1984 (fun _ _ ↦ «conditional_rule.cw-compact-implies-finitely-generated-homology» (X := (TopologyByExample.CountableBouquet)))
theorem fact1986 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic75 _ _ _ _ _ fact1983 fact790 fact1985 («conditional_rule.wedge-compact» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1987 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic76 _ _ _ _ _ fact1983 fact790 fact1378 fact796 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1988 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic77 _ _ _ _ _ fact1983 fact790 fact799 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1989 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1990 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1989 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1991 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1992 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic76 _ _ _ _ _ fact1983 fact790 fact1990 fact1991 («conditional_rule.wedge-connected» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1993 : ¬(CountablyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic22 _ _ _ fact1377 fact1399 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1994 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic75 _ _ _ _ _ fact1983 fact790 fact1993 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1995 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic75 _ _ _ _ _ fact1983 fact790 fact1399 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1996 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic78 _ _ _ _ _ fact1983 fact790 fact1402 fact807 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1997 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic78 _ _ _ _ _ fact1983 fact790 fact1405 fact810 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1998 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic79 _ _ _ _ _ fact1983 fact790 fact817 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1999 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic78 _ _ _ _ _ fact1983 fact790 fact1386 fact822 («conditional_rule.wedge-normal» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2000 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2001 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic78 _ _ _ _ _ fact1983 fact790 fact1989 fact2000 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2002 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic79 _ _ _ _ _ fact1983 fact790 fact824 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2003 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic79 _ _ _ _ _ fact1983 fact790 fact819 («conditional_rule.wedge-regular» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2004 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic80 _ _ _ _ _ fact1983 fact790 fact1414 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2005 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic78 _ _ _ _ _ fact1983 fact790 fact1416 fact829 («conditional_rule.wedge-separable» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2006 : ¬(SeqCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact1993 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact2007 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic80 _ _ _ _ _ fact1983 fact790 fact2006 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2008 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic78 _ _ _ _ _ fact1983 fact790 fact1401 fact833 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2009 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic16 _ _ _ fact1377 fact1399 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact2010 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CountableBouquet) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic80 _ _ _ _ _ fact1983 fact790 fact2009 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
