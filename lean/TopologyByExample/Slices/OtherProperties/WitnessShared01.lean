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
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KirchSpace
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
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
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
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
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
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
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
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.UpperMetacompactness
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
theorem fact0 : ¬(LindelofSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_lindelofSpace
theorem fact1 : ¬(SigmaCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact2 : ¬(CompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic22 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
theorem fact5 : ¬(NormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic33 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact6 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic22 _ _ fact5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact7 : ¬(RegularSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_regularSpace
theorem fact8 : ¬(CompletelyRegularSpace TopologyByExample.AlexandroffPlank) :=
  propLogic22 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact9 : ¬(PreconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_preconnectedSpace
theorem fact10 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffPlank.not_countableChainCondition
theorem fact11 : ¬(CountablyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic22 _ _ fact4 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_firstCountableTopology
theorem fact13 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
theorem fact15 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic22 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact17 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact20 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact21 : T25Space TopologyByExample.AlexandroffPlank :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact22 : T2Space TopologyByExample.AlexandroffPlank :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact23 : T1Space TopologyByExample.AlexandroffPlank :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact24 : T0Space TopologyByExample.AlexandroffPlank :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact25 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic22 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact27 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact28 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic13 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact30 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact31 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact32 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact33 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact34 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic17 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact36 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact37 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact38 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact39 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact40 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact41 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact42 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic22 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact43 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact44 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition45 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h58 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h58
theorem fact46 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h59 : Nonempty TopologyByExample.AlexandroffSquare := condition45
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact47 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact48 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic22 _ _ fact47 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact49 : SigmaCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact50 : LindelofSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact51 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact53 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic17 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact55 : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic12 _ _ _ fact33 fact54 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact56 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact57 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact58 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact59 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact60 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic25 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact61 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact60 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact62 : T25Space TopologyByExample.AlexandroffSquare :=
  propLogic16 _ _ _ fact59 fact55 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact63 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic25 _ _ _ fact37 fact48 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact64 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
theorem fact65 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact66 : CompactSpace TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.compactSpace
theorem fact67 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_stronglyConnectedSpace
theorem fact68 : ¬(NormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic106 _ _ _ _ fact66 fact65 fact67 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact69 : ¬(CompletelyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic22 _ _ fact68 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact70 : T0Space TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.t0Space
theorem fact71 : ¬(T1Space TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_t1Space
theorem fact72 : ¬(R0Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic26 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact73 : ¬(RegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact74 : ¬(CompletelyRegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic22 _ _ fact73 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact75 : ¬(LocallyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic29 _ _ _ fact64 fact67 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact76 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic5 _ _ fact75 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact77 : ¬(T2Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact78 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic22 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact79 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic29 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact80 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic22 _ _ fact72 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact81 : SigmaCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact82 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact83 : ¬(TotallySeparatedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact84 : ¬(T25Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact85 : WeaklyLocallyCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact86 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic33 _ _ _ fact70 fact83 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact87 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact88 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact89 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact90 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact91 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact92 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact93 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact94 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact95 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic35 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact96 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic22 _ _ fact95 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact97 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic66 _ _ _ _ fact90 fact92 fact96 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact98 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic31 _ _ _ fact89 fact97 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact99 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic22 _ _ fact98 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact100 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact101 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic22 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact102 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact103 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic22 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact104 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact105 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact106 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic0 _ _ _ fact90 fact105 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact107 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic13 _ _ _ fact102 fact101 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact108 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact109 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact110 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic33 _ _ _ fact90 fact108 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact111 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact112 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact113 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact112 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact114 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic56 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact115 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact116 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact117 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact116 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact118 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact117 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact119 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic27 _ _ _ fact114 fact118 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition120 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h185 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h185
theorem fact121 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h186 : Nonempty TopologyByExample.AttachedDispersionFan := condition120
  propLogic58 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact122 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic22 _ _ fact121 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact123 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic56 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact124 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact125 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact126 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact125 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact127 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact126 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact128 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact129 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact130 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact129 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact131 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact132 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact133 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact134 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact133 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact135 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic56 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact136 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact137 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h213 : Nonempty TopologyByExample.AttachedDispersionFan := condition120
  propLogic58 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact138 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic22 _ _ fact137 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact139 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact141 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact142 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact141 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact143 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic26 _ _ _ fact139 fact142 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact144 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h225 : Nonempty TopologyByExample.AttachedDispersionFan := condition120
  propLogic58 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact145 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact146 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact145 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact147 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact111 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact148 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact149 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact148 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact150 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h236 : Nonempty TopologyByExample.AttachedDispersionFan := condition120
  propLogic58 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact151 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h239 : Nonempty TopologyByExample.AttachedDispersionFan := condition120
  propLogic58 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact152 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h242 : Nonempty TopologyByExample.AttachedDispersionFan := condition120
  propLogic58 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact153 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact154 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact155 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact154 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact156 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h249 : Nonempty TopologyByExample.AttachedDispersionFan := condition120
  propLogic58 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact157 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact158 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic22 _ _ fact157 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact159 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.Butterfly)))
theorem fact160 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact161 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact162 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact163 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic22 _ _ fact162 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact164 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic30 _ _ _ fact161 fact163 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact165 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic22 _ _ fact164 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact166 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact165 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.Butterfly)))
theorem fact167 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic27 _ _ _ fact160 fact166 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition168 : Nonempty TopologyByExample.Butterfly := by
  have h269 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h269
theorem fact169 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h270 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic58 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.Butterfly)))
theorem fact170 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact169 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact171 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact172 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact173 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact174 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact175 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact174 fact158 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact176 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact175 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact177 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact178 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact177 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.Butterfly)))
theorem fact179 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact180 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact181 : T25Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact182 : T2Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact183 : T1Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
theorem fact184 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h295 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact185 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact186 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact174 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact187 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact188 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact189 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h306 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic58 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.Butterfly)))
theorem fact190 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact189 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact191 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact192 : R0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact193 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic35 _ _ _ fact192 fact163 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact194 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact193 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact195 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic26 _ _ _ fact191 fact194 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact196 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h320 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic58 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact197 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact162 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact198 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.Butterfly)))
theorem fact199 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact200 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact199 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.Butterfly)))
theorem fact201 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact173 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.Butterfly)))
theorem fact202 : T0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact203 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact202 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.Butterfly)))
theorem fact204 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h337 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic58 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.Butterfly)))
theorem fact205 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h340 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic58 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact206 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h343 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic58 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.Butterfly)))
theorem fact207 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic5 _ _ fact189 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact208 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact157 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact209 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h350 : Nonempty TopologyByExample.Butterfly := condition168
  propLogic58 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.Butterfly)))
theorem fact210 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact211 : CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic63 _ _ fact210 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact212 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact213 : T1Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact212 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition214 : Nontrivial TopologyByExample.ContinuumCube := by
  have h358 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h358
theorem fact215 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h359 : Nontrivial TopologyByExample.ContinuumCube := condition214
  propLogic70 _ _ fact213 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact216 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic22 _ _ fact215 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition217 : Nonempty TopologyByExample.ContinuumCube := by
  have h364 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h364
