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
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicProduct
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
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.VaughanSpace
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDimensionObstructions
import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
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
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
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
theorem fact30 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact31 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact32 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact33 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact34 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact36 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact37 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact38 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact39 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact40 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact41 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact42 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact43 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact44 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition45 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h58 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h58
theorem fact46 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h59 : Nonempty TopologyByExample.AlexandroffSquare := condition45
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact47 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact48 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact49 : SigmaCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact50 : LindelofSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact51 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact53 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact55 : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ _ fact33 fact54 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact56 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact57 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact58 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact59 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact60 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact61 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact62 : T25Space TopologyByExample.AlexandroffSquare :=
  propLogic9 _ _ _ fact59 fact55 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact63 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ _ fact37 fact48 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact64 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact65 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact66 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact67 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact68 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact69 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact70 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact71 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic7 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact72 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact73 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact74 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact75 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact76 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact77 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact78 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact79 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact80 : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact81 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact82 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact83 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition84 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h118 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h118
theorem fact85 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h119 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact86 : LindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact87 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact88 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact89 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ _ fact65 fact88 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact90 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact91 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 _ _ _ fact82 fact90 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact92 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact93 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact94 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact93 fact73 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact95 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact96 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact97 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ _ fact72 fact75 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact98 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact99 : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact100 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic11 _ _ _ _ fact77 fact83 fact76 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact101 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact102 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact103 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact104 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact105 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact106 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact107 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact108 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic12 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact109 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact110 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact111 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact112 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact113 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact114 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact115 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact116 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact117 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact118 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact119 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact120 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact121 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact122 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact123 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact124 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact125 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact126 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact127 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact128 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact129 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact130 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact131 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact132 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact133 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact134 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact135 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ _ fact106 fact131 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact136 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact137 : ¬(Finite ℕ) :=
  have h201 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h201
  (by
    let X := ℕ
    let h_infinite := h201
    exact (Infinite.not_finite))
theorem fact138 : ¬(CompactSpace ℕ) :=
  propLogic13 _ _ _ fact136 fact137 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact139 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic14 _ _ fact138 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact140 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact141 : CompletelyRegularSpace ℕ :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact142 : CompletelyRegularSpace (ℕ → ℕ) :=
  propLogic15 _ _ fact141 («conditional_rule.countable-power-completely-regular» (X := (ℕ)))
theorem fact143 : ¬(Subsingleton ℕ) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact144 : ¬(PreconnectedSpace ℕ) :=
  propLogic13 _ _ _ fact136 fact143 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact145 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ fact144 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact146 : Countable ℕ :=
  have h218 : Countable ℕ := inferInstance
  let : Countable ℕ := h218
  (by
    let X := ℕ
    let h_countable := h218
    exact (inferInstance))
theorem fact147 : LindelofSpace ℕ :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact148 : ¬(CountablyCompactSpace ℕ) :=
  propLogic16 _ _ _ fact147 fact138 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact149 : ¬(CountablyCompactSpace (ℕ → ℕ)) :=
  propLogic17 _ _ fact148 («conditional_rule.countable-power-countably-compact» (X := (ℕ)))
theorem fact150 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact151 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact152 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact153 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic15 _ _ fact152 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
theorem fact154 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact155 : T2Space ℕ :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact156 : T1Space ℕ :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition157 : Nonempty ℕ := by
  have h237 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h237
  have h236 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h237
    exact (inferInstance))
  exact h236
theorem fact158 : TopologyByExample.HasClosedPoint ℕ :=
  have _h238 : Nonempty ℕ := condition157
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
theorem fact159 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic18 _ _ fact158 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
theorem fact160 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic15 _ _ fact151 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact161 : LindelofSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact162 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic19 _ _ _ fact144 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact163 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact164 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic20 _ _ _ fact163 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
theorem fact165 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic15 _ _ fact154 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact166 : ParacompactSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℕ)))
theorem fact167 : T2Space (ℕ → ℕ) :=
  propLogic15 _ _ fact155 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact168 : NormalSpace (ℕ → ℕ) :=
  propLogic7 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℕ)))
theorem fact169 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ fact163 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact170 : RegularSpace ℕ :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact171 : RegularSpace (ℕ → ℕ) :=
  propLogic15 _ _ fact170 («conditional_rule.countable-power-regular» (X := (ℕ)))
theorem fact172 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact173 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic15 _ _ fact172 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact174 : ¬(SeqCompactSpace ℕ) :=
  propLogic5 _ _ _ fact154 fact138 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact175 : ¬(SeqCompactSpace (ℕ → ℕ)) :=
  propLogic14 _ _ fact174 («conditional_rule.countable-power-sequentially-compact» (X := (ℕ)))
theorem fact176 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic21 _ _ fact138 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact177 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact178 : T0Space ℕ :=
  propLogic3 _ _ fact177 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact179 : T0Space (ℕ → ℕ) :=
  propLogic15 _ _ fact178 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact180 : T1Space (ℕ → ℕ) :=
  propLogic15 _ _ fact156 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact181 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact182 : TotallySeparatedSpace ℕ :=
  propLogic22 _ _ _ fact181 fact178 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact183 : TotallyDisconnectedSpace ℕ :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact184 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic15 _ _ fact183 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact185 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic15 _ _ fact182 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact186 : T25Space ℕ :=
  propLogic9 _ _ _ fact178 fact170 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact187 : T25Space (ℕ → ℕ) :=
  propLogic15 _ _ fact186 («conditional_rule.countable-power-urysohn» (X := (ℕ)))
theorem fact188 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic21 _ _ fact138 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact189 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic15 _ _ fact181 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact190 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact191 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact192 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact193 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact194 : PerfectlyNormalSpace Circle :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact195 : CompletelyNormalSpace Circle :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact196 : CompletelyRegularSpace Circle :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact197 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact198 : PreconnectedSpace Circle :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact199 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact200 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact201 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact202 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact203 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact202 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact204 : FirstCountableTopology Circle :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact205 : TopologyByExample.SubmetrizableSpace Circle :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Circle)))
theorem fact206 : TopologyByExample.FunctionallyHausdorffSpace Circle :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Circle)))
theorem fact207 : T2Space Circle :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact208 : T1Space Circle :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition209 : Nonempty Circle := by
  have h326 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h326
theorem fact210 : TopologyByExample.HasClosedPoint Circle :=
  have _h327 : Nonempty Circle := condition209
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Circle)))
theorem fact211 : SigmaCompactSpace Circle :=
  propLogic3 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact212 : LindelofSpace Circle :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Circle)))
theorem fact213 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact214 : LocallyConnectedSpace Circle :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact215 : LocallyPathConnectedSpace Circle :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact216 : NormalSpace Circle :=
  propLogic6 _ _ _ fact192 fact207 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact217 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact218 : RegularSpace Circle :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact219 : TopologicalSpace.SeparableSpace Circle :=
  propLogic9 _ _ _ fact201 fact192 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact220 : SecondCountableTopology Circle :=
  propLogic6 _ _ _ fact193 fact219 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact221 : SequentialSpace Circle :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem fact222 : SeqCompactSpace Circle :=
  propLogic9 _ _ _ fact221 fact200 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact223 : T0Space Circle :=
  propLogic9 _ _ _ fact219 fact199 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact224 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact225 : ¬(TotallySeparatedSpace Circle) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact226 : T25Space Circle :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Circle)))
theorem fact227 : WeaklyLocallyCompactSpace Circle :=
  propLogic3 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact228 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic23 _ _ _ _ _ fact192 fact207 fact193 fact202 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact229 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition230 : Nonempty TopologyByExample.LongRay := by
  have h363 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition231 : Nonempty TopologyByExample.ContinuumCube := by
  have h365 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h365
theorem fact232 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h364 : Nonempty TopologyByExample.LongRay := condition230
  have _h366 : Nonempty TopologyByExample.ContinuumCube := condition231
  propLogic24 _ _ _ fact229 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact233 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact232 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact234 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact235 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact236 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact237 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact238 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact237 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact239 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic10 _ _ _ fact234 fact238 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition240 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h381 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h381
theorem fact241 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h382 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition240
  propLogic27 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact242 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact243 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact244 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact245 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact246 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic28 _ _ fact245 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact247 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact248 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact249 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact250 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact251 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic29 _ _ fact250 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact252 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic30 _ _ _ _ fact247 fact249 fact251 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact253 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h399 : Nonempty TopologyByExample.LongRay := condition230
  propLogic17 _ _ fact252 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact254 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact253 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact255 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact256 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h407 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h406 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact255 h407
    exact h406
theorem fact257 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact258 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h409 : Nonempty TopologyByExample.LongRay := condition230
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact259 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h412 : Nonempty TopologyByExample.ContinuumCube := condition231
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact260 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact258 fact259 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact261 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact262 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact263 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact264 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic31 _ _ _ fact263 fact229 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact265 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h422 : Nonempty TopologyByExample.ContinuumCube := condition231
  propLogic17 _ _ fact264 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact266 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact265 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact267 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact268 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact269 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h431 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition240
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact270 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact271 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact234 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact272 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact273 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact272 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact274 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic12 _ _ _ fact271 fact273 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact275 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h443 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition240
  propLogic27 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact276 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact277 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact278 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact279 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h451 : Nonempty TopologyByExample.ContinuumCube := condition231
  propLogic17 _ _ fact278 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact280 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact279 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact281 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact282 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact283 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact282 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact284 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact285 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h462 : Nonempty TopologyByExample.LongRay := condition230
  have _h463 : Nonempty TopologyByExample.ContinuumCube := condition231
  propLogic24 _ _ _ fact284 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact286 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact285 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact287 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact288 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact289 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact290 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic28 _ _ fact289 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact291 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h475 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition240
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact292 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h478 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition240
  propLogic27 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact293 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h481 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition240
  propLogic27 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact294 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact295 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact296 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact297 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact295 fact296 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact298 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic28 _ _ fact297 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact299 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h492 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition240
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact300 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition301 : Nonempty ℝ := by
  have h495 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition302 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h497 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h497