theorem fact218 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h365 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic58 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact219 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic22 _ _ fact218 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact220 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic56 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact221 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact222 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact223 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic63 _ _ fact222 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact224 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact225 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic83 _ _ fact224 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact226 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic81 _ _ _ _ fact210 fact213 fact225 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact227 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ fact226 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact228 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h384 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact229 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact230 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact231 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact232 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic63 _ _ fact231 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact233 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic56 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact234 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact235 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h399 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic58 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact236 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic22 _ _ fact235 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact237 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h403 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic58 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact238 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact239 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact240 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact241 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ fact240 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact242 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic56 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.ContinuumCube)))
theorem fact243 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact244 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ fact243 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact245 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic63 _ _ fact230 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact246 : T0Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact247 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic63 _ _ fact246 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact248 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h422 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic58 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact249 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h425 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic58 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact250 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h428 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic58 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact251 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic5 _ _ fact235 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact252 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact253 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic63 _ _ fact252 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact254 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h437 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic58 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact255 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact256 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h441 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h441
  (by
    let X := ℝ
    let h_uncountable := h441
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact257 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact258 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact257 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact259 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact255 fact258 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact260 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h450 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h450
  (by
    let X := ℝ
    let h_uncountable := h450
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact261 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact262 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition263 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h456 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h456
  have h455 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h456
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h455
theorem fact264 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h457 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition263
  propLogic3 _ _ fact262 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact265 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic35 _ _ _ fact264 fact259 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact266 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic26 _ _ _ fact261 fact265 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact267 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact266 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact268 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact262 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact269 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact270 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ _ fact261 fact269 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact271 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic30 _ _ _ fact268 fact270 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact272 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact273 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h474 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h474
  (by
    let X := ℝ
    let h_uncountable := h474
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact274 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact273 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact275 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact276 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact275 fact259 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact277 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic31 _ _ _ fact260 fact276 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact278 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact257 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact279 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic17 _ _ _ fact255 fact262 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact280 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact279 fact278 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact281 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact280 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact282 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact283 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact284 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact283 fact278 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact285 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic54 _ _ _ fact275 fact273 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact286 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ _ _ fact283 fact269 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact287 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact277 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact288 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact289 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact288 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact290 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact291 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ _ fact268 fact290 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact292 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact273 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact293 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic25 _ _ _ fact255 fact274 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact294 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ _ fact282 fact278 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact295 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact296 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic50 _ _ _ _ fact255 fact262 fact278 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact297 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic33 _ _ _ fact268 fact295 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact298 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact299 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact300 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic17 _ _ _ fact210 fact212 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact301 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact300 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact302 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact303 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact302 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact304 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact305 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic29 _ _ _ fact210 fact243 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact306 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ fact305 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact307 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact308 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact309 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact308 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact310 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact311 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ fact310 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact312 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic17 _ _ _ fact210 fact212 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact313 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic12 _ _ _ fact212 fact252 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact314 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact315 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic25 _ _ _ fact303 fact306 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact316 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact315 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact317 : T25Space TopologyByExample.ContinuumCube :=
  propLogic16 _ _ _ fact246 fact313 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact318 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic25 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact319 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
theorem fact320 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.countable
theorem fact321 : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
theorem fact322 : CountablyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact323 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
theorem fact324 : ¬(PerfectlyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic25 _ _ _ fact322 fact323 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact325 : ¬(NormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic107 _ _ _ _ fact320 fact321 fact324 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact326 : ¬(CompletelyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic22 _ _ fact325 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact327 : HereditarilyLindelofSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact328 : ¬(RegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic33 _ _ _ fact327 fact324 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact329 : ¬(CompletelyRegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic22 _ _ fact328 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact330 : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
theorem fact331 : TotallyDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic18 _ _ _ fact330 fact321 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact332 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact333 : ¬(DiscreteTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic22 _ _ fact332 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact334 : ¬(PreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic30 _ _ _ fact331 fact333 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact335 : ¬(TopologyByExample.SubmetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic33 _ _ _ fact322 fact332 (fun _ _ ↦ «conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact336 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic29 _ _ _ fact320 fact335 (fun _ _ ↦ «conditional_rule.countable-functionally-hausdorff-implies-submetrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact337 : ¬(LocallyConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic31 _ _ _ fact331 fact333 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact338 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic18 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact339 : ¬(LocallyPathConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic6 _ _ _ fact338 fact333 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact340 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ fact334 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact341 : ¬(SecondCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact342 : TopologicalSpace.SeparableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact343 : T0Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact344 : WeaklyLocallyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact345 : ¬(T2Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic31 _ _ _ fact344 fact328 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact346 : ¬(TotallySeparatedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ fact336 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact347 : ¬(T25Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ fact345 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact348 : ¬(ZeroDimensionalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ fact329 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact349 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact350 : ¬(Finite ℕ) :=
  have h607 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h607
  (by
    let X := ℕ
    let h_infinite := h607
    exact (Infinite.not_finite))
theorem fact351 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition352 : Nonempty ℕ := by
  have h610 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h610
  have h609 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h610
    exact (inferInstance))
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition353 : Nonempty Prop := by
  have h612 : Nonempty Prop := inferInstance
  exact h612
theorem fact354 : ¬(CompactSpace (ℕ × Prop)) :=
  have _h611 : Nonempty ℕ := condition352
  have _h613 : Nonempty Prop := condition353
  propLogic51 _ _ _ fact351 («conditional_rule.product-compact» (X := (ℕ)) (Y := (Prop)))
theorem fact355 : CompletelyNormalSpace Prop := inferInstance
theorem fact356 : CompletelyNormalSpace (ℕ × Prop) :=
  have _h616 : Nonempty ℕ := condition352
  propLogic108 _ _ _ fact349 fact355 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact357 : T0Space Prop := inferInstance
theorem fact358 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact359 : ¬(R0Space Prop) :=
  propLogic26 _ _ _ fact357 fact358 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact360 : ¬(RegularSpace Prop) :=
  propLogic5 _ _ fact359 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact361 : ¬(CompletelyRegularSpace Prop) :=
  propLogic22 _ _ fact360 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact362 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h625 : Nonempty ℕ := condition352
  have _h626 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact361 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact363 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact350 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact364 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact349 fact363 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact365 : ¬(PreconnectedSpace (ℕ × Prop)) :=
  have _h633 : Nonempty ℕ := condition352
  have _h634 : Nonempty Prop := condition353
  propLogic51 _ _ _ fact364 («conditional_rule.product-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact366 : Countable ℕ :=
  have h640 : Countable ℕ := inferInstance
  let : Countable ℕ := h640
  (by
    let X := ℕ
    let h_countable := h640
    exact (inferInstance))
theorem fact367 : LindelofSpace ℕ :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact368 : ¬(CountablyCompactSpace ℕ) :=
  propLogic6 _ _ _ fact367 fact351 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact369 : ¬(CountablyCompactSpace (ℕ × Prop)) :=
  have _h643 : Nonempty Prop := condition353
  propLogic7 _ _ fact368 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact370 : Finite Prop := inferInstance
theorem fact371 : CompactSpace Prop :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact372 : LindelofSpace (ℕ × Prop) :=
  propLogic52 _ _ _ _ _ fact367 fact371 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact373 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact374 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact375 : LocallyConnectedSpace Prop :=
  propLogic3 _ _ fact374 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact376 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact373 fact375 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact377 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact378 : LocallyPathConnectedSpace ℕ :=
  propLogic2 _ _ fact377 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact379 : LocallyPathConnectedSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact378 fact374 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact380 : ¬(T2Space Prop) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact381 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic22 _ _ fact380 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact382 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h666 : Nonempty ℕ := condition352
  have _h667 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact381 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
theorem fact383 : NormalSpace Prop :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact384 : NormalSpace (ℕ × Prop) :=
  have _h672 : Nonempty ℕ := condition352
  propLogic109 _ _ _ fact349 fact383 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact385 : TopologyByExample.PSpace ℕ :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact386 : AlexandrovDiscrete Prop :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact387 : TopologyByExample.PSpace Prop :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact388 : TopologyByExample.PSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact385 fact387 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (Prop)))
theorem fact389 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact364 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact390 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × Prop)) :=
  have _h685 : Nonempty ℕ := condition352
  have _h686 : Nonempty Prop := condition353
  propLogic51 _ _ _ fact389 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact391 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic22 _ _ fact359 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact392 : ¬(PerfectlyNormalSpace (ℕ × Prop)) :=
  have _h691 : Nonempty ℕ := condition352
  propLogic7 _ _ fact391 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact393 : ¬(RegularSpace (ℕ × Prop)) :=
  have _h694 : Nonempty ℕ := condition352
  have _h695 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact360 («conditional_rule.product-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact394 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact395 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact370 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact396 : TopologicalSpace.SeparableSpace Prop :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact397 : TopologicalSpace.SeparableSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact394 fact396 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (Prop)))
theorem fact398 : ¬(SeqCompactSpace (ℕ × Prop)) :=
  propLogic5 _ _ fact369 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ × Prop)))
theorem fact399 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact400 : SigmaCompactSpace Prop :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact401 : SigmaCompactSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact399 fact400 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact402 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact403 : T0Space ℕ :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact404 : T0Space (ℕ × Prop) :=
  propLogic16 _ _ _ fact403 fact357 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact405 : ¬(T1Space (ℕ × Prop)) :=
  have _h720 : Nonempty ℕ := condition352
  have _h721 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact358 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
theorem fact406 : ¬(T2Space (ℕ × Prop)) :=
  have _h724 : Nonempty ℕ := condition352
  have _h725 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact380 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
theorem fact407 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact408 : ¬(TotallyDisconnectedSpace (ℕ × Prop)) :=
  have _h730 : Nonempty ℕ := condition352
  have _h731 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact407 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (Prop)))
theorem fact409 : ¬(TotallySeparatedSpace Prop) :=
  propLogic5 _ _ fact380 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact410 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h736 : Nonempty ℕ := condition352
  have _h737 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact409 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
theorem fact411 : ¬(T25Space Prop) :=
  propLogic5 _ _ fact380 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact412 : ¬(T25Space (ℕ × Prop)) :=
  have _h742 : Nonempty ℕ := condition352
  have _h743 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact411 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (Prop)))
theorem fact413 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact414 : WeaklyLocallyCompactSpace Prop :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact415 : WeaklyLocallyCompactSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact413 fact414 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact416 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic33 _ _ _ fact357 fact409 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact417 : ¬(ZeroDimensionalSpace (ℕ × Prop)) :=
  have _h754 : Nonempty ℕ := condition352
  have _h755 : Nonempty Prop := condition353
  propLogic53 _ _ _ fact416 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (Prop)))
theorem fact418 : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
theorem fact419 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_pseudocompactSpace
theorem fact420 : ¬(CountablyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic22 _ _ fact419 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact421 : ¬(CompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic22 _ _ fact420 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact422 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.separableSpace
theorem fact423 : ¬(NormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic84 _ _ _ fact422 fact418 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact424 : ¬(CompletelyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic22 _ _ fact423 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedDiameter)))
theorem fact425 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_semiregularSpace
theorem fact426 : ¬(RegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic22 _ _ fact425 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact427 : ¬(CompletelyRegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic22 _ _ fact426 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact428 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.pathPreconnectedSpace
theorem fact429 : PreconnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact430 : ¬(∀ s : Set TopologyByExample.DeletedDiameter, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic110 _ _ fact418 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.DeletedDiameter)) (h1 := h1))
theorem fact431 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic84 _ _ _ fact422 fact418 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact432 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedDiameter) :=
  propLogic22 _ _ fact426 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact433 : ¬(DiscreteTopology TopologyByExample.DeletedDiameter) :=
  propLogic22 _ _ fact432 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact434 : FirstCountableTopology TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.firstCountableTopology
theorem fact435 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.submetrizableSpace
theorem fact436 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedDiameter :=
  propLogic3 _ _ fact435 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedDiameter)))
theorem fact437 : ¬(LindelofSpace TopologyByExample.DeletedDiameter) :=
  propLogic5 _ _ fact430 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DeletedDiameter)))