theorem fact303 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h496 : Nonempty ℝ := condition301
  have _h498 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic32 _ _ _ fact300 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact304 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact305 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact306 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact307 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact305 fact306 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact308 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact309 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact310 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact311 : CompletelyRegularSpace ℝ :=
  propLogic3 _ _ fact310 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact312 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact313 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact314 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact313 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact315 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact312 fact314 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact316 : CompletelyRegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact311 fact315 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact317 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact318 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact319 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact320 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact319 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact321 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact322 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact318 fact321 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact323 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact324 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact325 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic16 _ _ _ fact323 fact324 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact326 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact327 : ¬(CountablyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h531 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic17 _ _ fact326 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact328 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact329 : ¬(Subsingleton ℝ) :=
  have _h536 : Nonempty ℝ := condition301
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact330 : ¬(DiscreteTopology ℝ) :=
  propLogic33 _ _ _ fact318 fact329 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact331 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h539 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic17 _ _ fact330 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact332 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact333 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact334 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact335 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact336 : FirstCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact334 fact335 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact337 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact338 : T2Space ℝ :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact339 : T1Space ℝ :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact340 : TopologyByExample.HasClosedPoint ℝ :=
  have _h555 : Nonempty ℝ := condition301
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact341 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact342 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact341 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact343 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h562 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact344 : TopologyByExample.HasClosedPoint (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact340 fact343 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact345 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact346 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact347 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact333 fact346 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact348 : LindelofSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact349 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact350 : LocallyConnectedSpace ℝ :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact351 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact352 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact351 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact353 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact350 fact352 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact354 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact355 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact356 : LocallyPathConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact349 fact355 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact357 : RegularSpace ℝ :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact358 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact357 fact312 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact359 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact360 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact361 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact359 fact360 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact362 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact358 fact361 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact363 : ParacompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact364 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact317 fact320 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact365 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact366 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact367 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact365 fact366 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact368 : ¬(SeqCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact369 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact370 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact369 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact371 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact313 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact372 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact373 : T0Space ℝ :=
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact374 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact375 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact373 fact374 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact376 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact339 fact342 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact377 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact338 fact341 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact378 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact379 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h625 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic0 _ _ fact378 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact380 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ _ fact320 fact379 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact381 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact382 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h629 : Nonempty ℝ := condition301
  have _h630 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic32 _ _ _ fact381 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact383 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact384 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h635 : Nonempty ℝ := condition301
  have _h636 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic32 _ _ _ fact383 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact385 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic3 _ _ fact305 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact386 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact387 : T25Space ℝ :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact388 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact389 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact390 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact391 : T25Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact387 fact390 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact392 : WeaklyLocallyCompactSpace ℝ :=
  propLogic3 _ _ fact369 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact393 : WeaklyLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact392 fact314 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact394 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact395 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ _ fact321 fact394 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact396 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h661 : Nonempty ℝ := condition301
  have _h662 : Nonempty (Set.Ico (0 : ℝ) 1) := condition302
  propLogic32 _ _ _ fact395 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact397 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact398 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h668 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h667 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic4 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact255 h668
    exact h667
theorem fact399 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic34 _ _ _ _ fact398 fact256 fact295 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact400 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ _ _ fact256 fact295 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact401 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact402 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact403 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic36 _ _ _ fact229 fact402 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact404 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact405 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact406 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic37 _ _ _ fact257 fact264 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact407 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic38 _ _ fact258 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact408 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact409 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact410 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact411 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h689 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h688 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic9 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact410 fact403 h689
    exact h688
theorem fact412 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact413 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic39 _ _ _ fact403 fact412 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact414 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact415 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic40 _ _ fact414 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact416 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact417 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ _ _ fact256 fact295 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact418 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ _ _ fact256 fact295 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact419 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic40 _ _ fact278 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact420 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ _ fact277 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact421 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact422 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic18 _ _ fact421 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact423 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic28 _ _ fact287 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact424 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic28 _ _ fact257 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact425 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic41 _ _ _ fact256 fact295 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact426 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact427 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact428 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact402 fact427 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact429 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic40 _ _ fact428 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact430 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact431 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic40 _ _ fact430 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact432 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic42 _ _ _ fact256 fact295 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact433 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact434 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact435 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact402 fact434 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact436 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic40 _ _ fact435 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact437 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact438 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h736 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h736
  (by
    let X := ℝ
    let h_uncountable := h736
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact439 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact440 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact441 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic39 _ _ _ fact437 fact440 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact442 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h745 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h745
  (by
    let X := ℝ
    let h_uncountable := h745
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact443 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact444 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition445 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h751 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h751
  have h750 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h751
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h750
theorem fact446 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h752 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition445
  propLogic4 _ _ fact444 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact447 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact444 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact448 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact449 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact448 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact450 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic43 _ _ _ _ fact446 fact447 fact449 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact451 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact443 fact450 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact452 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact453 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact444 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact454 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact455 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ _ fact443 fact454 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact456 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic44 _ _ _ fact453 fact455 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact457 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact458 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h773 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h773
  (by
    let X := ℝ
    let h_uncountable := h773
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact459 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact460 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h776 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h776
  (by
    let X := ℝ
    let h_uncountable := h776
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
theorem fact461 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact462 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact461 fact441 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact463 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact464 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact465 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ _ fact437 fact444 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact466 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact465 fact463 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact467 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact468 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact469 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact470 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact469 fact463 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact471 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic33 _ _ _ fact461 fact458 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact472 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ _ fact469 fact454 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact473 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact474 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact475 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic39 _ _ _ fact464 fact474 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact476 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact475 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact477 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact478 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact437 fact459 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact479 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact480 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact479 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact481 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ _ fact468 fact463 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact482 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact483 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact484 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic45 _ _ _ _ fact437 fact444 fact463 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact485 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact486 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact485 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact487 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact488 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact489 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact490 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact491 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact492 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact493 : T2Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact494 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ _ fact491 fact493 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact495 : T1Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact493 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact496 : R0Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact497 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ _ fact494 fact496 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact498 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact499 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact500 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact501 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic44 _ _ _ fact498 fact500 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact502 : ¬(CountablyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic16 _ _ _ fact491 fact486 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact503 : FirstCountableTopology TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact488 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompleteErdos)))
theorem fact504 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic46 _ _ _ fact498 fact500 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact505 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact506 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic0 _ _ fact501 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact507 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact508 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact509 : ¬(SeqCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic5 _ _ _ fact488 fact486 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact510 : T0Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact511 : T25Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact512 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic47 _ _ _ _ fact493 fact498 fact499 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact513 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact514 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact515 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ _ fact247 fact248 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact516 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact515 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact517 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact513 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact518 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact519 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact520 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact521 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact522 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic39 _ _ _ fact247 fact521 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact523 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact524 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact525 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact526 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact527 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact528 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact527 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact529 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact514 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact530 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact531 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ _ fact247 fact248 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact532 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact248 fact296 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact533 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact534 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact535 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact518 fact523 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact536 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact537 : T25Space TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact288 fact532 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact538 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact528 fact529 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact539 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact540 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact541 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact540 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition542 : Nonempty TopologyByExample.LeftRay := by
  have h916 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h916
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition543 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h918 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h918
theorem fact544 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h917 : Nonempty TopologyByExample.LeftRay := condition542
  have _h919 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact541 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact545 : ¬(CompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact544 («conditional_rule.countable-power-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact546 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact547 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h924 : Nonempty TopologyByExample.LeftRay := condition542
  propLogic40 _ _ fact546 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact548 : ¬(CompletelyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic17 _ _ fact547 («conditional_rule.countable-power-completely-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact549 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact550 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact551 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic12 _ _ _ fact549 fact550 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact552 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact553 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact554 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h935 : Nonempty TopologyByExample.LeftRay := condition542
  have _h936 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact553 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact555 : ¬(CompletelyRegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact554 («conditional_rule.countable-power-completely-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact556 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact557 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact558 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact559 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic49 _ _ _ fact557 fact558 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact560 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact556 fact559 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact561 : SeqCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic15 _ _ fact560 («conditional_rule.countable-power-sequentially-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact562 : CountablyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic4 _ _ fact561 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact563 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact564 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact565 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact563 fact564 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact566 : ExtremallyDisconnected (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic50 _ _ fact565 («conditional_rule.countable-power-extremally-disconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact567 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h953 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic40 _ _ fact539 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact568 : ¬(LindelofSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic17 _ _ fact567 («conditional_rule.countable-power-lindelof» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact569 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact570 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact571 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact572 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact570 fact571 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact573 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact574 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact573 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact575 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact576 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact575 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact577 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact574 fact576 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact578 : LocallyConnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic51 _ _ _ fact572 fact577 («conditional_rule.countable-power-locally-connected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact579 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact580 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact579 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact581 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h978 : Nonempty TopologyByExample.LeftRay := condition542
  have _h979 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact580 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact582 : ¬(TopologicalSpace.MetrizableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact581 («conditional_rule.countable-power-metrizable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact583 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact584 : NormalSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact583 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact585 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact563 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact586 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic49 _ _ _ fact584 fact585 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact587 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact588 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic49 _ _ _ fact587 fact575 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact589 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact586 fact588 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact590 : TopologyByExample.UltraconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic15 _ _ fact589 («conditional_rule.countable-power-ultraconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact591 : NormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact592 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact593 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1000 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic40 _ _ fact592 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact594 : ¬(PerfectlyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic17 _ _ fact593 («conditional_rule.countable-power-perfectly-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact595 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1005 : Nonempty TopologyByExample.LeftRay := condition542
  have _h1006 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact552 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact596 : ¬(RegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact595 («conditional_rule.countable-power-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact597 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact598 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1013 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic40 _ _ fact597 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact599 : ¬(SecondCountableTopology (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact598 («conditional_rule.countable-power-second-countable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact600 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact601 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact602 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact601 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact603 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact600 fact602 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact604 : TopologicalSpace.SeparableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic15 _ _ fact603 («conditional_rule.countable-power-separable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact605 : ¬(SigmaCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic21 _ _ fact544 («conditional_rule.countable-power-sigma-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact606 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact558 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact607 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact549 fact606 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact608 : T0Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic15 _ _ fact607 («conditional_rule.countable-power-t0» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact609 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1032 : Nonempty TopologyByExample.LeftRay := condition542
  have _h1033 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact550 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact610 : ¬(T1Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact609 («conditional_rule.countable-power-t1» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact611 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1038 : Nonempty TopologyByExample.LeftRay := condition542
  have _h1039 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact579 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact612 : ¬(T2Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact611 («conditional_rule.countable-power-t2» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact613 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact614 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1046 : Nonempty TopologyByExample.LeftRay := condition542
  have _h1047 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact613 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact615 : ¬(TotallyDisconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact614 («conditional_rule.countable-power-totally-disconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact616 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact617 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1054 : Nonempty TopologyByExample.LeftRay := condition542
  have _h1055 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact616 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact618 : ¬(TotallySeparatedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact617 («conditional_rule.countable-power-totally-separated» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact619 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact620 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1062 : Nonempty TopologyByExample.LeftRay := condition542
  have _h1063 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact619 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact621 : ¬(T25Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact620 («conditional_rule.countable-power-urysohn» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact622 : ¬(WeaklyLocallyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic21 _ _ fact544 («conditional_rule.countable-power-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact623 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ _ fact549 fact616 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact624 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1072 : Nonempty TopologyByExample.LeftRay := condition542
  have _h1073 : Nonempty TopologyByExample.PosetTwoZeros := condition543
  propLogic48 _ _ _ fact623 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact625 : ¬(ZeroDimensionalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic14 _ _ fact624 («conditional_rule.countable-power-zero-dimensional» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact626 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_sigmaCompactSpace
theorem fact627 : ¬(CompactSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact626 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact628 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace
theorem fact629 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedRadius)))
theorem fact630 : T25Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact629 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedRadius)))
theorem fact631 : T2Space TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact630 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedRadius)))
theorem fact632 : T1Space TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact631 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedRadius)))
theorem fact633 : R0Space TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DeletedRadius)))
theorem fact634 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_semiregularSpace
theorem fact635 : ¬(RegularSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedRadius)))
theorem fact636 : ¬(CompletelyRegularSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact635 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact637 : ¬(NormalSpace TopologyByExample.DeletedRadius) :=
  propLogic46 _ _ _ fact633 fact636 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact638 : ¬(CompletelyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact639 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace
theorem fact640 : PreconnectedSpace TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact639 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact641 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_pseudocompactSpace
theorem fact642 : ¬(CountablyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact641 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedRadius)))
theorem fact643 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.separableSpace
theorem fact644 : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_secondCountableTopology
theorem fact645 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedRadius) :=
  propLogic44 _ _ _ fact643 fact644 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact646 : ¬(DiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedRadius)))
theorem fact647 : FirstCountableTopology TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition648 : Nonempty TopologyByExample.DeletedRadius := by
  have h1105 : Nonempty TopologyByExample.DeletedRadius := inferInstance
  exact h1105
theorem fact649 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedRadius :=
  have _h1106 : Nonempty TopologyByExample.DeletedRadius := condition648
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedRadius)))
theorem fact650 : ¬(IndiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact651 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.metacompactSpace
theorem fact652 : LindelofSpace TopologyByExample.DeletedRadius :=
  propLogic52 _ _ _ fact643 fact651 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.DeletedRadius)))
theorem fact653 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.locallyArcConnectedSpace
theorem fact654 : LocallyPathConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact653 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact655 : LocallyConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact654 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact656 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic0 _ _ fact638 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact657 : ¬(SeqCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic0 _ _ fact642 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact658 : T0Space TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedRadius)))
theorem fact659 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedRadius) :=
  propLogic8 _ _ _ fact640 fact646 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact660 : ¬(TotallySeparatedSpace TopologyByExample.DeletedRadius) :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedRadius)))
theorem fact661 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic8 _ _ _ fact652 fact626 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact662 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedRadius) :=
  propLogic8 _ _ _ fact640 fact650 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact663 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact664 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1133 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1133
  have h1134 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1133
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1134
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1133
    let h_infinite := h1134
    exact (Infinite.not_finite))
theorem fact665 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ fact663 fact664 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact666 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact667 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact666 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact668 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact664 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact669 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ fact663 fact668 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact670 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1145 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1145
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1145
    exact (not_countable))
theorem fact671 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic46 _ _ _ fact663 fact670 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact672 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic16 _ _ _ fact663 fact670 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact673 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact674 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic46 _ _ _ fact673 fact665 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact675 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact676 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact675 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact677 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact675 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact678 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact677 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition679 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h1164 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1164
  have h1165 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1164
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1165
  have h1163 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1164
    let h_infinite := h1165
    exact (inferInstance))
  exact h1163
theorem fact680 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h1166 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition679
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact681 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact682 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact683 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact684 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact682 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact685 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact673 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact686 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact669 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact687 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact675 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact688 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact689 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic31 _ _ _ fact688 fact670 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact690 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact671 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact691 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ _ fact675 fact665 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact692 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact681 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact693 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact688 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact694 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic22 _ _ _ fact666 fact693 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact695 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact696 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ _ fact693 fact687 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact697 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact698 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact699 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1203 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1202 : CompactSpace TopologyByExample.DoubleArrow := propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact698 h1203
    exact h1202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact700 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1206 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h1205 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic3 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact698 h1206
    exact h1205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact701 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1207 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h1204 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic4 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact700 h1207
    exact h1204
theorem fact702 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact703 : T2Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact702 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact704 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact699 fact703 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact705 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact704 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact706 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact707 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact706 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact708 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact699 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact709 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact710 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic44 _ _ _ fact706 fact709 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact711 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact710 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact712 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact713 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact714 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1223 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1222 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic53 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact699 fact700 fact712 h1223
    exact h1222
theorem fact715 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact713 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact716 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact702 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact717 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic46 _ _ _ fact716 fact711 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact718 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact716 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact719 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic16 _ _ _ fact718 fact711 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact720 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact699 fact703 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact721 : T1Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact703 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact722 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic54 _ _ _ _ _ fact714 fact707 fact720 fact721 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact723 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact699 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact724 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ _ fact703 fact723 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact725 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1245 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1244 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic9 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact700 fact708 h1245
    exact h1244
theorem fact726 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact699 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact727 : T0Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact721 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact728 : T25Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact702 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact729 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic55 _ _ _ _ fact703 fact716 fact723 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact730 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact731 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1258 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1258
  have h1259 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1258
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1259
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1258
    let h_infinite := h1259
    exact (Infinite.not_finite))
theorem fact732 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact730 fact731 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition733 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1262 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1262
  have h1263 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1262
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1263
  have h1261 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1262
    let h_infinite := h1263
    exact (inferInstance))
  exact h1261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition734 : Nonempty (WithTopology Bool ⊤) := by
  have h1266 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1266
  have h1265 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1266
    exact (inferInstance))
  exact h1265
theorem fact735 : ¬(CompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1264 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1267 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic48 _ _ _ fact732 («conditional_rule.product-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact736 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact737 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact736 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact738 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact739 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact738 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact740 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact739 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact741 : CompletelyRegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic7 _ _ _ fact737 fact740 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact742 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact731 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact743 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact730 fact742 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact744 : ¬(PreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1283 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1284 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic48 _ _ _ fact743 («conditional_rule.product-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact745 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact746 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ _ fact745 fact732 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact747 : ¬(CountablyCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1291 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic40 _ _ fact746 («conditional_rule.product-countably-compact-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact748 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact749 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact748 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact750 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact751 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact750 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact752 : FirstCountableTopology TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic7 _ _ _ fact749 fact751 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact753 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1306 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1306
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1306
    exact (not_countable))
theorem fact754 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic16 _ _ _ fact730 fact753 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact755 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact754 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact756 : ¬(LindelofSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1309 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic40 _ _ fact755 («conditional_rule.product-lindelof-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact757 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact758 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact738 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact759 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact758 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact760 : LocallyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic7 _ _ _ fact757 fact759 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact761 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact762 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact761 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact763 : LocallyPathConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic7 _ _ _ fact762 fact758 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact764 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact738 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact765 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact766 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1332 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1332
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1332
    exact (not_subsingleton X))
theorem fact767 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact765 fact766 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact768 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic31 _ _ _ fact764 fact767 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact769 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact768 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact770 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1336 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1337 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic56 _ _ _ fact769 («conditional_rule.product-metrizable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact771 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact748 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact772 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact773 : ParacompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic57 _ _ _ fact771 fact772 («conditional_rule.product-paracompact-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact774 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact743 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact775 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1347 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1348 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic48 _ _ _ fact774 («conditional_rule.product-path-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact776 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact737 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact777 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact740 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact778 : RegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic7 _ _ _ fact776 fact777 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact779 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact780 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic31 _ _ _ fact779 fact753 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact781 : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1361 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic40 _ _ fact780 («conditional_rule.product-second-countable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact782 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic46 _ _ _ fact730 fact753 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact783 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact782 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact784 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1368 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic40 _ _ fact783 («conditional_rule.product-separable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact785 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact755 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact786 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1373 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1374 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic48 _ _ _ fact785 («conditional_rule.product-sigma-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact787 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact738 fact766 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact788 : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1379 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1380 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic56 _ _ _ fact787 («conditional_rule.product-t0» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact789 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact787 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact790 : ¬(T1Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1385 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1386 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic56 _ _ _ fact789 («conditional_rule.product-t1» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact791 : ¬(T2Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1389 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1390 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic56 _ _ _ fact768 («conditional_rule.product-t2» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact792 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact738 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact793 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact738 fact766 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact794 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact792 fact793 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact795 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1399 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1400 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic56 _ _ _ fact794 («conditional_rule.product-totally-disconnected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact796 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact797 : ¬(TotallySeparatedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1405 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1406 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic56 _ _ _ fact796 («conditional_rule.product-totally-separated» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact798 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact799 : ¬(T25Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1411 : Nonempty (WithDiscreteTopology ℝ) := condition733
  have _h1412 : Nonempty (WithTopology Bool ⊤) := condition734
  propLogic56 _ _ _ fact798 («conditional_rule.product-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact800 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact801 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact772 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact802 : WeaklyLocallyCompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic7 _ _ _ fact800 fact801 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact803 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact730 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact804 : ZeroDimensionalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic7 _ _ _ fact803 fact739 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact805 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact806 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact807 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact808 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact807 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact809 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact810 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic58 _ _ _ fact809 fact806 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact811 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact810 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact812 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact813 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact812 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact814 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact815 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact816 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact815 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact817 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic59 _ _ fact806 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact818 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact819 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact818 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact820 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact821 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact820 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact822 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact823 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition824 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h1443 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h1443
theorem fact825 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1444 : Nonempty TopologyByExample.EverywhereDoubledLine := condition824
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact826 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact827 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic46 _ _ _ fact826 fact805 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact828 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact829 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact830 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact826 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact831 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact830 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact832 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic31 _ _ _ fact815 fact805 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact833 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact834 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact821 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact835 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact828 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact836 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact837 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact828 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact838 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact839 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact840 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic8 _ _ _ fact816 fact838 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact841 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact832 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact842 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact832 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact843 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact844 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic8 _ _ _ fact816 fact827 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact845 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1482 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1482
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1482
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact846 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact845 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact847 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h1485 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1485
  have h1486 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1485
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1486
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1485
    let h_infinite := h1486
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact848 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact847 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact849 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1492 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1492
  have h1493 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1492
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1493
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1492
    let h_infinite := h1493
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact850 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact849 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact851 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact848 fact850 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact852 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact853 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact847 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact854 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact855 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact854 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact856 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact857 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact858 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic49 _ _ _ fact848 fact857 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact859 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic59 _ _ fact847 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact860 : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic44 _ _ _ fact858 fact859 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact861 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact862 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact861 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact863 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact852 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition864 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h1516 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1516
theorem fact865 : TopologyByExample.HasClosedPoint (OnePoint (WithDiscreteTopology ℝ)) :=
  have _h1517 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition864
  propLogic4 _ _ fact857 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact866 : SigmaCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact852 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact867 : LindelofSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact868 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact854 fact846 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact869 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact868 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact870 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact845 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact871 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact852 fact856 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact872 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact856 fact851 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact873 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact863 fact845 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact874 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact855 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact875 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact845 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact876 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact862 fact870 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact877 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact878 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact857 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact879 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact854 fact878 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact880 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact878 fact874 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact881 : WeaklyLocallyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact852 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact882 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact883 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact884 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact885 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact886 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic58 _ _ _ fact884 fact885 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact887 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic40 _ _ fact886 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact888 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic32 _ _ _ fact887 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact889 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact890 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact891 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ _ fact889 fact890 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact892 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ _ fact891 fact890 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact893 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact894 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact895 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 _ _ _ _ fact893 fact894 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact896 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact892 fact895 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact897 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact898 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact897 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact899 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact900 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact899 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact901 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact898 fact900 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact902 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact898 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact903 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact900 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact904 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact902 fact903 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact905 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact906 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic32 _ _ _ fact905 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact907 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic31 _ _ _ fact898 fact882 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact908 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact907 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact909 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact910 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact909 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact911 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic55 _ _ _ _ fact889 fact910 fact890 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact912 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact913 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic44 _ _ _ fact911 fact912 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact914 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact913 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact915 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact910 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact916 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact912 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact917 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact916 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact918 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic16 _ _ _ fact915 fact917 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact919 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact918 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact920 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact916 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact921 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact922 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 _ _ _ _ fact893 fact894 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact923 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact921 fact922 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact924 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact912 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact925 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 _ _ _ _ fact893 fact894 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact926 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact891 fact925 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact927 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact928 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact927 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact929 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact928 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact930 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact931 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ fact884 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact932 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact930 fact931 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact933 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact897 fact899 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact934 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact907 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact935 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact934 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact936 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact937 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact938 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact939 : T0Space TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact938 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact940 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ fact939 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact941 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact937 fact940 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact942 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact889 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact943 : T1Space TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact893 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact944 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ fact943 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact945 : T1Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact942 fact944 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact946 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact893 fact894 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact947 : T2Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact889 fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact948 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ fact938 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact949 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic49 _ _ _ fact948 fact944 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact950 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact910 fact949 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact951 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact952 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact953 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic55 _ _ _ _ fact893 fact952 fact894 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact954 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic57 _ _ _ fact953 fact894 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact955 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic22 _ _ _ fact954 fact940 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact956 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact909 fact955 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact957 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact958 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic42 _ _ _ fact893 fact894 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact959 : T25Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact957 fact958 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact960 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact961 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact960 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact962 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact890 fact961 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact963 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic60 _ _ _ fact911 fact954 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact964 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact965 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact966 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact967 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact968 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact967 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact969 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact970 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact971 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ _ fact969 fact970 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact972 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic31 _ _ _ fact971 fact966 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact973 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact968 fact972 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact974 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact975 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact969 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact976 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic16 _ _ _ fact975 fact966 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact977 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic46 _ _ _ fact967 fact976 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact978 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact979 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ _ fact964 fact970 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact980 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic16 _ _ _ fact979 fact978 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact981 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact982 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact967 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact983 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic49 _ _ _ fact969 fact970 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact984 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic16 _ _ _ fact983 fact978 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact985 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact977 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact986 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact981 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact987 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact969 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact988 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact969 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact989 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact970 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact990 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact991 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h1728 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1728
  (by
    let X := ℕ
    let h_infinite := h1728
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact992 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact991 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact993 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1732 : Countable ℕ := inferInstance
  let : Countable ℕ := h1732
  have h1733 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1733
  (by
    let X := ℕ
    let h_countable := h1732
    let h_infinite := h1733
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact994 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact993 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact995 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic12 _ _ _ fact992 fact994 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact996 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact995 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact997 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic14 _ _ fact996 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact998 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact990 fact997 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition999 : Nonempty (CofiniteTopology ℕ) := by
  have h1742 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1742
  have h1741 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1742
    exact (inferInstance))
  exact h1741
theorem fact1000 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1743 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1001 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact990 fact1000 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1002 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1003 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact990 fact1002 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1004 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1754 : Countable ℕ := inferInstance
  let : Countable ℕ := h1754
  (by
    let X := ℕ
    let h_countable := h1754
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1005 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1006 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1005 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1007 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact990 fact1006 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1008 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1009 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1008 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1010 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ fact990 fact1009 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1011 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1767 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1767
  (by
    let X := ℕ
    let h_infinite := h1767
    exact (inferInstance))
theorem fact1012 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic39 _ _ _ fact1011 fact993 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1013 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic14 _ _ fact1012 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1014 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic64 _ _ _ fact990 fact1013 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1015 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1774 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℕ)))
theorem fact1016 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic64 _ _ _ fact990 fact1015 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1017 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic1 _ _ fact1016 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1018 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1019 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ fact990 fact1018 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1020 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1784 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1021 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic64 _ _ _ fact990 fact1020 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1022 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1023 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1022 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1024 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ fact990 fact1023 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1025 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1026 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ fact990 fact1025 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1027 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ fact990 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1028 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic0 _ _ fact1027 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1029 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1030 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ fact990 fact1029 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1031 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact1030 fact1016 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1032 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic0 _ _ fact1031 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1033 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1034 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h1810 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h1810
theorem fact1035 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h1811 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition1034
  propLogic4 _ _ fact1033 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1036 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1037 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1038 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1037 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1039 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1040 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic8 _ _ _ fact1038 fact1039 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1041 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic66 _ _ _ _ fact1036 fact1033 fact1040 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1042 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic1 _ _ fact1041 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1043 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic61 _ _ _ fact1035 fact1042 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1044 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact1033 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1045 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1046 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1045 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1047 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1048 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1047 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1049 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic13 _ _ _ fact1046 fact1048 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1050 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic44 _ _ _ fact1044 fact1049 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1051 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic61 _ _ _ fact1035 fact1050 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1052 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact1046 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1053 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic62 _ _ _ fact1035 fact1052 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1054 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic62 _ _ _ fact1035 fact1038 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1055 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic61 _ _ _ fact1035 fact1039 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1056 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1045 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1057 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic63 _ _ _ fact1035 fact1056 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1058 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic49 _ _ _ fact1036 fact1033 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1059 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic10 _ _ _ fact1058 fact1048 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1060 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic39 _ _ _ fact1052 fact1059 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1061 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic64 _ _ _ fact1035 fact1060 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1062 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1036 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1063 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic2 _ _ _ fact1062 fact1040 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1064 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic64 _ _ _ fact1035 fact1063 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1065 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic1 _ _ fact1064 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1066 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic64 _ _ _ fact1035 fact1041 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1067 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic64 _ _ _ fact1035 fact1059 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1068 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic64 _ _ _ fact1035 fact1040 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1069 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1039 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1070 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic64 _ _ _ fact1035 fact1069 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1071 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1036 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1072 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic63 _ _ _ fact1035 fact1071 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1073 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic49 _ _ _ fact1037 fact1036 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1074 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic63 _ _ _ fact1035 fact1073 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1075 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic65 _ _ fact1035 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1076 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic0 _ _ fact1075 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1077 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1037 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1078 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic63 _ _ _ fact1035 fact1077 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1079 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic46 _ _ _ fact1078 fact1064 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1080 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic65 _ _ fact1035 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1081 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic1 _ _ fact1080 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1082 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1083 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1084 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic65 _ _ fact1035 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1085 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact1086 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact1087 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact1086 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1088 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic13 _ _ _ fact1085 fact1087 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact1089 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact1090 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact1091 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact1092 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1091 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1093 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1092 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1094 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact1095 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1096 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1097 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact1089 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1098 : FirstCountableTopology TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.firstCountableTopology
theorem fact1099 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1100 : Nonempty TopologyByExample.IntegerBroom := by
  have h1915 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1915
theorem fact1101 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h1916 : Nonempty TopologyByExample.IntegerBroom := condition1100
  propLogic6 _ _ _ fact1089 fact1099 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact1102 : LindelofSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact1085 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.IntegerBroom)))
theorem fact1103 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact1104 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1105 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1092 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1106 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1107 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact1090 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1108 : SecondCountableTopology TopologyByExample.IntegerBroom :=
  propLogic49 _ _ _ fact1085 fact1098 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.IntegerBroom)))
theorem fact1109 : TopologicalSpace.SeparableSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact1085 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.IntegerBroom)))
theorem fact1110 : SeqCompactSpace TopologyByExample.IntegerBroom :=
  propLogic6 _ _ _ fact1089 fact1094 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1111 : SigmaCompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact1089 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1112 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic67 _ _ _ _ fact1085 fact1106 fact1107 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1113 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact1089 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1114 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic46 _ _ _ fact1113 fact1092 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1115 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact1112 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact1116 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact1117 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact1118 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact1093 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1119 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact1120 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1119 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1121 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact1122 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1123 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1124 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact1125 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1124 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1126 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact1127 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact1128 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic33 _ _ _ fact1123 fact1127 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1129 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1130 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1129 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1131 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1132 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact1131 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1133 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h1963 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h1963
theorem fact1134 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h1964 : Nonempty TopologyByExample.NovakSpace.Carrier := condition1133
  propLogic4 _ _ fact1132 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1135 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact1121 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1136 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact1122 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1137 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact1138 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic10 _ _ _ fact1136 fact1137 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1139 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic49 _ _ _ fact1126 fact1131 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1140 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1141 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic46 _ _ _ fact1140 fact1125 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1142 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic6 _ _ _ fact1126 fact1131 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1143 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact1142 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1144 : ¬(LocallyPathConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic16 _ _ _ fact1143 fact1125 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1145 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact1138 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1146 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact1136 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1147 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact1148 : T0Space TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact1132 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1149 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact1137 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1150 : T25Space TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact1139 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1151 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic49 _ _ _ fact1126 fact1146 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1152 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1153 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1154 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1153 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1155 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ _ fact1152 fact1154 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1156 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1157 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1158 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2001 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h2000 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic4 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1157 h2001
    exact h2000
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1159 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2005 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h2004 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1157 h2005
    exact h2004
theorem fact1160 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1161 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact1159 fact1160 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1162 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact1161 fact1160 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1163 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1164 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic68 _ _ _ fact1152 fact1154 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact1165 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic69 _ _ _ _ fact1163 fact1164 fact1154 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1166 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1167 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1168 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1167 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1169 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1168 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1170 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1171 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1172 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1171 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1173 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1174 : Nonempty TopologyByExample.OmegaOne := by
  have h2023 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h2023
theorem fact1175 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h2024 : Nonempty TopologyByExample.OmegaOne := condition1174
  propLogic4 _ _ fact1163 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1176 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic31 _ _ _ fact1168 fact1156 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1177 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic46 _ _ _ fact1152 fact1172 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1178 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic49 _ _ _ fact1152 fact1163 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1179 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic46 _ _ _ fact1178 fact1172 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1180 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact1159 fact1177 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1181 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1158 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1182 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact1159 fact1155 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1183 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1166 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1184 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1183 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1185 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2045 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h2044 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic9 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1157 fact1168 h2045
    exact h2044
theorem fact1186 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1176 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1187 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1152 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1188 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic55 _ _ _ _ fact1159 fact1178 fact1160 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1189 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic22 _ _ _ fact1188 fact1187 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1190 : T25Space TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact1187 fact1161 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1191 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Appert)))
theorem fact1192 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1193 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact1192 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact1194 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic15 _ _ fact1193 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1195 : Nonempty TopologyByExample.Appert := by
  have h2063 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h2063
theorem fact1196 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2064 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1197 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.Appert)))
theorem fact1198 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1199 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1200 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1201 : T2Space TopologyByExample.Appert :=
  propLogic4 _ _ fact1200 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact1202 : T1Space TopologyByExample.Appert :=
  propLogic4 _ _ fact1201 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact1203 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic6 _ _ _ fact1199 fact1202 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact1204 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact1205 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact1204 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1206 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic16 _ _ _ fact1203 fact1205 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1207 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact1206 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1208 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic14 _ _ fact1207 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1209 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1210 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1211 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1200 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1212 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic46 _ _ _ fact1211 fact1205 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1213 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic14 _ _ fact1212 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1214 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1215 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic14 _ _ fact1214 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1216 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2099 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.Appert)))
theorem fact1217 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.Appert)))
theorem fact1218 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1219 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2106 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1220 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2109 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.Appert)))
theorem fact1221 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact1207 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1222 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic14 _ _ fact1221 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Appert)))
theorem fact1223 : Countable TopologyByExample.Appert := inferInstance
theorem fact1224 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact1223 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact1225 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic15 _ _ fact1224 («conditional_rule.open-extension-separable» (X := (TopologyByExample.Appert)))
theorem fact1226 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1227 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1228 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact1192 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1229 : T0Space TopologyByExample.Appert :=
  propLogic3 _ _ fact1228 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1230 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic15 _ _ fact1229 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Appert)))
theorem fact1231 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2130 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Appert)))
theorem fact1232 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2133 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Appert)))
theorem fact1233 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2136 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1234 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2139 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.Appert)))
theorem fact1235 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2142 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1236 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1237 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h2147 : Nonempty TopologyByExample.Appert := condition1195
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact1238 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1239 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h2150 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h2150
theorem fact1240 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2151 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic70 _ _ fact1238 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1241 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1242 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1243 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1242 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1244 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1243 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1245 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ _ fact1244 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1246 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2162 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1247 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1248 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1249 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1250 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1249 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1251 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ _ fact1250 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1252 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1253 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1254 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact1255 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ _ fact1254 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1256 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact1257 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact1249 fact1256 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1258 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1257 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1259 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact1238 fact1258 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1260 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic14 _ _ fact1259 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1261 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2187 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1262 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1263 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1264 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2194 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1265 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2197 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1266 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ _ fact1249 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1267 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1249 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1268 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ _ fact1267 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1269 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1270 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1271 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1238 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1272 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1271 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1273 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ _ fact1272 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1274 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2216 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1275 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2219 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1276 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2222 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1277 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2225 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1278 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2228 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1279 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1280 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2233 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1281 : Countable (CofiniteTopology ℕ) :=
  have h2238 : Countable ℕ := inferInstance
  let : Countable ℕ := h2238
  (by
    let X := ℕ
    let h_countable := h2238
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1282 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1283 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic49 _ _ _ fact1281 fact1282 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1284 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2241 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic70 _ _ fact1283 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1285 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
theorem fact1286 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℕ)))
theorem fact1287 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1288 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1289 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2252 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact1290 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1291 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1004 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1292 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1293 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1282 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1294 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1293 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1295 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2265 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact1296 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2268 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact1297 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2271 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1298 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2274 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℕ)))
theorem fact1299 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2277 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1300 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h2280 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1301 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact1302 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact1303 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic22 _ _ _ fact1301 fact1302 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1304 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact1303 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1305 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1244 fact1304 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1306 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic15 _ _ fact1305 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1307 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h2292 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2292
  have h2291 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h2291