theorem fact438 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.locallyArcConnectedSpace
theorem fact439 : LocallyPathConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic2 _ _ fact438 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact440 : LocallyConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic3 _ _ fact439 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact441 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic5 _ _ fact431 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact442 : ¬(SecondCountableTopology TopologyByExample.DeletedDiameter) :=
  propLogic5 _ _ fact437 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact443 : ¬(SigmaCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic5 _ _ fact437 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact444 : T25Space TopologyByExample.DeletedDiameter :=
  propLogic2 _ _ fact436 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedDiameter)))
theorem fact445 : T2Space TopologyByExample.DeletedDiameter :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedDiameter)))
theorem fact446 : T1Space TopologyByExample.DeletedDiameter :=
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedDiameter)))
theorem fact447 : T0Space TopologyByExample.DeletedDiameter :=
  propLogic3 _ _ fact446 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedDiameter)))
theorem fact448 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedDiameter) :=
  propLogic25 _ _ _ fact429 fact433 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedDiameter)))
theorem fact449 : ¬(TotallySeparatedSpace TopologyByExample.DeletedDiameter) :=
  propLogic5 _ _ fact448 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact450 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic13 _ _ _ fact445 fact426 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact451 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedDiameter) :=
  propLogic5 _ _ fact427 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact452 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_sigmaCompactSpace
theorem fact453 : ¬(CompactSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact454 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace
theorem fact455 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact454 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedRadius)))
theorem fact456 : T25Space TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedRadius)))
theorem fact457 : T2Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedRadius)))
theorem fact458 : T1Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedRadius)))
theorem fact459 : R0Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DeletedRadius)))
theorem fact460 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_semiregularSpace
theorem fact461 : ¬(RegularSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact460 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedRadius)))
theorem fact462 : ¬(CompletelyRegularSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact461 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact463 : ¬(NormalSpace TopologyByExample.DeletedRadius) :=
  propLogic31 _ _ _ fact459 fact462 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact464 : ¬(CompletelyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact463 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact465 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace
theorem fact466 : PreconnectedSpace TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact467 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_pseudocompactSpace
theorem fact468 : ¬(CountablyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact467 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedRadius)))
theorem fact469 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.separableSpace
theorem fact470 : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_secondCountableTopology
theorem fact471 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedRadius) :=
  propLogic30 _ _ _ fact469 fact470 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact472 : ¬(DiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact471 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedRadius)))
theorem fact473 : FirstCountableTopology TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition474 : Nonempty TopologyByExample.DeletedRadius := by
  have h838 : Nonempty TopologyByExample.DeletedRadius := inferInstance
  exact h838
theorem fact475 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedRadius :=
  have _h839 : Nonempty TopologyByExample.DeletedRadius := condition474
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedRadius)))
theorem fact476 : ¬(IndiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact470 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact477 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.metacompactSpace
theorem fact478 : LindelofSpace TopologyByExample.DeletedRadius :=
  propLogic41 _ _ _ fact469 fact477 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.DeletedRadius)))
theorem fact479 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.locallyArcConnectedSpace
theorem fact480 : LocallyPathConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact479 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact481 : LocallyConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact482 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic5 _ _ fact464 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact483 : ¬(SeqCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic5 _ _ fact468 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact484 : T0Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedRadius)))
theorem fact485 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedRadius) :=
  propLogic25 _ _ _ fact466 fact472 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact486 : ¬(TotallySeparatedSpace TopologyByExample.DeletedRadius) :=
  propLogic5 _ _ fact485 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedRadius)))
theorem fact487 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic25 _ _ _ fact478 fact452 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact488 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedRadius) :=
  propLogic25 _ _ _ fact466 fact476 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact489 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