theorem fact1308 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2293 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1307
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1309 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact1310 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1250 fact1309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1311 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic15 _ _ fact1310 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1312 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1313 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1314 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact1315 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact1314 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1316 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact1315 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1317 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1254 fact1316 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1318 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic15 _ _ fact1317 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1319 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic48 _ _ _ fact1259 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1320 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic14 _ _ fact1319 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1321 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1322 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2318 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1307
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1323 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2321 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1307
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1324 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact1325 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ _ _ fact1324 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1326 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic14 _ _ fact1325 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1327 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact1328 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1267 fact1327 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1329 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic15 _ _ fact1328 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1330 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1331 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1332 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1333 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1334 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1333 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1335 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1244 fact1334 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1336 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic15 _ _ fact1335 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1337 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := by
  have h2345 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2345
  have h2344 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := inferInstance
  exact h2344
theorem fact1338 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2346 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1337
  propLogic27 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1339 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1340 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1341 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1342 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic56 _ _ _ fact1341 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1343 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic14 _ _ fact1342 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1344 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1345 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1346 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1347 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1346 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1348 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1254 fact1347 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1349 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic15 _ _ fact1348 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1350 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1259 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1351 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic14 _ _ fact1350 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1352 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1353 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1354 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2375 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1337
  propLogic27 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1355 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2378 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1337
  propLogic27 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1356 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact1341 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1357 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic56 _ _ _ fact1356 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1358 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic14 _ _ fact1357 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1359 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1360 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1267 fact1359 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1361 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic15 _ _ fact1360 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1362 : SeqCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1363 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1364 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1365 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1366 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1365 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1367 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1368 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2399 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2398 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic4 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1367 h2399
    exact h2398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1369 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2403 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2402 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1367 h2403
    exact h2402