theorem fact490 : ¬(CountablyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic22 _ _ fact489 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact491 : ¬(CompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic22 _ _ fact490 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact492 : SigmaCompactSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
theorem fact493 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
theorem fact494 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact495 : T25Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact494 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact496 : T2Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic3 _ _ fact495 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact497 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic12 _ _ _ fact492 fact496 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact498 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact499 : ¬(NormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic33 _ _ _ fact498 fact489 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact500 : ¬(CompletelyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic22 _ _ fact499 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact501 : SecondCountableTopology TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSecondCountableTopology
theorem fact502 : LindelofSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact503 : ¬(ParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic5 _ _ fact489 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact504 : ¬(RegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic33 _ _ _ fact502 fact503 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact505 : ¬(CompletelyRegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic22 _ _ fact504 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact506 : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
theorem fact507 : FirstCountableTopology TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact508 : T1Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition509 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := by
  have h894 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := inferInstance
  exact h894
theorem fact510 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedSequenceOfIntervals :=
  have _h895 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := condition509
  propLogic3 _ _ fact508 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact511 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
theorem fact512 : ¬(IndiscreteTopology TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic22 _ _ fact511 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact513 : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
theorem fact514 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic5 _ _ fact513 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact515 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic5 _ _ fact489 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact516 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic22 _ _ fact515 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact517 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact501 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact518 : ¬(SeqCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic5 _ _ fact490 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact519 : T0Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic3 _ _ fact508 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact520 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
theorem fact521 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic22 _ _ fact520 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact522 : ¬(TotallySeparatedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic5 _ _ fact521 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact523 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic13 _ _ _ fact496 fact504 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact524 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic25 _ _ _ fact506 fact512 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact525 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact526 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact527 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact528 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact527 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact529 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact530 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic84 _ _ _ fact529 fact526 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact531 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact530 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact532 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact533 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact532 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact534 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact533 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact535 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact536 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact537 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic110 _ _ fact526 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact538 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact539 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact538 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact540 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact541 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact540 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact542 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact543 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition544 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h938 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h938
theorem fact545 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h939 : Nonempty TopologyByExample.EverywhereDoubledLine := condition544
  propLogic3 _ _ fact543 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact546 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact547 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic31 _ _ _ fact546 fact525 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact548 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact537 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact549 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact550 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact546 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact551 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact550 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact552 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic35 _ _ _ fact535 fact525 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact553 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact552 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact554 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact541 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact555 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact548 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact556 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact539 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact557 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact548 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact558 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact525 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact559 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact543 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact560 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic25 _ _ _ fact536 fact558 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact561 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact552 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact562 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact552 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact563 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact549 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact564 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic25 _ _ _ fact536 fact547 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact565 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact566 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h977 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h977
  have h978 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h977
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h978
  have h979 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h977
    let h_nontrivial := h978
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h979
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h977
    let h_nontrivial := h978
    let h_nonempty := h979
    exact (inferInstance))
theorem fact567 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact568 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact569 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact568 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact570 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact571 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ fact570 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact572 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic27 _ _ _ fact569 fact571 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact573 : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem fact574 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact573 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact575 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h992 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h992
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h992
    exact (not_countable))
theorem fact576 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic25 _ _ _ fact566 fact575 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact577 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact578 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact579 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic110 _ _ fact566 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact580 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact565 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact581 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact578 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition582 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1004 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1004
theorem fact583 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1005 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition582
  propLogic17 _ _ _ fact567 fact581 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact584 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact585 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact584 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact586 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact565 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact587 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact588 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact566 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact589 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic111 _ _ _ _ _ fact567 fact588 fact580 fact575 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact590 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact591 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact568 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact592 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact568 fact571 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact593 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ fact592 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact594 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact595 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact594 fact572 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact596 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35 _ _ _ fact588 fact575 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact597 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact576 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact598 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact567 fact568 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact599 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact565 fact579 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact600 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact574 fact579 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact601 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact602 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact603 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact574 fact571 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact604 : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.arcConnectedSpace
theorem fact605 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) := TopologyByExample.FiniteSupportSequences.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition606 : Nonempty TopologyByExample.FiniteSupportSequences := by
  have h1048 : Nonempty TopologyByExample.FiniteSupportSequences := inferInstance
  exact h1048
theorem fact607 : ¬(BaireSpace TopologyByExample.FiniteSupportSequences) :=
  have _h1049 : Nonempty TopologyByExample.FiniteSupportSequences := condition606
  propLogic22 _ _ fact605 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact608 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.metrizableSpace
theorem fact609 : RegularSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact610 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic31 _ _ _ fact609 fact607 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact611 : ¬(CompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic22 _ _ fact610 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact612 : PerfectlyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact613 : CompletelyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact612 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact614 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact604 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact615 : PreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact614 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact616 : FirstCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact617 : T2Space TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact618 : T1Space TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact617 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact619 : TopologyByExample.HasClosedPoint TopologyByExample.FiniteSupportSequences :=
  have _h1072 : Nonempty TopologyByExample.FiniteSupportSequences := condition606
  propLogic3 _ _ fact618 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact620 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteSupportSequences) :=
  propLogic22 _ _ fact605 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact621 : SigmaCompactSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
theorem fact622 : LindelofSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact621 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact623 : ParacompactSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact624 : NormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic12 _ _ _ fact623 fact617 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact625 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportSequences :=
  propLogic16 _ _ _ fact608 fact622 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact626 : SecondCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic17 _ _ _ fact608 fact625 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact627 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ fact610 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact628 : ¬(Subsingleton TopologyByExample.FiniteSupportSequences) :=
  have _h1089 : Nonempty TopologyByExample.FiniteSupportSequences := condition606
  propLogic5 _ _ fact620 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact629 : T0Space TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact618 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact630 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic25 _ _ _ fact615 fact628 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact631 : ¬(TotallySeparatedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ fact630 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact632 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic13 _ _ _ fact609 fact607 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact633 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic33 _ _ _ fact629 fact631 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact634 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact635 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact636 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact637 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact638 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic84 _ _ _ fact636 fact637 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact639 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic37 _ _ fact638 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact640 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact639 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact641 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact642 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact643 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic12 _ _ _ fact641 fact642 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact644 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic12 _ _ _ fact643 fact642 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact645 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact646 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact647 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ _ fact645 fact646 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact648 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact644 fact647 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact649 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact650 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact649 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact651 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact652 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact651 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact653 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact650 fact652 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact654 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact650 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact655 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact652 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact656 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact654 fact655 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact657 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact658 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic22 _ _ fact657 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact659 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic22 _ _ fact658 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact660 : ¬(DiscreteTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact659 («conditional_rule.sum-discrete» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact661 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact662 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact661 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact663 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic35 _ _ _ fact650 fact634 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact664 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact663 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact665 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact666 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact665 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact667 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic47 _ _ _ _ fact641 fact666 fact642 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact668 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic30 _ _ _ fact667 fact657 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact669 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact668 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact670 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact666 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact671 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic6 _ _ _ fact670 fact659 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact672 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact671 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact673 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact658 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact674 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact675 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ _ fact645 fact646 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact676 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact674 fact675 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact677 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact657 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact678 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic85 _ _ _ _ fact645 fact646 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact679 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact643 fact678 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact680 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact681 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact682 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ fact681 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact683 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact680 fact682 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact684 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact685 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ fact684 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact686 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact685 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact687 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact688 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ fact636 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact689 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact687 fact688 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact690 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact649 fact651 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact691 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ fact663 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact692 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact691 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact693 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact680 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact694 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact681 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact695 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ fact694 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact696 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact693 fact695 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact697 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact641 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact698 : T1Space TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact645 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact699 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ fact698 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact700 : T1Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact697 fact699 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact701 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic112 _ _ _ fact645 fact646 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact702 : T2Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact641 fact701 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact703 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic18 _ _ _ fact682 fact699 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact704 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact666 fact703 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact705 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact706 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact705 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact707 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic47 _ _ _ _ fact645 fact706 fact646 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact708 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic87 _ _ _ fact707 fact646 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact709 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic15 _ _ _ fact708 fact695 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact710 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact665 fact709 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact711 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact665 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact712 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic113 _ _ _ fact645 fact646 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact713 : T25Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact711 fact712 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact714 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic56 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact715 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact714 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact716 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact642 fact715 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact717 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic86 _ _ _ fact667 fact708 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact718 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact719 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact720 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact721 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact722 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact723 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact722 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact724 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic12 _ _ _ fact721 fact723 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact725 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact726 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact725 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact727 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact728 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact729 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact730 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact731 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact732 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact731 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact733 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact734 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact733 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition735 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1254 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1254
theorem fact736 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1255 : Nonempty (Set.Ico (0 : ℝ) 1) := condition735
  propLogic3 _ _ fact734 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact737 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact719 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact738 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact739 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact727 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact740 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact738 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact741 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact728 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact742 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact743 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact722 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact744 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact745 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1272 : Nonempty (Set.Ico (0 : ℝ) 1) := condition735
  propLogic5 _ _ fact730 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact746 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact734 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact747 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic33 _ _ _ fact725 fact745 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact748 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic22 _ _ fact747 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact749 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact748 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact750 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact732 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact751 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic25 _ _ _ fact726 fact737 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact752 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact753 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact752 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition754 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1290 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1290
theorem fact755 : TopologyByExample.HasClosedPoint TopologyByExample.GillmanJerisonLambda :=
  have _h1291 : Nonempty TopologyByExample.GillmanJerisonLambda := condition754
  propLogic3 _ _ fact753 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact756 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
theorem fact757 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic22 _ _ fact756 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact758 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic22 _ _ fact757 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact759 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic114 _ _ _ fact755 fact758 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact760 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact761 : ¬(NormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic33 _ _ _ fact760 fact756 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact762 : ¬(CompletelyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic22 _ _ fact761 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact763 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic114 _ _ _ fact755 fact762 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact764 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact765 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic2 _ _ fact764 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact766 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic12 _ _ _ fact752 fact765 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact767 : CompletelyRegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic12 _ _ _ fact766 fact765 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact768 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic108 _ _ _ fact755 fact767 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact769 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact770 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic108 _ _ _ fact755 fact769 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact771 : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic114 _ _ _ fact755 fact757 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact772 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
theorem fact773 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic114 _ _ _ fact755 fact772 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact774 : ¬(LindelofSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic27 _ _ _ fact766 fact761 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact775 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic115 _ _ _ fact755 fact774 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact776 : ¬(LocallyConnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
theorem fact777 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic115 _ _ _ fact755 fact776 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact778 : ¬(PerfectlyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ fact756 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact779 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic115 _ _ _ fact755 fact778 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact780 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic22 _ _ fact779 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact781 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic115 _ _ _ fact755 fact761 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact782 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
theorem fact783 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic115 _ _ _ fact755 fact782 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact784 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic109 _ _ _ fact755 fact766 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact785 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ fact772 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact786 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic115 _ _ _ fact755 fact785 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact787 : TopologicalSpace.SeparableSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact788 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic109 _ _ _ fact755 fact787 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact789 : ¬(SeqCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ fact757 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact790 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic115 _ _ _ fact755 fact789 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact791 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ fact755 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact792 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic5 _ _ fact791 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact793 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic5 _ _ fact792 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact794 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ fact755 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact795 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic22 _ _ fact794 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact796 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic5 _ _ fact795 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact797 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic5 _ _ fact793 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact798 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic62 _ _ fact755 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact799 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact800 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact801 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact802 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact801 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact803 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact804 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic15 _ _ _ fact161 fact803 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact805 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact804 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact806 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact802 fact805 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact807 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic4 _ _ fact806 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact808 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic40 _ _ _ fact799 fact807 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition809 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1381 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition810 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h1382 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1382
  have h1380 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h1380
theorem fact811 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1383 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition810
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact812 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic59 _ _ _ fact799 fact811 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact813 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact814 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact813 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact815 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact814 fact177 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact816 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic4 _ _ fact815 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact817 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic40 _ _ _ fact799 fact816 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact818 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact819 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic44 _ _ _ fact799 fact818 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact820 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact821 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact822 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact821 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact823 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact822 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact824 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact820 fact823 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact825 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic4 _ _ fact824 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact826 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic44 _ _ _ fact799 fact825 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact827 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact828 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact829 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ _ fact813 fact828 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact830 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ fact829 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact831 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact827 fact830 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact832 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic36 _ _ _ fact831 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact833 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic1 _ _ fact832 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact834 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic61 _ _ _ fact799 fact833 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact835 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1423 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition810
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact836 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic61 _ _ _ fact799 fact835 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact837 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic22 _ _ fact836 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact838 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact839 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic44 _ _ _ fact799 fact838 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact840 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1433 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition810
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact841 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic61 _ _ _ fact799 fact840 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact842 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic60 _ _ _ fact162 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact843 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic1 _ _ fact842 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact844 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic61 _ _ _ fact799 fact843 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact845 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact813 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact846 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact847 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact845 fact846 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact848 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic4 _ _ fact847 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact849 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic44 _ _ _ fact799 fact848 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact850 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact851 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic44 _ _ _ fact799 fact850 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact852 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic62 _ _ fact799 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact853 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic5 _ _ fact852 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact854 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact855 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic44 _ _ _ fact799 fact854 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact856 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic31 _ _ _ fact855 fact836 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact857 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic5 _ _ fact856 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact858 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact859 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact858 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact860 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact859 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact861 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact862 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact861 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact863 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic12 _ _ _ fact860 fact862 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact864 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact865 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact861 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact866 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact867 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact862 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact868 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact861 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact869 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact870 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1488 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1488
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1488
    exact (not_subsingleton X))
theorem fact871 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic26 _ _ _ fact861 fact870 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact872 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact873 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact872 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact874 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact861 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact875 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic25 _ _ _ fact874 fact870 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact876 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic22 _ _ fact875 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact877 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact861 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact878 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact877 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact879 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact863 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact880 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact867 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact881 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact882 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact864 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact883 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact884 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic25 _ _ _ fact861 fact870 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact885 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact884 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact886 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic25 _ _ _ fact868 fact871 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact887 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact875 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact888 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact875 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact889 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact864 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact890 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact891 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact892 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic22 _ _ fact891 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact893 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact894 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact893 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact895 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact896 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact895 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact897 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact898 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact899 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic12 _ _ _ fact897 fact898 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact900 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact901 : R0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact900 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact902 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic12 _ _ _ fact899 fact901 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact903 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact904 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact903 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact905 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact906 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact907 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ _ fact906 fact892 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact908 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact909 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact910 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact911 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact898 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition912 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h1562 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h1562
theorem fact913 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h1563 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition912
  propLogic3 _ _ fact911 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact914 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact915 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact892 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact916 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact917 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact918 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact917 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact919 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact905 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact920 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic13 _ _ _ fact894 fact892 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact921 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact911 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact922 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact914 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact923 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact922 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact924 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact925 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact926 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic25 _ _ _ fact904 fact915 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact927 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact928 : T2Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact927 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact929 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact930 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact931 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic16 _ _ _ fact929 fact930 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact932 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact927 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact933 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact934 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ fact933 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact935 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ fact934 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact936 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic5 _ _ fact935 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact937 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic116 _ _ _ _ _ fact928 fact931 fact932 fact936 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact938 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ fact937 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact939 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact940 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ fact939 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact941 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact929 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact942 : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact929 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrregularLattice)))
theorem fact943 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact930 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact944 : T1Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact928 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact945 : T25Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact927 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact946 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic13 _ _ _ fact928 fact934 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact947 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact948 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition949 : Nonempty TopologyByExample.KirchSpace := by
  have h1617 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1617
theorem fact950 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1618 : Nonempty TopologyByExample.KirchSpace := condition949
  propLogic5 _ _ fact948 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact951 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ _ fact947 fact950 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact952 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact953 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact954 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact955 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ fact954 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact956 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic117 _ _ _ _ fact952 fact953 fact955 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact957 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ fact956 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact958 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact953 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact959 : R0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact960 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ fact955 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact961 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact959 fact960 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact962 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ fact961 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact963 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact964 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic54 _ _ _ fact963 fact950 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact965 : LindelofSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KirchSpace)))
theorem fact966 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact967 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic18 _ _ _ fact947 fact958 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact968 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact967 fact964 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact969 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ fact955 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact970 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact953 fact951 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact971 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact962 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact972 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic18 _ _ _ fact947 fact952 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
theorem fact973 : TopologicalSpace.SeparableSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KirchSpace)))
theorem fact974 : ¬(SeqCompactSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact956 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact975 : SigmaCompactSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact976 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact977 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact963 fact950 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact978 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact979 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ fact978 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact980 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic13 _ _ _ fact953 fact955 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact981 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact960 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact982 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact983 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact984 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact983 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact985 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact984 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact986 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact987 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact988 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact989 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic26 _ _ _ fact987 fact988 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact990 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact989 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact991 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact990 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact992 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact993 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact992 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact994 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact995 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact994 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact996 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact995 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact997 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact996 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact998 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact999 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic3 _ _ fact998 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1000 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1001 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact1002 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact982 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1003 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic65 _ _ _ fact1001 fact1002 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact1004 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1005 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact1004 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1006 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact988 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1007 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact1006 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1008 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact986 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1009 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact989 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1010 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact983 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1011 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1012 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact998 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1013 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact988 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1014 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact1006 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1015 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic18 _ _ _ fact1008 fact1012 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1016 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact1006 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1017 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1018 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic33 _ _ _ fact987 fact1014 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact1019 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1020 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1019 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1021 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1022 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1023 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1022 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1024 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic118 _ _ _ _ fact1020 fact1021 fact1023 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1025 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1026 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1724 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1723 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1025 h1724
    exact h1723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1027 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1727 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1726 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1025 h1727
    exact h1726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1028 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1728 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1725 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1027 h1728
    exact h1725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1029 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1732 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1731 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1027 h1732
    exact h1731
theorem fact1030 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1031 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic12 _ _ _ fact1029 fact1030 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1032 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic12 _ _ _ fact1031 fact1030 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1033 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1034 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1035 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1022 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1036 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic25 _ _ _ fact1026 fact1035 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1037 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ fact1036 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1038 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1039 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1746 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1746
theorem fact1040 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1747 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1039
  propLogic3 _ _ fact1020 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1041 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1022 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1042 : ¬(IndiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1023 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1043 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1044 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1043 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1045 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact1019 fact1037 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1046 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1028 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1047 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1024 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1048 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic27 _ _ _ fact1019 fact1047 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1049 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic13 _ _ _ fact1044 fact1041 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1050 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1022 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1051 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ fact1050 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1052 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1772 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1771 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic16 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1027 fact1034 h1772
    exact h1771
theorem fact1053 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1020 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1054 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic25 _ _ _ fact1033 fact1037 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1055 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1054 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1056 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic16 _ _ _ fact1053 fact1031 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1057 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic25 _ _ _ fact1033 fact1042 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1058 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1786 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1786
  have h1787 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1786
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1787
  have h1788 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1788
  have h1789 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1789
  have h1790 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1786
    let h_nonempty := h1787
    let h_no_bot := h1788
    let h_countable := h1789
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1786
    let h_nonempty := h1787
    let h_no_bot := h1788
    let h_countable := h1789
    let h_countable_coinitial := h1790
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1059 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ fact1058 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1060 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h1793 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1793
  have h1794 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1793
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1794
  have h1792 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1793
    let h_nonempty := h1794
    exact (inferInstance))
  exact h1792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1061 : Nonempty (WithTopology Bool ⊤) := by
  have h1797 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1797
  have h1796 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1797
    exact (inferInstance))
  exact h1796
theorem fact1062 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1795 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1798 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic48 _ _ _ fact1059 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1063 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1064 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1065 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1064 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1066 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1805 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic108 _ _ _ fact1063 fact1065 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1067 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1064 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1068 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1069 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1815 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1815
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1815
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1070 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic30 _ _ _ fact1068 fact1069 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1071 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic25 _ _ _ fact1067 fact1070 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1072 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ fact1071 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1073 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1819 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1820 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic48 _ _ _ fact1072 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1074 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact1075 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1823 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic7 _ _ fact1058 («conditional_rule.product-countably-compact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1076 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h1827 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1827
  have h1828 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h1827
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h1827
    let h_countable_cofinal_below := h1828
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1077 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1078 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1077 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1079 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact1076 fact1078 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1080 : LindelofSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1074 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1081 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1064 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1082 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1081 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1083 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1084 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1083 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1085 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact1082 fact1084 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1086 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact1081 fact1083 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1087 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1088 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact1089 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1854 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1854
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1854
    exact (not_subsingleton X))
theorem fact1090 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ _ fact1088 fact1089 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1091 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact1087 fact1090 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1092 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic22 _ _ fact1091 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1093 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1858 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1859 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic49 _ _ _ fact1092 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1094 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1065 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1095 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1864 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic109 _ _ _ fact1063 fact1094 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1096 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1870 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1870
  have h1871 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1870
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1871
  have h1872 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1872
  have h1873 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1873
  have h1874 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1870
    let h_nonempty := h1871
    let h_no_bot := h1872
    let h_countable := h1873
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1870
    let h_nonempty := h1871
    let h_no_bot := h1872
    let h_countable := h1873
    let h_countable_coinitial := h1874
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1097 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1096 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1098 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1097 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1099 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1877 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic7 _ _ fact1098 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1100 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1880 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1881 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic48 _ _ _ fact1071 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1101 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h1886 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1886
  (by
    let X := ℕᵒᵈ
    let h_countable := h1886
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1102 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic18 _ _ _ fact1101 fact1076 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1103 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact1102 fact1077 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1104 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1074 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1105 : ¬(SeqCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact1075 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1106 : SigmaCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1074 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1107 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic25 _ _ _ fact1063 fact1089 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1108 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1898 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1899 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic49 _ _ _ fact1107 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1109 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1110 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1904 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1905 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic49 _ _ _ fact1109 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1111 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1908 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1909 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic49 _ _ _ fact1091 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1112 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1063 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact1113 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact1063 fact1089 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1114 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic25 _ _ _ fact1112 fact1113 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1115 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1918 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1919 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic49 _ _ _ fact1114 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1116 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact1091 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1117 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1924 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1925 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic49 _ _ _ fact1116 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1118 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1064 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1119 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1120 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact1118 fact1119 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1121 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact1091 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1122 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1936 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1937 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic49 _ _ _ fact1121 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1123 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1124 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1125 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1124 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1126 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact1123 fact1125 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1127 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic25 _ _ _ fact1082 fact1098 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1128 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1948 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1060
  have _h1949 : Nonempty (WithTopology Bool ⊤) := condition1061
  propLogic48 _ _ _ fact1127 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1129 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1952 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic70 _ _ fact827 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1130 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1131 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact802 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1132 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1959 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1133 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1134 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1135 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact814 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1136 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1137 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1138 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact820 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1139 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact831 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1140 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1976 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1141 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1142 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1143 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1983 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1144 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1986 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1145 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact813 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1146 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact845 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1147 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1148 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1149 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact827 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1150 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1151 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1150 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1152 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2003 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1153 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2006 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1154 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2009 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1155 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2012 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1156 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2015 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1157 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1158 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2020 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic58 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1159 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1160 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1161 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1160 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1162 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic4 _ _ fact1161 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1163 : Nonempty TopologyByExample.CountableBouquet := by
  have h2029 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h2029
theorem fact1164 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2030 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1165 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1166 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1167 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1168 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic1 _ _ fact1167 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1169 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1170 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1171 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1172 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1171 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1173 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic4 _ _ fact1172 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1174 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact1175 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1174 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1176 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic4 _ _ fact1175 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1177 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2051 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1178 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1179 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1180 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2058 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1181 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2061 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1182 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic5 _ _ fact1167 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1183 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic1 _ _ fact1182 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1184 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1185 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic4 _ _ fact1184 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1186 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1187 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1188 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1189 : T0Space TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1188 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1190 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic4 _ _ fact1189 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1191 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2078 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CountableBouquet)))
theorem fact1192 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2081 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact1193 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2084 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1194 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2087 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CountableBouquet)))
theorem fact1195 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2090 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact1196 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1197 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2095 : Nonempty TopologyByExample.CountableBouquet := condition1163
  propLogic58 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CountableBouquet)))
theorem fact1198 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1199 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1198 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1200 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1201 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2100 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2099 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1200 h2100
    exact h2099
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1202 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2104 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2103 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1200 h2104
    exact h2103
theorem fact1203 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1204 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ _ fact1202 fact1203 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1205 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ _ fact1204 fact1203 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1207 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1206 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1208 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1209 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1210 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1211 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1210 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1212 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1213 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1202 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1214 : Nonempty TopologyByExample.OpenLongRay := by
  have h2114 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2114
theorem fact1215 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2115 : Nonempty TopologyByExample.OpenLongRay := condition1214
  propLogic3 _ _ fact1213 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1216 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1217 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1216 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1218 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1219 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ fact1209 fact1218 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1220 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1221 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1220 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1222 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1221 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1223 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1216 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1224 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1201 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1225 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1208 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1226 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1225 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1227 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1198 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1228 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1219 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1229 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1213 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1230 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ fact1207 fact1211 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1231 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1230 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1232 : T25Space TopologyByExample.OpenLongRay :=
  propLogic16 _ _ _ fact1229 fact1204 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1233 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ fact1207 fact1217 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1234 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ fact828 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1235 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2151 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2151
theorem fact1236 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2150 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  have _h2152 : Nonempty TopologyByExample.RealsContinuumPower := condition1235
  propLogic36 _ _ _ fact1234 («conditional_rule.product-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1237 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1238 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic22 _ _ fact1237 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1239 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2157 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic37 _ _ fact1238 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1240 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1241 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1242 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic12 _ _ _ fact1240 fact1241 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1243 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1244 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic12 _ _ _ fact1242 fact1243 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1245 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1246 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic12 _ _ _ fact1244 fact1245 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1247 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1248 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1249 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1248 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1250 : PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic12 _ _ _ fact1247 fact1249 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1251 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact813 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1252 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1251 fact1234 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1253 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2180 : Nonempty TopologyByExample.RealsContinuumPower := condition1235
  propLogic37 _ _ fact1252 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1254 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1255 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2183 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic37 _ _ fact1254 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1256 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1245 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1257 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic27 _ _ _ fact1256 fact1237 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1258 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2190 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic37 _ _ fact1257 («conditional_rule.product-lindelof-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1259 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1260 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1259 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1261 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic12 _ _ _ fact820 fact1260 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1262 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2197 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  have _h2198 : Nonempty TopologyByExample.RealsContinuumPower := condition1235
  propLogic36 _ _ _ fact831 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1263 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2201 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic37 _ _ fact1237 («conditional_rule.product-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1264 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact1265 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ fact1264 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1266 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h2208 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic5 _ _ fact1265 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1267 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic27 _ _ _ fact827 fact1266 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1268 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2211 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  have _h2212 : Nonempty TopologyByExample.RealsContinuumPower := condition1235
  propLogic36 _ _ _ fact1267 («conditional_rule.product-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1269 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1238 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1270 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2217 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic37 _ _ fact1269 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1271 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1272 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic12 _ _ _ fact1271 fact1256 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1273 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1254 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1274 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2226 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic37 _ _ fact1273 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1275 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1276 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic12 _ _ _ fact845 fact1275 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1277 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  propLogic5 _ _ fact1253 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))))