theorem fact1370 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1371 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1369 fact1370 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1372 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1371 fact1370 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1373 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1374 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1373 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1375 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1376 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1377 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1378 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1377 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1379 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1380 : T1Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1369 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1381 : Nonempty TopologyByExample.OpenLongRay := by
  have h2413 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2413
theorem fact1382 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2414 : Nonempty TopologyByExample.OpenLongRay := condition1381
  propLogic4 _ _ fact1380 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1383 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1384 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1385 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1386 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ fact1376 fact1385 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1387 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1388 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1387 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1389 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1388 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1390 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1391 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1392 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1375 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1393 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1392 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1394 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1365 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1395 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1386 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1396 : T0Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1380 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1397 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact1374 fact1378 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1398 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1397 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1399 : T25Space TopologyByExample.OpenLongRay :=
  propLogic9 _ _ _ fact1396 fact1371 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1400 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact1374 fact1384 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1401 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact1156 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1402 : Nonempty (WithTopology (ℕ) ⊤) := by
  have h2450 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2450
  have h2449 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2450
    exact (inferInstance))
  exact h2449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1403 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h2452 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h2452
theorem fact1404 : ¬(CompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2451 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2453 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic56 _ _ _ fact1401 («conditional_rule.product-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1405 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1406 : ¬(CompletelyNormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2456 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  propLogic40 _ _ fact1405 («conditional_rule.product-completely-normal-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1407 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1408 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1407 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1409 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1408 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1410 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact1162 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1411 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ _ fact1409 fact1410 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1412 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1413 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact1185 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1414 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1413 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1415 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic72 _ _ _ _ _ fact1412 fact1414 («conditional_rule.product-countably-compact-compact-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1416 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic17 _ _ fact1176 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1417 : ¬(LindelofSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2477 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  propLogic40 _ _ fact1416 («conditional_rule.product-lindelof-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1418 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1409 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1419 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1420 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1421 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1414 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1422 : NormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic73 _ _ _ _ _ _ _ _ _ _ _ fact1412 fact1418 fact1419 fact1420 fact1421 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1423 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact1161 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1424 : RegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ _ fact1418 fact1423 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1425 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1426 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic49 _ _ _ fact1412 fact1425 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1427 : SeqCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ _ fact1426 fact1413 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1428 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1156 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1429 : ¬(SigmaCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2497 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2498 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic56 _ _ _ fact1428 («conditional_rule.product-sigma-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1430 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2503 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2503
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2503
    exact (not_subsingleton X))
theorem fact1431 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1407 fact1430 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1432 : ¬(T0Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2505 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2506 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic48 _ _ _ fact1431 («conditional_rule.product-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1433 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1431 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1434 : ¬(T1Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2511 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2512 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic48 _ _ _ fact1433 («conditional_rule.product-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1435 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1407 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1436 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic13 _ _ _ fact1425 fact1430 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1437 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic31 _ _ _ fact1435 fact1436 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1438 : ¬(T2Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2521 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2522 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic48 _ _ _ fact1437 («conditional_rule.product-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1439 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1407 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1440 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.BasicSeparation.indiscreteNat_not_finite
theorem fact1441 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic33 _ _ _ fact1412 fact1440 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact1442 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1439 fact1441 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1443 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2531 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2532 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic48 _ _ _ fact1442 («conditional_rule.product-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1444 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1437 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1445 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2537 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2538 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic48 _ _ _ fact1444 («conditional_rule.product-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1446 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1437 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1447 : ¬(T25Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2543 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2544 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic48 _ _ _ fact1446 («conditional_rule.product-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1448 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1156 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1449 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2549 : Nonempty (WithTopology (ℕ) ⊤) := condition1402
  have _h2550 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1403
  propLogic56 _ _ _ fact1448 («conditional_rule.product-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1450 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact1188 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1451 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ _ fact1408 fact1450 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1452 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1453 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1454 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1452 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1455 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1454 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1456 : ¬(∀ s : Set TopologyByExample.RadialPlane, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic59 _ _ fact1453 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1457 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_frechetUrysohnSpace
theorem fact1458 : ¬(FirstCountableTopology TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1457 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1459 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1460 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1459 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1461 : ¬(LindelofSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1456 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialPlane)))
theorem fact1462 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1463 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1462 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1464 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1463 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1465 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1466 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1465 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1467 : ¬(SecondCountableTopology TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1458 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialPlane)))
theorem fact1468 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1469 : ¬(SigmaCompactSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1461 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialPlane)))
theorem fact1470 : T25Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1460 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1471 : T2Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1470 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1472 : T1Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1471 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
theorem fact1473 : T0Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1472 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1474 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ _ fact1471 fact1466 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1475 : SigmaCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact960 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1476 : LindelofSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1475 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1477 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic58 _ _ _ fact884 fact885 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1478 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1477 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1479 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact953 fact1478 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1480 : ¬(LocallyConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic40 _ _ fact1479 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1481 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1479 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1482 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic40 _ _ fact1481 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1483 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1484 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic40 _ _ fact1478 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1485 : ¬(SecondCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1486 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1487 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1486 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1488 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1489 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1488 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1490 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1491 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1492 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1491 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1493 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1494 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1493 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1495 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1496 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1486 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1497 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1498 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1499 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1498 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1500 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2623 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2623
theorem fact1501 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2624 : Nonempty TopologyByExample.RealsContinuumPower := condition1500
  propLogic4 _ _ fact1499 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1502 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1490 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1503 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic10 _ _ _ fact1502 fact1488 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1504 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1505 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1504 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1506 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1495 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1507 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1497 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1508 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic46 _ _ _ fact1498 fact1488 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1509 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1489 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1510 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1497 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1511 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1512 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic46 _ _ _ fact1498 fact1506 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1513 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1499 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1514 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic8 _ _ _ fact1492 fact1496 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1515 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1514 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1516 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic9 _ _ _ fact1513 fact1502 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1517 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic8 _ _ _ fact1505 fact1508 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1518 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1256 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1519 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1518 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1520 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1242 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1521 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1242 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1522 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact1520 fact1521 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1523 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1271 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1524 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact1522 fact1523 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1525 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1334 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1526 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1527 : R0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1526 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1528 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic7 _ _ _ fact1525 fact1527 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1529 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1524 fact1528 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1530 : Nonempty TopologyByExample.CountableBouquet := by
  have h2678 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h2678
theorem fact1531 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2677 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  have _h2679 : Nonempty TopologyByExample.CountableBouquet := condition1530
  propLogic27 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1532 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1249 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1533 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact1532 fact1518 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1534 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1533 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1535 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1243 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1536 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1333 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1537 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1535 fact1536 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1538 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1539 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1538 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1540 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1532 fact1539 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1541 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1522 fact1525 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1542 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2700 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1239
  have _h2701 : Nonempty TopologyByExample.CountableBouquet := condition1530
  propLogic27 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1543 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1243 fact1333 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1544 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1242 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1545 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1528 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1546 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1544 fact1545 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1547 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact1242 fact1518 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1548 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1547 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1549 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1256 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1550 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact1532 fact1256 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1551 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1550 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1552 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact232 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1553 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact236 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1554 : RegularSpace TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact256 fact295 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1555 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact1554 fact295 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1556 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact1555 fact516 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1557 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact400 fact1556 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1558 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact404 fact245 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1559 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact406 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1560 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact265 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1561 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1562 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1561 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1563 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1562 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1564 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact1563 fact528 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1565 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact411 fact1564 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1566 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact413 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1567 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact416 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1568 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact235 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1569 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact415 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1570 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact1554 fact532 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1571 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact418 fact1570 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1572 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact419 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1573 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact420 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1574 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact282 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1575 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact285 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1576 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact423 fact289 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1577 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact257 fact249 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1578 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact424 fact1577 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1579 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact256 fact248 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1580 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact425 fact1579 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1581 : T25Space TopologyByExample.LongRay :=
  propLogic9 _ _ _ fact287 fact1554 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1582 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact1581 fact537 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1583 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact432 fact1582 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1584 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1585 : CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1584 fact247 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1586 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact996 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1587 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1584 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1588 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1587 fact519 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1589 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact252 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1590 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1591 : LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1590 fact525 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1592 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1008 fact528 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1593 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact1012 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1594 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact995 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1595 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1596 : TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1022 fact534 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1597 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact521 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1598 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1584 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1599 : SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1598 fact524 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1600 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1293 fact288 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1601 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1584 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1602 : WeaklyLocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1601 fact296 («conditional_rule.sum-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1603 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1604 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1603 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1605 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact514 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1606 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1607 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2828 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2827 : T2Space TopologyByExample.LongLine := propLogic3 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1606 h2828
    exact h2827
theorem fact1608 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1609 : RegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1607 fact1608 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1610 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1609 fact1608 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1611 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact516 fact1610 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1612 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1613 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1612 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1614 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact519 fact1613 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1615 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1613 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1616 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact520 fact1615 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1617 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact252 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1618 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic31 _ _ _ fact1613 fact1603 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1619 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1618 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1620 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1621 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1620 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1622 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1621 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1623 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact528 fact1622 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1624 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact527 fact1621 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1625 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact530 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1626 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2859 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2858 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1606 h2859
    exact h2858
theorem fact1627 : NormalSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1626 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1628 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact531 fact1627 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1629 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact529 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1630 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact532 fact1609 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1631 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1632 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1633 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1632 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1634 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1633 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1635 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact521 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1636 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1618 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1637 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1636 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1638 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1607 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1639 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1638 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1640 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact288 fact1639 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1641 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact249 fact1638 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1642 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact248 fact1607 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1643 : T25Space TopologyByExample.LongLine :=
  propLogic9 _ _ _ fact1639 fact1609 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1644 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact537 fact1643 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1645 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact296 fact1608 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1646 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic74 _ _ _ fact1409 fact1122 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1647 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1412 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1648 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic74 _ _ _ fact1647 fact1123 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1649 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic74 _ _ _ fact1418 fact1136 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1650 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic75 _ _ _ fact1127 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1651 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic76 _ _ _ fact1431 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1652 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic76 _ _ _ fact1433 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1653 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic76 _ _ _ fact1437 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1654 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic76 _ _ _ fact1442 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1655 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic76 _ _ _ fact1444 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1656 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic76 _ _ _ fact1446 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1657 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic75 _ _ _ fact1124 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1658 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic74 _ _ _ fact1408 fact1151 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1659 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic76 _ _ _ fact541 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1660 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact556 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1661 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic62 _ _ _ fact1252 fact1248 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1662 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic74 _ _ _ fact1660 fact1661 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1663 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic76 _ _ _ fact539 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1664 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact1252 fact1255 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1665 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic74 _ _ _ fact570 fact1664 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1666 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic64 _ _ _ fact1252 fact1260 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1667 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic75 _ _ _ fact1666 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1668 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact1252 fact1268 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1669 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic74 _ _ _ fact600 fact1668 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1670 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic76 _ _ _ fact540 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1671 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic65 _ _ fact1252 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1672 : ¬(T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic75 _ _ _ fact1671 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1673 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact1671 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1674 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic75 _ _ _ fact1673 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1675 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1676 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact1252 fact1279 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1677 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic74 _ _ _ fact1675 fact1676 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1678 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h2957 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic3 _ _ fact1584 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1679 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic17 _ _ fact996 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1680 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2965 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2965
  (by
    let X := ℕ
    let h_infinite := h2965
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1681 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1682 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2966 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic77 _ _ _ _ _ _ fact1584 fact1004 fact1282 fact1680 fact1681 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1683 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact1281 fact1682 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1684 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic78 _ _ fact1683 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1685 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1686 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1685 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1687 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1005 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1688 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1689 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1590 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1690 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1008 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1691 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic17 _ _ fact1012 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1692 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2987 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2987
  (by
    let X := ℕ
    let h_infinite := h2987
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1693 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1692 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1694 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic17 _ _ fact1693 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1695 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic17 _ _ fact995 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1696 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact996 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1697 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic14 _ _ fact1696 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1698 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1692 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1699 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact1293 fact1698 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1700 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic17 _ _ fact1699 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1701 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1004 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1702 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1022 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1703 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1704 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1703 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1705 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1598 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1706 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic79 _ _ fact1293 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1707 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic79 _ _ fact1282 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1708 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic17 _ _ fact1692 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1709 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic78 _ _ fact1698 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1710 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic79 _ _ fact1584 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1711 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact1712 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact1713 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic44 _ _ _ fact1711 fact1712 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1714 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic17 _ _ fact1713 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1715 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact1712 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1716 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic17 _ _ fact1715 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1717 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1718 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1717 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))))
theorem fact1719 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact1720 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1719 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1721 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic15 _ _ fact1720 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1722 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact1723 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic14 _ _ fact1722 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1724 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact1725 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ _ fact1711 fact1724 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1726 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic10 _ _ _ fact1725 fact1712 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1727 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic14 _ _ fact1726 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1728 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact1729 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic16 _ _ _ fact1724 fact1722 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1730 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic44 _ _ _ fact1728 fact1729 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1731 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic17 _ _ fact1730 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1732 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact1730 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1733 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic17 _ _ fact1732 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1734 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic17 _ _ fact1712 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1735 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic14 _ _ fact1729 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1736 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact1722 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1737 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic17 _ _ fact1736 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1738 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact1739 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic15 _ _ fact1738 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1740 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic15 _ _ fact1719 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1741 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact1726 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1742 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic14 _ _ fact1741 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1743 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact1744 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact1743 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1745 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic79 _ _ fact1744 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1746 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic78 _ _ fact1713 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1747 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1748 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic3 _ _ fact1747 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1749 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem fact1750 : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic46 _ _ _ fact1748 fact1749 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1751 : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic1 _ _ fact1750 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1752 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic17 _ _ fact1751 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1753 : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic1 _ _ fact1749 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1754 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic17 _ _ fact1753 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1755 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic79 _ _ fact1747 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1756 : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem fact1757 : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic4 _ _ fact1756 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1758 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic15 _ _ fact1757 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1759 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem fact1760 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic14 _ _ fact1759 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1761 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1762 : ¬(LindelofSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic10 _ _ _ fact1748 fact1749 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1763 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic14 _ _ fact1762 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1764 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1765 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic3 _ _ fact1764 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1766 : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1767 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1768 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact1769 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1768 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1770 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic10 _ _ _ fact1767 fact1769 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1771 : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic39 _ _ _ fact1766 fact1770 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1772 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic17 _ _ fact1771 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1773 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic17 _ _ fact1749 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1774 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem fact1775 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic16 _ _ _ fact1774 fact1759 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1776 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic14 _ _ fact1775 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1777 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic3 _ _ fact1748 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1778 : ¬(SecondCountableTopology TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1759 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1779 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic17 _ _ fact1778 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1780 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLexicographicProduct.not_countableChainCondition
theorem fact1781 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1780 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1782 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic14 _ _ fact1781 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1783 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic15 _ _ fact1756 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1784 : ¬(SigmaCompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1762 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1785 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic14 _ _ fact1784 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1786 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic78 _ _ fact1751 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongLexicographicProduct)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1787 : Nonempty TopologyByExample.LongLexicographicProduct := by
  have h3138 : Nonempty TopologyByExample.LongLexicographicProduct := inferInstance
  exact h3138
theorem fact1788 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  have _h3139 : Nonempty TopologyByExample.LongLexicographicProduct := condition1787
  propLogic27 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1789 : ¬(CompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic17 _ _ fact1552 («conditional_rule.uniform-cone-compact-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1790 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic17 _ _ fact1553 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1791 : CompletelyRegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1557 («conditional_rule.uniform-cone-completely-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1792 : CountablyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic15 _ _ fact1558 («conditional_rule.uniform-cone-countably-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1793 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic14 _ _ fact1559 («conditional_rule.uniform-cone-first-countable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1794 : ¬(LindelofSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic14 _ _ fact1560 («conditional_rule.uniform-cone-lindelof» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1795 : LocallyConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1565 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1796 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic17 _ _ fact1566 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1797 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic17 _ _ fact1567 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1798 : ¬(NormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic17 _ _ fact1568 («conditional_rule.uniform-cone-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1799 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic14 _ _ fact1569 («conditional_rule.uniform-cone-perfectly-normal» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1800 : RegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1571 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1801 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic17 _ _ fact1572 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1802 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic14 _ _ fact1573 («conditional_rule.uniform-cone-separable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1803 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic14 _ _ fact1574 («conditional_rule.uniform-cone-sequentially-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1804 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic14 _ _ fact1575 («conditional_rule.uniform-cone-sigma-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1805 : T0Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1576 («conditional_rule.uniform-cone-t0» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1806 : T1Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1578 («conditional_rule.uniform-cone-t1» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1807 : T2Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1580 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1808 : T25Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1583 («conditional_rule.uniform-cone-urysohn» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1809 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic78 _ _ fact1552 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1810 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact541 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1811 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact1810 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1812 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact514 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1813 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact1812 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1814 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact553 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1815 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic78 _ _ fact1814 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1816 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact519 fact1660 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1817 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic15 _ _ fact1816 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1818 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact252 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1819 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic14 _ _ fact1818 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1820 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact539 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1821 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic14 _ _ fact1820 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1822 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact528 fact570 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1823 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic3 _ _ fact1822 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1824 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact527 fact569 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1825 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic18 _ _ fact1824 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1826 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact530 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1827 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact1826 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1828 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact531 fact584 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1829 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact1660 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1830 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact520 fact1829 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1831 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic80 _ _ _ fact1828 fact1830 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1832 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact529 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1833 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic14 _ _ fact1832 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1834 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact552 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1835 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact1834 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1836 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1837 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact1836 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1838 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact534 fact600 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1839 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic15 _ _ fact1838 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1840 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact521 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1841 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic14 _ _ fact1840 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1842 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact540 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1843 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic14 _ _ fact1842 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1844 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact288 fact549 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1845 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ fact1844 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1846 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact550 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1847 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic78 _ _ fact1846 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1848 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact579 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1849 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact1848 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1850 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact619 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1851 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic78 _ _ fact1850 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1852 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic78 _ _ fact1810 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1853 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1854 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1855 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic22 _ _ _ fact1853 fact1854 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1856 : T2Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1855 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1857 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1858 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic44 _ _ _ fact1856 fact1857 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1859 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic40 _ _ fact1858 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1860 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1857 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1861 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic40 _ _ fact1860 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1862 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1853 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1863 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic81 _ _ fact1862 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1864 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1865 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic4 _ _ fact1864 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))))
theorem fact1866 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1867 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1866 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1868 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic28 _ _ fact1867 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1869 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1870 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic28 _ _ fact1869 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1871 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.VaughanSpace)))
theorem fact1872 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1862 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1873 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic10 _ _ _ fact1872 fact1857 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1874 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1873 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1875 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1860 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1876 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic44 _ _ _ fact1853 fact1875 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1877 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic40 _ _ fact1876 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1878 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic40 _ _ fact1857 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1879 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1875 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1880 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic4 _ _ fact1872 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1881 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1882 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1881 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1883 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1882 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1884 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic40 _ _ fact1883 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1885 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1882 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1886 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1869 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1887 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1886 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1888 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic9 _ _ _ fact1887 fact1867 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1889 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic28 _ _ fact1888 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1890 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1873 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1891 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic25 _ _ fact1890 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1892 : T0Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic81 _ _ fact1854 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.VaughanSpace)))
theorem fact1893 : T1Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1856 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1894 : T1Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic81 _ _ fact1893 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1895 : T2Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic4 _ _ fact1856 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1896 : T25Space TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1855 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1897 : T25Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic81 _ _ fact1896 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1898 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic78 _ _ fact1858 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1899 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ _ _ _ fact118 fact259 fact104 («conditional_rule.wedge-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1900 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic83 _ _ _ _ _ fact118 fact259 fact514 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1901 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ _ _ _ fact118 fact259 fact110 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1902 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic84 _ _ _ _ _ fact118 fact259 fact111 fact518 («conditional_rule.wedge-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1903 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ _ _ _ fact118 fact259 fact113 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1904 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic83 _ _ _ _ _ fact118 fact259 fact252 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1905 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic85 _ _ _ _ _ fact118 fact259 fact122 fact525 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1906 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact119 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1907 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact120 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1908 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic85 _ _ _ _ _ fact118 fact259 fact125 fact531 («conditional_rule.wedge-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1909 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact126 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1910 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact127 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1911 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact109 («conditional_rule.wedge-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1912 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic87 _ _ _ _ _ fact118 fact259 fact533 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1913 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic85 _ _ _ _ _ fact118 fact259 fact128 fact534 («conditional_rule.wedge-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1914 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact129 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1915 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact103 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1916 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic86 _ _ _ _ _ fact118 fact259 fact134 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1917 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h3387 : Nonempty (CofiniteTopology ℕ) := condition999
  propLogic4 _ _ fact1282 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1918 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h3392 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3392
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1919 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1920 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h3395 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3396 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3395
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3396
  have h3394 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3395
    let h_nonempty := h3396
    exact (inferInstance))
  exact h3394
theorem fact1921 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h3397 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1920
  propLogic6 _ _ _ fact1918 fact1919 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1922 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1921 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1923 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1918 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1924 : CompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic88 _ _ _ _ _ fact1917 fact1922 fact1584 fact1923 («conditional_rule.wedge-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1925 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic89 _ _ _ _ _ fact1917 fact1922 fact996 («conditional_rule.wedge-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1926 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3408 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1920
  propLogic27 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1927 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact1926 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1928 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic90 _ _ _ _ _ fact1917 fact1922 fact1927 («conditional_rule.wedge-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1929 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1918 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1930 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1929 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1931 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic88 _ _ _ _ _ fact1917 fact1922 fact1587 fact1930 («conditional_rule.wedge-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1932 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact1933 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1932 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1934 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1933 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1935 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic88 _ _ _ _ _ fact1917 fact1922 fact1005 fact1934 («conditional_rule.wedge-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1936 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1918 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1937 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1936 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1938 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1937 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1939 : LindelofSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1917 fact1922 fact1590 fact1938 («conditional_rule.wedge-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1940 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1941 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1940 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1942 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1917 fact1922 fact1008 fact1941 («conditional_rule.wedge-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1943 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic92 _ _ _ _ _ fact1917 fact1922 fact1012 («conditional_rule.wedge-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1944 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3444 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1920
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1945 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact1944 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1946 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1917 fact1922 fact1945 («conditional_rule.wedge-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1947 : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic92 _ _ _ _ _ fact1917 fact1922 fact995 («conditional_rule.wedge-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1948 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3452 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1920
  propLogic27 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1949 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1917 fact1922 fact1948 («conditional_rule.wedge-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1950 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1917 fact1922 fact1926 («conditional_rule.wedge-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1951 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h3461 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h3461
  have h3462 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h3461
    let h_countable_bounded := h3462
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact1952 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1951 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1953 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic14 _ _ fact1952 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1954 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1917 fact1922 fact1953 («conditional_rule.wedge-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1955 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic26 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1956 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1917 fact1922 fact1022 fact1955 («conditional_rule.wedge-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1957 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1958 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1957 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1959 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ _ fact1918 fact1958 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1960 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1959 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1961 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1917 fact1922 fact1703 fact1960 («conditional_rule.wedge-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1962 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1936 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1963 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1917 fact1922 fact1598 fact1962 («conditional_rule.wedge-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1964 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1919 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1965 : T0Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1917 fact1922 fact1293 fact1964 («conditional_rule.wedge-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1966 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3489 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1920
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1967 : ¬(T1Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1917 fact1922 fact1966 («conditional_rule.wedge-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1968 : ¬(T2Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1917 fact1922 fact1944 («conditional_rule.wedge-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1969 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact1944 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1970 : ¬(T25Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1917 fact1922 fact1969 («conditional_rule.wedge-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1971 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1918 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1972 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact1971 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1973 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1917 fact1922 fact1601 fact1972 («conditional_rule.wedge-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