theorem fact1278 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2233 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  have _h2234 : Nonempty TopologyByExample.RealsContinuumPower := condition1235
  propLogic36 _ _ _ fact828 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1279 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact1251 fact828 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1280 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2239 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  have _h2240 : Nonempty TopologyByExample.RealsContinuumPower := condition1235
  propLogic36 _ _ _ fact1279 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1281 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1282 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact1281 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1283 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact1284 : CompletelyRegularSpace ℝ :=
  propLogic3 _ _ fact1283 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact1285 : CompletelyRegularSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1284 fact1284 («conditional_rule.sum-completely-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1286 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic6 _ _ _ fact1283 fact1281 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact1287 : ¬(CountablyCompactSpace ℝ) :=
  propLogic22 _ _ fact1286 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact1288 : ¬(CountablyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ fact1287 («conditional_rule.sum-countably-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1289 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1290 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact1289 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1291 : FirstCountableTopology ℝ :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1292 : FirstCountableTopology (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1291 fact1291 («conditional_rule.sum-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1293 : LindelofSpace ℝ :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1294 : LindelofSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1293 fact1293 («conditional_rule.sum-lindelof» (X := (ℝ)) (Y := (ℝ)))
theorem fact1295 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1296 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact1295 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1297 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1296 fact1296 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact1298 : RegularSpace ℝ :=
  propLogic2 _ _ fact1284 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1299 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1298 fact1298 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1300 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact1301 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact1300 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact1302 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1301 fact1301 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1303 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1304 : T2Space ℝ :=
  propLogic2 _ _ fact1303 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1305 : T1Space ℝ :=
  propLogic3 _ _ fact1304 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1306 : T0Space ℝ :=
  propLogic3 _ _ fact1305 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1307 : T0Space (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1306 fact1306 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
theorem fact1308 : T1Space (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1305 fact1305 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact1309 : T2Space (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1304 fact1304 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
theorem fact1310 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1311 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact1310 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1312 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2 _ _ fact1311 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1313 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic3 _ _ fact1312 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1314 : T25Space ℝ :=
  propLogic2 _ _ fact1313 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1315 : T25Space (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1314 fact1314 («conditional_rule.sum-urysohn» (X := (ℝ)) (Y := (ℝ)))
theorem fact1316 : WeaklyLocallyCompactSpace ℝ :=
  propLogic2 _ _ fact1300 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact1317 : WeaklyLocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ fact1316 fact1316 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1318 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1319 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1320 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1321 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic30 _ _ _ fact1319 fact1320 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1322 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic22 _ _ fact1321 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1323 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1319 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1324 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1323 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1325 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1326 : R0Space TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1325 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1327 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic12 _ _ _ fact1324 fact1326 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1328 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1329 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1330 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic110 _ _ fact1318 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1331 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1319 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1332 : T0Space TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1325 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1333 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic17 _ _ _ fact1327 fact1332 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1334 : Nonempty TopologyByExample.RadialInterval := by
  have h2325 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h2325
theorem fact1335 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h2326 : Nonempty TopologyByExample.RadialInterval := condition1334
  propLogic3 _ _ fact1325 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1336 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic5 _ _ fact1330 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1337 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1338 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1337 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1339 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1338 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1340 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1327 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1341 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic5 _ _ fact1320 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1342 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic121 _ _ _ fact1318 fact1331 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1343 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic5 _ _ fact1321 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1344 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic5 _ _ fact1336 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1345 : T25Space TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1333 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1346 : T2Space TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1345 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1347 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic35 _ _ _ fact1319 fact1320 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1348 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1349 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1350 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1348 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1351 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1350 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1352 : ¬(∀ s : Set TopologyByExample.RadialPlane, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic110 _ _ fact1349 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1353 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_frechetUrysohnSpace
theorem fact1354 : ¬(FirstCountableTopology TopologyByExample.RadialPlane) :=
  propLogic22 _ _ fact1353 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1355 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1356 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1355 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1357 : ¬(LindelofSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact1352 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialPlane)))
theorem fact1358 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1359 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1358 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1360 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1359 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1361 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1362 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic22 _ _ fact1361 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1363 : ¬(SecondCountableTopology TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact1354 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialPlane)))
theorem fact1364 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1365 : ¬(SigmaCompactSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ fact1357 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialPlane)))
theorem fact1366 : T25Space TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1356 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1367 : T2Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1366 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1368 : T1Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1367 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
theorem fact1369 : T0Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1370 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic13 _ _ _ fact1367 fact1362 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1371 : SigmaCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact714 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1372 : LindelofSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact1371 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1373 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic84 _ _ _ fact636 fact637 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1374 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact1373 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1375 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic30 _ _ _ fact707 fact1374 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1376 : ¬(LocallyConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic37 _ _ fact1375 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1377 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact1375 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1378 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic37 _ _ fact1377 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1379 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic5 _ _ fact661 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1380 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic37 _ _ fact1374 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1381 : ¬(SecondCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic5 _ _ fact661 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1382 : Countable ℚ := inferInstance
theorem fact1383 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic3 _ _ fact1382 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact1384 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1385 : ParacompactSpace ℚ :=
  propLogic2 _ _ fact1384 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1386 : T2Space ℚ :=
  propLogic2 _ _ fact1384 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact1387 : NormalSpace ℚ :=
  propLogic12 _ _ _ fact1385 fact1386 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1388 : RegularSpace ℚ :=
  propLogic2 _ _ fact1384 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1389 : R0Space ℚ :=
  propLogic3 _ _ fact1388 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact1390 : CompletelyRegularSpace ℚ :=
  propLogic12 _ _ _ fact1387 fact1389 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact1391 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1392 : ¬(DiscreteTopology ℚ) :=
  propLogic22 _ _ fact1391 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1393 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact1384 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1394 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic33 _ _ _ fact1383 fact1392 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact1395 : ZeroDimensionalSpace ℚ :=
  propLogic16 _ _ _ fact1382 fact1390 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1396 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic6 _ _ _ fact1386 fact1394 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact1397 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic30 _ _ _ fact1395 fact1396 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact1398 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic2 _ _ fact1382 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem fact1399 : T1Space ℚ :=
  propLogic3 _ _ fact1386 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1400 : T0Space ℚ :=
  propLogic3 _ _ fact1399 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1401 : TotallySeparatedSpace ℚ :=
  propLogic15 _ _ _ fact1395 fact1400 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact1402 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ fact1401 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact1403 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1404 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic22 _ _ fact1403 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1405 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1406 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic22 _ _ fact1405 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1407 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1408 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic22 _ _ fact1403 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1409 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1410 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1409 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1411 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2449 : Nonempty TopologyByExample.RealsContinuumPower := condition1235
  propLogic3 _ _ fact1410 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1412 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1407 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1413 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1254 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1414 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic31 _ _ _ fact1409 fact1237 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1415 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic31 _ _ _ fact1409 fact1412 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1416 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1410 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1417 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic25 _ _ _ fact1249 fact1408 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1418 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1417 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1419 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic16 _ _ _ fact1416 fact1256 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1420 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic25 _ _ _ fact1260 fact1414 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1421 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1422 : Nonempty TopologyByExample.LongRay := by
  have h2471 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h2471
theorem fact1423 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2472 : Nonempty TopologyByExample.LongRay := condition1422
  have _h2473 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic51 _ _ _ fact1421 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1424 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1423 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1425 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h2481 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2481
  (by
    let X := ℕ
    let h_infinite := h2481
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1426 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1425 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1427 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2485 : Countable ℕ := inferInstance
  let : Countable ℕ := h2485
  have h2486 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2486
  (by
    let X := ℕ
    let h_countable := h2485
    let h_infinite := h2486
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1428 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact1427 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1429 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic26 _ _ _ fact1426 fact1428 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1430 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1429 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1431 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1430 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1432 : Countable (CofiniteTopology ℕ) :=
  have h2494 : Countable ℕ := inferInstance
  let : Countable ℕ := h2494
  (by
    let X := ℕ
    let h_countable := h2494
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1433 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1434 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h2498 : Countable ℕ := inferInstance
  let : Countable ℕ := h2498
  (by
    let X := ℕ
    let h_countable := h2498
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1435 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1436 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2501 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2501
  (by
    let X := ℕ
    let h_infinite := h2501
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1437 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1438 : Nonempty (CofiniteTopology ℕ) := by
  have h2503 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2503
  have h2502 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2503
    exact (inferInstance))
  exact h2502
theorem fact1439 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2504 : Nonempty (CofiniteTopology ℕ) := condition1438
  propLogic28 _ _ _ _ _ _ fact1433 fact1434 fact1435 fact1436 fact1437 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1440 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ _ fact1432 fact1439 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1441 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1440 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1442 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1433 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1443 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1444 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1442 fact1443 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1445 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2514 : Nonempty TopologyByExample.LongRay := condition1422
  propLogic7 _ _ fact226 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1446 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1445 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1447 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact1448 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic22 _ _ fact1447 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1449 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2521 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic7 _ _ fact1448 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1450 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1449 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1451 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1452 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1453 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1452 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1454 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1453 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1455 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1454 fact309 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1456 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1451 fact1455 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1457 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2536 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2536
  (by
    let X := ℕ
    let h_infinite := h2536
    exact (inferInstance))
theorem fact1458 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact1457 fact1427 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1459 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1458 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1460 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2542 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2542
  (by
    let X := ℕ
    let h_infinite := h2542
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1461 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1460 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1462 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1461 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1463 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1429 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1464 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact1430 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1465 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1464 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1466 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1435 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1467 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact1460 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1468 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ _ fact1466 fact1467 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1469 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1468 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1470 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1471 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact1470 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1472 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic22 _ _ fact1471 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1473 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2565 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic7 _ _ fact1472 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1474 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1473 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1475 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2570 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic7 _ _ fact1471 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1476 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1475 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1477 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1478 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1477 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1479 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact1448 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1480 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2579 : Nonempty TopologyByExample.LongRay := condition1422
  have _h2580 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic51 _ _ _ fact1479 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1481 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1480 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1482 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1483 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h2588 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h2587 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1482 h2588
    exact h2587
theorem fact1484 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact1483 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1485 : T0Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1486 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1485 fact246 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1487 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1466 fact1486 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1488 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1484 fact213 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1489 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1435 fact1488 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1490 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1460 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1491 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1467 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1492 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1493 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact1492 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1494 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1495 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic36 _ _ _ fact1494 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1496 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1497 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1498 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic17 _ _ _ fact1496 fact1497 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1499 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1498 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1500 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1501 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2613 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2612 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1500 h2613
    exact h2612
theorem fact1502 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1503 : RegularSpace TopologyByExample.LongLine :=
  propLogic12 _ _ _ fact1501 fact1502 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1504 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic12 _ _ _ fact1503 fact1502 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1505 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1499 fact1504 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1506 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1496 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1507 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1508 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1507 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1509 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1506 fact1508 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1510 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1506 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1511 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1508 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1512 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1510 fact1511 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1513 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1514 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1515 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1513 fact1514 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1516 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact1517 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic22 _ _ fact1516 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1518 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact1517 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1519 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1520 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1521 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1520 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1522 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1521 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1523 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1519 fact1522 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1524 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1525 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic36 _ _ _ fact1524 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1526 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic5 _ _ fact1494 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1527 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic22 _ _ fact1526 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1528 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic36 _ _ _ fact1527 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1529 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic17 _ _ _ fact1496 fact1497 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1530 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2654 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2653 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1500 h2654
    exact h2653
theorem fact1531 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1530 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1532 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1529 fact1531 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1533 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic36 _ _ _ fact1526 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1534 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1496 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1535 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic12 _ _ _ fact1497 fact1534 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1536 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1535 fact1503 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1537 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1538 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic22 _ _ fact1537 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1539 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic36 _ _ _ fact1538 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1540 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic36 _ _ _ fact1537 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1541 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1513 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1542 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1541 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1543 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1542 fact1506 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1544 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1543 fact1507 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1545 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic5 _ _ fact1517 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1546 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact1545 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1547 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1497 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1548 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1547 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1549 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact1501 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1550 : T0Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact1549 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1551 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1548 fact1550 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1552 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1547 fact1549 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1553 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1497 fact1501 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1554 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1548 fact1535 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1555 : T25Space TopologyByExample.LongLine :=
  propLogic16 _ _ _ fact1550 fact1503 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1556 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1554 fact1555 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1557 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1558 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1559 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1558 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1560 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact991 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1561 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1562 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1561 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1563 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1562 fact995 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1564 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1565 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1564 fact1000 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1566 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1567 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1566 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1568 : Nonempty TopologyByExample.Helly.Space := by
  have h2719 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h2719
theorem fact1569 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h2720 : Nonempty TopologyByExample.Helly.Space := condition1568
  propLogic3 _ _ fact1567 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1570 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic122 _ _ _ fact1569 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1571 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact983 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1572 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1573 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1572 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1574 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1573 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1575 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1574 fact1005 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1576 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1573 fact1004 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1577 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic17 _ _ _ fact1561 fact1566 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1578 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1577 fact1008 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1579 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic5 _ _ fact1558 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1580 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1579 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1581 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact990 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1582 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1583 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic5 _ _ fact1582 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1584 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1583 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1585 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1586 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1585 fact1011 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1587 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1564 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1588 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1587 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1589 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic16 _ _ _ fact1588 fact1562 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1590 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1589 fact994 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1591 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact984 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1592 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1561 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1593 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1592 fact1017 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1594 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1595 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact1430 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1596 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic60 _ _ _ fact1595 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1597 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact991 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1598 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1599 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact995 fact1598 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1600 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1601 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact996 fact1600 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1602 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1434 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1603 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1602 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1604 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1000 fact1603 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1605 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact983 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1606 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1451 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1607 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1005 fact1606 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1608 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact1458 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1609 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic60 _ _ _ fact1608 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1610 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact1007 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1611 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1612 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1008 fact1611 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1613 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact1009 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1614 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact990 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1615 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact1010 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1616 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1617 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1616 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1618 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1011 fact1617 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1619 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1620 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact994 fact1619 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1621 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact984 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1622 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1466 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1623 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact987 fact1622 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1624 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1625 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1626 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic36 _ _ _ fact1016 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1627 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1628 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1017 fact1627 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1629 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact259 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1630 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact267 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1631 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1632 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact1631 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1633 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic1 _ _ fact276 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1634 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic1 _ _ fact281 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1635 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact275 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1636 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1637 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact284 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1638 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact266 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1639 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic1 _ _ fact287 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1640 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact292 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1641 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic1 _ _ fact273 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1642 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic1 _ _ fact293 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1643 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic89 _ _ fact268 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1644 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic92 _ _ fact259 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1645 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1646 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic3 _ _ fact1645 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact1647 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact1648 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic4 _ _ fact1647 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1649 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic56 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
theorem fact1650 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
theorem fact1651 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1650 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1652 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic4 _ _ fact1651 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1653 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact1654 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1653 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1655 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact1656 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact1657 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic30 _ _ _ fact1655 fact1656 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1658 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic22 _ _ fact1657 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1659 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic31 _ _ _ fact1654 fact1658 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1660 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic7 _ _ fact1659 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1661 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1654 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1662 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic6 _ _ _ fact1661 fact1658 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1663 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic7 _ _ fact1662 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1664 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic7 _ _ fact1656 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1665 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic4 _ _ fact1655 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1666 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1667 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h2899 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h2898 : CompactSpace TopologyByExample.DoubleArrow := propLogic3 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact1666 h2899
    exact h2898
theorem fact1668 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1667 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1669 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic4 _ _ fact1668 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1670 : T2Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1653 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact1671 : T1Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1670 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1672 : T0Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1671 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1673 : T0Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic89 _ _ fact1672 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1674 : T1Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic89 _ _ fact1671 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1675 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic89 _ _ fact1667 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1676 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic7 _ _ fact1423 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1677 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1678 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic22 _ _ fact1677 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1679 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic7 _ _ fact1678 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1680 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1681 : RegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact1483 fact1680 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1682 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact1681 fact1680 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1683 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1682 fact301 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1684 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic89 _ _ fact1683 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1685 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact1443 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1686 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1445 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1687 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic56 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1688 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1449 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1689 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact1455 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1690 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1453 fact308 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1691 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic9 _ _ fact1690 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1692 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2944 : Nonempty TopologyByExample.LongRay := condition1422
  have _h2945 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic53 _ _ _ fact311 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1693 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic7 _ _ fact1692 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1694 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic7 _ _ fact1677 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1695 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1696 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2952 : Nonempty TopologyByExample.ContinuumCube := condition217
  propLogic7 _ _ fact1695 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1697 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1696 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1698 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1681 fact313 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1699 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact1698 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1700 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic7 _ _ fact1473 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1701 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1475 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1702 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1477 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1703 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1480 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1704 : T0Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic89 _ _ fact1486 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1705 : T1Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic89 _ _ fact1488 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1706 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1483 fact212 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1707 : T2Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact1706 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1708 : T25Space TopologyByExample.LongRay :=
  propLogic16 _ _ _ fact1485 fact1681 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1709 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1708 fact317 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1710 : T25Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic89 _ _ fact1709 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1711 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic92 _ _ fact1423 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1712 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h2984 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h2984
theorem fact1713 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2985 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1712
  propLogic58 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1714 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1715 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1714 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1716 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact299 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1717 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1716 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1718 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1719 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic26 _ _ _ fact148 fact1718 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1720 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact1719 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1721 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact1720 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1722 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1721 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1723 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic92 _ _ fact1722 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1724 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1725 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1724 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))))
theorem fact1726 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact126 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1727 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic1 _ _ fact1726 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1728 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1729 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic1 _ _ fact1728 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1730 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact133 fact231 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1731 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact1730 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1732 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact115 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1733 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1732 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1734 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact116 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1735 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1734 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1736 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1737 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1736 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1738 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1737 fact312 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1739 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1740 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact1739 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1741 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1740 fact304 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1742 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic90 _ _ _ fact1738 fact1741 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1743 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact1719 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1744 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1743 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1745 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic1 _ _ fact1744 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1746 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact1720 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1747 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1746 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1748 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact240 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1749 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1748 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1750 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1751 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1750 fact314 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1752 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact1751 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1753 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact145 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1754 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic1 _ _ fact1753 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1755 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic36 _ _ _ fact111 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1756 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic1 _ _ fact1755 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1757 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic92 _ _ fact1714 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1758 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1759 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact1758 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1760 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1494 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1761 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact1760 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1762 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact991 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1763 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact1762 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1764 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1506 fact995 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1765 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic4 _ _ fact1764 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1766 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1513 fact1000 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1767 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic4 _ _ fact1766 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1768 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact983 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1769 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1768 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1770 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1519 fact1005 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1771 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1770 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1772 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1524 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1773 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact1772 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1774 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1527 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1775 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact1774 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1776 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1529 fact1008 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1777 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1510 fact996 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1778 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic90 _ _ _ fact1776 fact1777 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1779 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1526 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1780 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1779 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1781 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact990 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1782 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact1781 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1783 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1538 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1784 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact1783 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1785 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic36 _ _ _ fact1537 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1786 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1785 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1787 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1543 fact994 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1788 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic4 _ _ fact1787 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1789 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact984 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1790 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1789 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1791 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1548 fact987 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1792 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic89 _ _ fact1791 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1793 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1794 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact1793 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1795 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1796 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact1795 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1797 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1016 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1798 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact1797 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1799 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact1758 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1800 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1594 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1801 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic7 _ _ fact1800 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1802 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic39 _ _ _ fact299 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1803 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic7 _ _ fact1802 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1804 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1597 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1805 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic92 _ _ fact1804 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1806 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic82 _ _ _ fact222 fact1599 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1807 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic4 _ _ fact1806 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1808 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic39 _ _ _ fact226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1809 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic1 _ _ fact1808 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1810 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1605 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1811 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic1 _ _ fact1810 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1812 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic82 _ _ _ fact309 fact1607 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1813 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic2 _ _ fact1812 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1814 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1609 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1815 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic7 _ _ fact1814 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1816 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic39 _ _ _ fact311 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1817 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic7 _ _ fact1816 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1818 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic82 _ _ _ fact312 fact1612 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1819 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic82 _ _ _ fact304 fact1601 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1820 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic90 _ _ _ fact1818 fact1819 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1821 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic39 _ _ _ fact310 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1822 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic1 _ _ fact1821 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1823 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1614 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1824 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic7 _ _ fact1823 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1825 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic39 _ _ _ fact240 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1826 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic7 _ _ fact1825 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1827 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic82 _ _ _ fact314 fact1618 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1828 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic4 _ _ fact1827 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1829 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic39 _ _ _ fact243 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1830 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic1 _ _ fact1829 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1831 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1621 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1832 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic1 _ _ fact1831 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1833 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic82 _ _ _ fact246 fact1623 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1834 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic89 _ _ fact1833 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1835 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1624 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1836 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic92 _ _ fact1835 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1837 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1625 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1838 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic7 _ _ fact1837 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1839 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1626 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1840 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic92 _ _ fact1839 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1841 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic92 _ _ fact1800 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1842 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h3239 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition809
  propLogic3 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1843 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic94 _ _ _ _ _ fact1842 fact1169 fact1234 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1844 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic95 _ _ _ _ _ fact1842 fact1169 fact802 fact1162 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1845 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic96 _ _ _ _ _ fact1842 fact1169 fact1164 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1846 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic95 _ _ _ _ _ fact1842 fact1169 fact1247 fact1165 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1847 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic94 _ _ _ _ _ fact1842 fact1169 fact1252 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1848 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic96 _ _ _ _ _ fact1842 fact1169 fact1168 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1849 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic97 _ _ _ _ _ fact1842 fact1169 fact1251 fact1170 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1850 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic97 _ _ _ _ _ fact1842 fact1169 fact820 fact1173 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1851 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic98 _ _ _ _ _ fact1842 fact1169 fact831 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1852 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic97 _ _ _ _ _ fact1842 fact1169 fact1242 fact1178 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1853 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic98 _ _ _ _ _ fact1842 fact1169 fact1267 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1854 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic99 _ _ _ _ _ fact1842 fact1169 fact1180 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1855 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic99 _ _ _ _ _ fact1842 fact1169 fact1181 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1856 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic99 _ _ _ _ _ fact1842 fact1169 fact1183 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1857 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic97 _ _ _ _ _ fact1842 fact1169 fact845 fact1185 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1858 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact800 fact1234 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1859 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic98 _ _ _ _ _ fact1842 fact1169 fact1858 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1860 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic98 _ _ _ _ _ fact1842 fact1169 fact828 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1861 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic98 _ _ _ _ _ fact1842 fact1169 fact1279 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
