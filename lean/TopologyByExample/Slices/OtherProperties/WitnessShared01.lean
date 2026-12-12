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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.LambdaCovering
public import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaLocalConnectedness
public import TopologyByExample.Spaces.LambdaMetacompactness
public import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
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
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.FortissimoSpaces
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
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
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
public import TopologyByExample.Theorems.WeightExamples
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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact2 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact3 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact4 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic11 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact6 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact7 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact9 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact12 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact14 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition15 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h18 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h18
theorem fact16 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h19 : Nonempty TopologyByExample.AlexandroffSquare := condition15
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : SigmaCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : LindelofSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic11 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic26 _ _ _ fact3 fact24 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact29 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic50 _ _ _ fact7 fact12 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : T25Space TopologyByExample.AlexandroffSquare :=
  propLogic18 _ _ _ fact29 fact25 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic50 _ _ _ fact7 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
theorem fact35 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact36 : CompactSpace TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.compactSpace
theorem fact37 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_stronglyConnectedSpace
theorem fact38 : ¬(NormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic91 _ _ _ _ fact36 fact35 fact37 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact39 : ¬(CompletelyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact40 : T0Space TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.t0Space
theorem fact41 : ¬(T1Space TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_t1Space
theorem fact42 : ¬(R0Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic19 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact43 : ¬(RegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact44 : ¬(CompletelyRegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact45 : ¬(LocallyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic46 _ _ _ fact34 fact37 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact46 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact47 : ¬(T2Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact48 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact49 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic46 _ _ _ fact35 fact37 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact50 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact51 : SigmaCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact52 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact53 : ¬(TotallySeparatedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact54 : ¬(T25Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact55 : WeaklyLocallyCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact56 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic2 _ _ _ fact40 fact53 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact57 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact58 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact59 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact60 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact61 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic16 _ _ _ fact59 fact60 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact62 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact63 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact64 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact65 : NormalSpace TopologyByExample.Butterfly :=
  propLogic16 _ _ _ fact59 fact64 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact66 : R0Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact67 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic26 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact68 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact69 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact70 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact64 fact58 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact71 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact72 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact73 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact74 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact75 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact76 : T25Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact77 : T2Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact78 : T1Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition79 : Nonempty TopologyByExample.Butterfly := by
  have h120 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h120
theorem fact80 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h121 : Nonempty TopologyByExample.Butterfly := condition79
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact81 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact82 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact83 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact59 fact82 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact84 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact85 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact86 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact87 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact88 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact89 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact88 fact81 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact90 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic16 _ _ _ fact59 fact64 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact91 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact92 : T0Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact93 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic50 _ _ _ fact69 fact72 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact94 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact95 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic27 _ _ _ fact66 fact82 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact96 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic50 _ _ _ fact69 fact82 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact97 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact98 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact99 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact100 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact101 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact102 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact103 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact104 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact105 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic27 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact106 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact107 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic92 _ _ _ _ fact100 fact102 fact106 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact108 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic13 _ _ _ fact99 fact107 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact109 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact110 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact111 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact112 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact113 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact114 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact115 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact116 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic20 _ _ _ fact100 fact115 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact117 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic5 _ _ _ fact112 fact111 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact118 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact119 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact120 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic2 _ _ _ fact100 fact118 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact121 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact122 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact123 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact124 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact125 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact126 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact127 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact128 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact129 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic13 _ _ _ fact125 fact128 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact130 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact131 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact132 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact133 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact134 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact135 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic27 _ _ _ fact134 fact123 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact136 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact137 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact138 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact139 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition140 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h214 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h214
theorem fact141 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h215 : Nonempty TopologyByExample.CircleTwoOrigins := condition140
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact142 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact143 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact144 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact145 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact146 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact147 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact148 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact149 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact150 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic18 _ _ _ fact149 fact133 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact151 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact152 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact153 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact154 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic13 _ _ _ fact153 fact127 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact155 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic50 _ _ _ fact132 fact136 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact156 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact157 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition158 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h249 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h250 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h249
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h250
  have h248 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h249
    let h_nonempty := h250
    exact (inferInstance))
  exact h248
theorem fact159 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h251 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact160 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h255 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h255
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact161 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact160 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact162 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact163 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact162 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact164 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact165 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h264 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact166 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact167 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic31 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact168 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact169 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact170 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact169 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact171 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact172 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact173 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact172 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact174 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact175 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h283 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic11 _ _ _ fact160 fact174 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact176 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact177 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact178 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact179 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact178 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact180 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic31 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact181 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact182 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h298 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact183 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact184 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact185 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact184 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact186 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact185 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact187 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h308 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact188 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h313 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h313
  have h314 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h313
    let h_countable_bounded := h314
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact189 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact190 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic21 _ _ fact189 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact191 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic31 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact192 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact160 fact184 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact193 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact192 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact194 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact177 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact195 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact174 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact196 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h328 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact197 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h331 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact198 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h334 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact199 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact200 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact201 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ fact200 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact202 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h343 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition158
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact203 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact204 : CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic33 _ _ fact203 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact205 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact206 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition207 : Nontrivial TopologyByExample.ContinuumCube := by
  have h351 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h351
theorem fact208 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h352 : Nontrivial TopologyByExample.ContinuumCube := condition207
  propLogic74 _ _ fact206 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact209 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition210 : Nonempty TopologyByExample.ContinuumCube := by
  have h357 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h357
theorem fact211 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h358 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic32 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact212 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact213 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic31 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact214 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact215 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact216 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic33 _ _ fact215 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact217 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact218 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic12 _ _ fact217 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact219 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ _ _ fact203 fact206 fact218 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact220 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ fact219 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact221 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h377 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic4 _ _ fact206 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact222 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact223 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact224 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact225 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic33 _ _ fact224 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact226 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic31 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact227 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact228 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h392 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact229 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact230 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h396 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic32 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact231 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact232 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ fact231 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact233 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic31 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.ContinuumCube)))
theorem fact234 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact235 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ fact234 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact236 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic33 _ _ fact223 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact237 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact206 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact238 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic33 _ _ fact237 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact239 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h413 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact240 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h416 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic32 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact241 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h419 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic32 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact242 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact243 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact244 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic33 _ _ fact243 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact245 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h428 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact246 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h431 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h431
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact247 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h433 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h434 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h433
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h434
  have h435 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h433
    let h_uncountable := h434
    exact (inferInstance))
  let : Infinite ℝ := h435
  (by
    let X := ℝ
    let h_continuum := h433
    let h_uncountable := h434
    let h_infinite := h435
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact248 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact249 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact250 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact251 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact252 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact253 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact254 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact255 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h449 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h450 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h449
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h450
  (by
    let X := ℝ
    let h_continuum := h449
    let h_uncountable := h450
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact256 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic50 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact257 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic93 _ _ _ _ _ fact250 fact252 fact253 fact256 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact258 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact259 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact260 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h460 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h461 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h460
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h461
  have h462 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h460
    let h_uncountable := h461
    exact (inferInstance))
  let : Infinite ℝ := h462
  (by
    let X := ℝ
    let h_continuum := h460
    let h_uncountable := h461
    let h_infinite := h462
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact261 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact262 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic20 _ _ _ fact259 fact261 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact263 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact264 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h467 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h468 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h467
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h468
  have h469 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h467
    let h_uncountable := h468
    exact (inferInstance))
  let : Infinite ℝ := h469
  (by
    let X := ℝ
    let h_continuum := h467
    let h_uncountable := h468
    let h_infinite := h469
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition265 : Nonempty (CofiniteTopology ℝ) := by
  have h472 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h473 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h472
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h473
  have h474 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h472
    let h_uncountable := h473
    exact (inferInstance))
  let : Infinite ℝ := h474
  have h471 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h472
    let h_uncountable := h473
    let h_infinite := h474
    exact (inferInstance))
  exact h471
theorem fact266 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h475 : Nonempty (CofiniteTopology ℝ) := condition265
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact267 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h478 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h479 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h478
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h479
  have h480 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h478
    let h_uncountable := h479
    exact (inferInstance))
  let : Infinite ℝ := h480
  (by
    let X := ℝ
    let h_continuum := h478
    let h_uncountable := h479
    let h_infinite := h480
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact268 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact269 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact270 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h486 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h486
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact271 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact272 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact274 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact275 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact276 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact277 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact278 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic50 _ _ _ fact264 fact277 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact279 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact280 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact281 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ _ fact259 fact279 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact282 : BaireSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.baire
theorem fact283 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact284 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact285 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact286 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact287 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact288 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact289 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact290 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact291 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic19 _ _ _ fact286 fact290 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact292 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact291 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact293 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact294 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact295 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact286 fact288 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact296 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact294 fact295 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact297 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact286 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact298 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact299 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact300 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact285 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact301 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic94 _ _ _ _ fact282 fact285 fact298 (fun _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact302 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact303 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ _ fact300 fact299 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact304 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.weightAtMostContinuum
theorem fact305 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact304 fact298 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact306 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact307 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact308 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition309 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := by
  have h546 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  exact h546
theorem fact310 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h547 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := condition309
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact311 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact312 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact313 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact314 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact315 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact316 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic46 _ _ _ fact297 fact289 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact317 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic50 _ _ _ fact284 fact305 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact318 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic50 _ _ _ fact302 fact308 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact319 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic50 _ _ _ fact285 fact312 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact320 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact321 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic50 _ _ _ fact285 fact288 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact322 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic50 _ _ _ fact297 fact303 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact323 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact324 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact325 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact326 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact328 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact329 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact330 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact331 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic26 _ _ _ fact329 fact330 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact332 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact333 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact334 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact335 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact336 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic2 _ _ _ fact334 fact335 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact337 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic95 _ _ _ _ _ fact331 fact330 fact332 fact336 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact338 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact339 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact340 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact341 : R0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact342 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic26 _ _ _ fact331 fact341 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact343 : ¬(DiscreteTopology TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact344 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic6 _ _ _ fact332 fact343 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact345 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact346 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact345 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact347 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic9 _ _ _ fact346 fact338 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact348 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact345 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact349 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic13 _ _ _ fact332 fact343 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact350 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact351 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic9 _ _ _ fact350 fact343 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact352 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact353 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact354 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact355 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic5 _ _ _ fact328 fact338 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact356 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic18 _ _ _ fact334 fact353 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact357 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic96 _ _ _ _ fact330 fact332 fact336 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact358 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact359 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact360 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact361 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact362 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact363 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact364 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact365 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact366 : T2Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact367 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic26 _ _ _ fact364 fact366 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact368 : T1Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact369 : R0Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact368 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact370 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic26 _ _ _ fact367 fact369 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact371 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact372 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact373 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact374 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ _ fact371 fact373 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact375 : ¬(CountablyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic9 _ _ _ fact364 fact359 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact376 : FirstCountableTopology TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompleteErdos)))
theorem fact377 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic13 _ _ _ fact371 fact373 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact378 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact379 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_nowhereLocallyCompact
theorem fact380 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact381 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact382 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact383 : ¬(SeqCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic5 _ _ _ fact361 fact359 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact384 : T0Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact368 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact385 : T25Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition386 : Nonempty TopologyByExample.CompleteErdos := by
  have h678 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h678
theorem fact387 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  have _h679 : Nonempty TopologyByExample.CompleteErdos := condition386
  propLogic97 _ _ fact379 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact388 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
theorem fact389 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.countable
theorem fact390 : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
theorem fact391 : CountablyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact392 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
theorem fact393 : ¬(PerfectlyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic50 _ _ _ fact391 fact392 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact394 : ¬(NormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic98 _ _ _ _ fact389 fact390 fact393 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact395 : ¬(CompletelyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact394 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact396 : HereditarilyLindelofSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact397 : ¬(RegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic2 _ _ _ fact396 fact393 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact398 : ¬(CompletelyRegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact399 : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
theorem fact400 : TotallyDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic15 _ _ _ fact399 fact390 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact401 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact402 : ¬(DiscreteTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact401 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact403 : ¬(PreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic6 _ _ _ fact400 fact402 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact404 : ¬(TopologyByExample.SubmetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic2 _ _ _ fact391 fact401 (fun _ _ ↦ «conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact405 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic46 _ _ _ fact389 fact404 (fun _ _ ↦ «conditional_rule.countable-functionally-hausdorff-implies-submetrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact406 : ¬(LocallyConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic13 _ _ _ fact400 fact402 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact407 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic15 _ _ _ fact389 fact390 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact408 : ¬(LocallyPathConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ _ fact407 fact402 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact409 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact410 : ¬(SecondCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact411 : TopologicalSpace.SeparableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact412 : T0Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact413 : WeaklyLocallyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact414 : ¬(T2Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic13 _ _ _ fact413 fact397 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact415 : ¬(TotallySeparatedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact416 : ¬(T25Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact414 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact417 : ¬(ZeroDimensionalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact418 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact419 : ¬(Finite ℕ) :=
  have h736 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h736
  (by
    let X := ℕ
    let h_infinite := h736
    exact (Infinite.not_finite))
theorem fact420 : ¬(CompactSpace ℕ) :=
  propLogic20 _ _ _ fact418 fact419 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition421 : Nonempty ℕ := by
  have h739 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h739
  have h738 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h739
    exact (inferInstance))
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition422 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h742 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h742
  have h741 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h742
    exact (inferInstance))
  exact h741
theorem fact423 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h740 : Nonempty ℕ := condition421
  have _h743 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic78 _ _ _ fact420 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact424 : ¬(CompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact423 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact425 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact426 : CompletelyRegularSpace ℕ :=
  propLogic3 _ _ fact425 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact427 : RegularSpace ℕ :=
  propLogic3 _ _ fact426 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact428 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact429 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact430 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact429 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact431 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact432 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic75 _ _ _ fact427 fact431 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact433 : RegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic22 _ _ fact432 («conditional_rule.countable-power-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact434 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact435 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact434 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact436 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact437 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic75 _ _ _ fact435 fact436 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact438 : SecondCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic22 _ _ fact437 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact439 : HereditarilyLindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact438 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact440 : PerfectlyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic16 _ _ _ fact433 fact439 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact441 : CompletelyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact440 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact442 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic75 _ _ _ fact426 fact430 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact443 : CompletelyRegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic22 _ _ fact442 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact444 : Countable ℕ :=
  have h783 : Countable ℕ := inferInstance
  let : Countable ℕ := h783
  (by
    let X := ℕ
    let h_countable := h783
    exact (inferInstance))
theorem fact445 : LindelofSpace ℕ :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact446 : ¬(CountablyCompactSpace ℕ) :=
  propLogic9 _ _ _ fact445 fact420 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact447 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h786 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic47 _ _ fact446 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact448 : ¬(CountablyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic23 _ _ fact447 («conditional_rule.countable-power-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact449 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact435 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact450 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact451 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic75 _ _ _ fact449 fact450 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact452 : FirstCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic22 _ _ fact451 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact453 : LindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact438 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact454 : ¬(Subsingleton ℕ) :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact455 : ¬(PreconnectedSpace ℕ) :=
  propLogic20 _ _ _ fact418 fact454 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact456 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h805 : Nonempty ℕ := condition421
  have _h806 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic78 _ _ _ fact455 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact457 : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic24 _ _ _ fact456 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact458 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic0 _ _ fact455 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact459 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h813 : Nonempty ℕ := condition421
  have _h814 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic78 _ _ _ fact458 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact460 : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic25 _ _ _ fact459 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact461 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact428 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact462 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h824 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h824
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h824
    exact (not_subsingleton X))
theorem fact463 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic50 _ _ _ fact461 fact462 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact464 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact465 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h827 : Nonempty ℕ := condition421
  have _h828 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic77 _ _ _ fact464 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact466 : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact465 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact467 : NormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic16 _ _ _ fact433 fact453 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact468 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact469 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact436 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact470 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic75 _ _ _ fact468 fact469 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact471 : TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic22 _ _ fact470 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact472 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic0 _ _ fact447 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact473 : ¬(SeqCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact472 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact474 : ¬(SigmaCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic28 _ _ fact423 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact475 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic50 _ _ _ fact428 fact462 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact476 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h851 : Nonempty ℕ := condition421
  have _h852 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic77 _ _ _ fact475 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact477 : ¬(T0Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact476 («conditional_rule.countable-power-t0» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact478 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact479 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h859 : Nonempty ℕ := condition421
  have _h860 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic77 _ _ _ fact478 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact480 : ¬(T1Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact479 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact481 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h865 : Nonempty ℕ := condition421
  have _h866 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic77 _ _ _ fact463 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact482 : ¬(T2Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact481 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact483 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact428 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact484 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic19 _ _ _ fact428 fact462 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact485 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic50 _ _ _ fact483 fact484 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact486 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h877 : Nonempty ℕ := condition421
  have _h878 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic77 _ _ _ fact485 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact487 : ¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact486 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact488 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact489 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h885 : Nonempty ℕ := condition421
  have _h886 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic77 _ _ _ fact488 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact490 : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact489 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact491 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact492 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h893 : Nonempty ℕ := condition421
  have _h894 : Nonempty (WithTopology (ℝ) ⊤) := condition422
  propLogic77 _ _ _ fact491 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact493 : ¬(T25Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact492 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact494 : ¬(WeaklyLocallyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic28 _ _ fact423 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact495 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact496 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic75 _ _ _ fact495 fact429 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact497 : ZeroDimensionalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic22 _ _ fact496 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact498 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact499 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact500 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic6 _ _ _ fact498 fact499 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact501 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact502 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact503 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact504 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic15 _ _ _ fact502 fact503 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact505 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_finiteRank
theorem fact506 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact505 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact507 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic6 _ _ _ fact504 fact506 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact508 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact509 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact510 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact511 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic26 _ _ _ fact498 fact510 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact512 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic17 _ _ _ fact511 fact499 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact513 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact514 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic9 _ _ _ fact510 fact509 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact515 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic6 _ _ _ fact513 fact514 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact516 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact517 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact518 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact519 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact520 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact508 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact521 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact522 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact512 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact523 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic3 _ _ fact502 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact524 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic16 _ _ _ fact513 fact523 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact525 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic18 _ _ _ fact523 fact511 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact526 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact527 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h946 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h946
  have h947 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h946
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h947
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h946
    let h_infinite := h947
    exact (Infinite.not_finite))
theorem fact528 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic20 _ _ _ fact526 fact527 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact529 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact530 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact531 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact532 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic20 _ _ _ fact526 fact531 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact533 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h958 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h958
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h958
    exact (not_countable))
theorem fact534 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic13 _ _ _ fact526 fact533 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact535 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact526 fact533 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact536 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact537 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ fact536 fact528 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact538 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact539 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact540 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact541 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact540 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition542 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h977 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h977
  have h978 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h977
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h978
  have h976 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h977
    let h_infinite := h978
    exact (inferInstance))
  exact h976
theorem fact543 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h979 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition542
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact544 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact545 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact546 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact547 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact545 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact548 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact536 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact549 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact550 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact551 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact552 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic27 _ _ _ fact551 fact533 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact553 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact554 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ _ fact538 fact528 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact555 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact544 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact556 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact551 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact557 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic16 _ _ _ fact529 fact556 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact558 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact559 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic18 _ _ _ fact556 fact550 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact560 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact561 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact562 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact563 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact564 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact565 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact566 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact567 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact568 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact569 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact568 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact570 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact571 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact572 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact573 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact574 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact575 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact561 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact576 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact577 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact561 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact578 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact561 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact579 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact578 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact580 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact581 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact582 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact568 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact583 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact564 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact584 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact585 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic15 _ _ _ fact571 fact575 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact586 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact587 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact574 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact588 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact589 : T0Space TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact584 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact590 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic50 _ _ _ fact571 fact580 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact591 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ _ fact588 fact580 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact592 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact593 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact594 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact595 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact577 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact596 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact567 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact597 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact598 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1072 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1071 : CompactSpace TopologyByExample.DoubleArrow := propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact597 h1072
    exact h1071
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact599 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1075 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h1074 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic3 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact597 h1075
    exact h1074
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact600 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1076 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h1073 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic4 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact599 h1076
    exact h1073
theorem fact601 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact602 : T2Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact603 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 _ _ _ fact598 fact602 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact604 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact603 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact605 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact606 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact605 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact607 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact598 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact608 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact609 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic6 _ _ _ fact605 fact608 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact610 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact611 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact612 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact613 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1092 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1091 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic10 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact598 fact599 fact611 h1092
    exact h1091
theorem fact614 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact612 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact615 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact616 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic13 _ _ _ fact615 fact610 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact617 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact615 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact618 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic9 _ _ _ fact617 fact610 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact619 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic11 _ _ _ fact598 fact602 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact620 : T1Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact602 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact621 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic99 _ _ _ _ _ fact613 fact606 fact619 fact620 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact622 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact598 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact623 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic26 _ _ _ fact602 fact622 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact624 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1114 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1113 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic18 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact599 fact607 h1114
    exact h1113
theorem fact625 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact598 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact626 : T0Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact620 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact627 : T25Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact601 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact628 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic85 _ _ _ _ fact602 fact615 fact622 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact629 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact630 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact631 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic6 _ _ _ fact629 fact630 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact632 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact630 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact633 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact634 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact633 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact635 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact636 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact635 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact637 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact638 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact639 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic26 _ _ _ fact629 fact638 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact640 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic17 _ _ _ fact639 fact630 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact641 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic9 _ _ _ fact638 fact637 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact642 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic6 _ _ _ fact633 fact641 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact643 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact642 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact644 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact637 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact645 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact646 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact637 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact647 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact648 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact649 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact645 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact650 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact651 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic15 _ _ _ fact645 fact650 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact652 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic16 _ _ _ fact633 fact649 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact653 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic18 _ _ _ fact649 fact639 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact654 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact655 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact654 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact656 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact657 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact656 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact658 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact659 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact660 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact659 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact661 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic17 _ _ _ fact658 fact660 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact662 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact658 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact663 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact659 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact664 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic17 _ _ _ fact662 fact663 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact665 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact666 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact667 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact666 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact668 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact669 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact670 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact669 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact671 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact672 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact671 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
theorem fact673 : LindelofSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact671 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Gao.Space)))
theorem fact674 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
theorem fact675 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact658 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact676 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact654 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact677 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact668 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact678 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic5 _ _ _ fact677 fact676 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact679 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact678 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact680 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact681 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact655 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact682 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact671 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact683 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic13 _ _ _ fact682 fact655 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact684 : TopologicalSpace.SeparableSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact671 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Gao.Space)))
theorem fact685 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact686 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic50 _ _ _ fact668 fact676 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact687 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ _ fact675 fact670 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact688 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact689 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact690 : WeaklyLocallyCompactSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact674 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact691 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic50 _ _ _ fact675 fact659 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact692 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact693 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact694 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact695 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact696 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact697 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact696 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact698 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic26 _ _ _ fact695 fact697 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact699 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact692 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact700 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact699 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact701 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact702 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact703 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact704 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact705 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact706 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact707 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact708 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact707 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition709 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1236 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1236
theorem fact710 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1237 : Nonempty (Set.Ico (0 : ℝ) 1) := condition709
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact711 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact693 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact712 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact713 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact701 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact714 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact712 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact715 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact702 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact716 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact715 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact717 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact696 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact718 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact719 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1254 : Nonempty (Set.Ico (0 : ℝ) 1) := condition709
  propLogic0 _ _ fact704 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact720 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact721 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ _ fact699 fact719 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact722 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact721 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact723 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact722 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact724 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact706 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact725 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic50 _ _ _ fact700 fact711 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact726 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact727 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact728 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact729 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact730 : TopologyByExample.RealcompactSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact727 fact729 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.Helly.Space)))
theorem fact731 : CompletelyRegularSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact730 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact732 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact726 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact733 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact732 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact734 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact735 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact734 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact736 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact737 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact736 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact738 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact727 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact739 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact738 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact740 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact737 fact735 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact741 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact742 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact741 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact743 : T1Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact729 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition744 : Nonempty TopologyByExample.Helly.Space := by
  have h1291 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1291
theorem fact745 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1292 : Nonempty TopologyByExample.Helly.Space := condition744
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact746 : SigmaCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact727 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact747 : LindelofSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Helly.Space)))
theorem fact748 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact749 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact748 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact750 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact749 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact751 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact728 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact752 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact751 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact753 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact727 fact729 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact754 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact727 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact755 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic26 _ _ _ fact729 fact754 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact756 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact734 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact757 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact742 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact758 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic18 _ _ _ fact757 fact738 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact759 : T0Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact760 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic50 _ _ _ fact733 fact740 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact761 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact760 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact762 : T25Space TopologyByExample.Helly.Space :=
  propLogic18 _ _ _ fact759 fact755 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact763 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic50 _ _ _ fact750 fact751 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact764 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact765 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact764 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition766 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1332 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1332
theorem fact767 : TopologyByExample.HasClosedPoint TopologyByExample.GillmanJerisonLambda :=
  have _h1333 : Nonempty TopologyByExample.GillmanJerisonLambda := condition766
  propLogic4 _ _ fact765 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact768 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
theorem fact769 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact768 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact770 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact769 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact771 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic70 _ _ _ fact767 fact770 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact772 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact773 : ¬(NormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ _ fact772 fact768 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact774 : ¬(CompletelyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact773 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact775 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic70 _ _ _ fact767 fact774 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact776 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact777 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact776 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact778 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic26 _ _ _ fact764 fact777 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact779 : CompletelyRegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic26 _ _ _ fact778 fact777 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact780 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic55 _ _ _ fact767 fact779 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact781 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact782 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic55 _ _ _ fact767 fact781 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact783 : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic70 _ _ _ fact767 fact769 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact784 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
theorem fact785 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic70 _ _ _ fact767 fact784 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact786 : ¬(LindelofSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic17 _ _ _ fact778 fact773 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact787 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic71 _ _ _ fact767 fact786 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact788 : ¬(LocallyConnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
theorem fact789 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic71 _ _ _ fact767 fact788 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact790 : ¬(PerfectlyNormalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact791 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic71 _ _ _ fact767 fact790 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact792 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic1 _ _ fact791 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact793 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic71 _ _ _ fact767 fact773 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact794 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
theorem fact795 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic71 _ _ _ fact767 fact794 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact796 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic58 _ _ _ fact767 fact778 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact797 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact784 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact798 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic71 _ _ _ fact767 fact797 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact799 : TopologicalSpace.SeparableSpace TopologyByExample.GillmanJerisonLambda := inferInstance
theorem fact800 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda)) :=
  propLogic58 _ _ _ fact767 fact799 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact801 : ¬(SeqCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact769 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact802 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic71 _ _ _ fact767 fact801 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact803 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic68 _ _ fact767 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact804 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic0 _ _ fact803 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact805 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic0 _ _ fact804 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact806 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic68 _ _ fact767 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact807 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic1 _ _ fact806 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact808 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic0 _ _ fact807 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact809 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))))
theorem fact810 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GillmanJerisonLambda))) :=
  propLogic68 _ _ fact767 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
theorem fact811 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact812 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h1412 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1412
  (by
    let X := ℕ
    let h_infinite := h1412
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact813 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact812 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact814 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1416 : Countable ℕ := inferInstance
  let : Countable ℕ := h1416
  have h1417 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1417
  (by
    let X := ℕ
    let h_countable := h1416
    let h_infinite := h1417
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact815 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact814 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact816 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact813 fact815 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact817 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact816 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact818 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact817 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact819 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic63 _ _ _ fact811 fact818 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition820 : Nonempty (CofiniteTopology ℕ) := by
  have h1426 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1426
  have h1425 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1426
    exact (inferInstance))
  exact h1425
theorem fact821 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1427 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact822 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic63 _ _ _ fact811 fact821 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact823 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact824 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic61 _ _ _ fact811 fact823 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact825 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1438 : Countable ℕ := inferInstance
  let : Countable ℕ := h1438
  (by
    let X := ℕ
    let h_countable := h1438
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact826 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact825 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact827 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact826 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact828 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic61 _ _ _ fact811 fact827 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact829 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact830 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact829 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact831 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic65 _ _ _ fact811 fact830 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact832 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1451 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1451
  (by
    let X := ℕ
    let h_infinite := h1451
    exact (inferInstance))
theorem fact833 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic46 _ _ _ fact832 fact814 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact834 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact833 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact835 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic67 _ _ _ fact811 fact834 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact836 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1458 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℕ)))
theorem fact837 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic67 _ _ _ fact811 fact836 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact838 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic1 _ _ fact837 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact839 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact840 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic65 _ _ _ fact811 fact839 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact841 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1468 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact842 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic67 _ _ _ fact811 fact841 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact843 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact844 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact843 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact845 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic65 _ _ _ fact811 fact844 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact846 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact847 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic65 _ _ _ fact811 fact846 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact848 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic68 _ _ fact811 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact849 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic0 _ _ fact848 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact850 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact851 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic65 _ _ _ fact811 fact850 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact852 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic13 _ _ _ fact851 fact837 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact853 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic0 _ _ fact852 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact854 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact855 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h1494 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h1494
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h1494
    exact (not_subsingleton X))
theorem fact856 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic20 _ _ _ fact854 fact855 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact857 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact858 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact859 : PerfectlyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact860 : CompletelyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact861 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact862 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact861 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact863 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact864 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact865 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.BasicSeparation.indiscreteNat_not_finite
theorem fact866 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic35 _ _ _ fact857 fact865 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact867 : PreirreducibleSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact868 : ExtremallyDisconnected (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact867 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact869 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact870 : FirstCountableTopology (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact869 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℕ) ⊤)))
theorem fact871 : LindelofSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact869 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (WithTopology (ℕ) ⊤)))
theorem fact872 : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact873 : LocallyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact872 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact874 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact875 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic27 _ _ _ fact874 fact856 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact876 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℕ) ⊤)) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact877 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact878 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact877 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact879 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact862 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact880 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact869 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact881 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic15 _ _ _ fact857 fact854 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact882 : SigmaCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact883 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact858 fact855 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact884 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact883 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact885 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact863 fact866 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact886 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact875 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact887 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact875 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact888 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact889 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem fact890 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact889 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact891 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem fact892 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact893 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact892 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact894 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact893 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact895 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem fact896 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact897 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact896 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
theorem fact898 : ¬(CountablyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic9 _ _ _ fact897 fact890 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact899 : FirstCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact892 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact900 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact892 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem fact901 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact900 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition902 : Nonempty TopologyByExample.InfiniteBroom := by
  have h1574 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h1574
theorem fact903 : TopologyByExample.HasClosedPoint TopologyByExample.InfiniteBroom :=
  have _h1575 : Nonempty TopologyByExample.InfiniteBroom := condition902
  propLogic4 _ _ fact901 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.InfiniteBroom)))
theorem fact904 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem fact905 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact906 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem fact907 : ¬(LocallyPathConnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact908 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact892 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact909 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic26 _ _ _ fact908 fact900 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact910 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic18 _ _ _ fact892 fact897 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact911 : ¬(SeqCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ _ fact892 fact890 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact912 : T0Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact901 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InfiniteBroom)))
theorem fact913 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem fact914 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact913 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact915 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic0 _ _ fact914 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact916 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic50 _ _ _ fact895 fact905 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem fact917 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact918 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact919 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic1 _ _ fact918 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact920 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact921 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact922 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact923 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact922 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact924 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact925 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact926 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic26 _ _ _ fact924 fact925 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact927 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact928 : R0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact927 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact929 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic26 _ _ _ fact926 fact928 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact930 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact917 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact931 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact930 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact932 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact933 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact932 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact934 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic9 _ _ _ fact933 fact919 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact935 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact932 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact936 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact937 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact936 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact938 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact925 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition939 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h1634 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h1634
theorem fact940 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h1635 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition939
  propLogic4 _ _ fact938 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact941 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact942 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ fact919 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact943 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact944 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact945 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact944 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact946 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact932 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact947 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ _ fact921 fact919 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact948 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact938 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact949 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ fact941 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact950 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ fact949 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact951 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact937 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact952 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact953 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic50 _ _ _ fact931 fact942 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact954 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact955 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact954 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact956 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact957 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact958 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact959 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact960 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact961 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact962 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact963 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic35 _ _ _ fact958 fact962 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact964 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact963 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact965 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact964 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact966 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact967 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact966 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition968 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h1670 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h1670
theorem fact969 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h1671 : Nonempty TopologyByExample.NovakSpace.Carrier := condition968
  propLogic4 _ _ fact967 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact970 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact971 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact957 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact972 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact973 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic17 _ _ _ fact971 fact972 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact974 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic15 _ _ _ fact961 fact966 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact975 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact974 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact976 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic13 _ _ _ fact975 fact960 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact977 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic11 _ _ _ fact961 fact966 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact978 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact977 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact979 : ¬(LocallyPathConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ _ fact978 fact960 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact980 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact981 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact971 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact982 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact983 : T0Space TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact967 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact984 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact985 : T25Space TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact986 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic15 _ _ _ fact961 fact981 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact987 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact988 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact987 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact989 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact990 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact991 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1709 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1708 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact990 h1709
    exact h1708
theorem fact992 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact993 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic26 _ _ _ fact991 fact992 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact994 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic26 _ _ _ fact993 fact992 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact995 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact994 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact996 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact991 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact997 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition998 : Nonempty TopologyByExample.OmegaOne := by
  have h1719 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1719
theorem fact999 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne) :=
  have _h1720 : Nonempty TopologyByExample.OmegaOne := condition998
  propLogic12 _ _ fact992 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1000 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic72 _ _ _ fact997 fact999 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact1001 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1002 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1003 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic92 _ _ _ _ fact996 fact1000 fact1002 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1004 : ¬(PreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1003 («conditional_rule.countable-power-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1005 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1006 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1005 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1007 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1732 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1729 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic18 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact990 fact1006 h1732
    exact h1729
theorem fact1008 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1007 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1009 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1008 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1010 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1009 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1011 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1012 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1011 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1013 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1741 : Nonempty TopologyByExample.OmegaOne := condition998
  propLogic4 _ _ fact996 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1014 : TopologyByExample.HasClosedPoint (ℕ → TopologyByExample.OmegaOne) :=
  propLogic48 _ _ fact1013 («conditional_rule.countable-power-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1015 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic27 _ _ _ fact1006 fact987 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1016 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ fact1015 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1017 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ _ fact1003 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1018 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic19 _ _ _ fact997 fact1002 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1019 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact991 fact1018 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1020 : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic25 _ _ _ fact1019 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1021 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1022 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1021 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1023 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1022 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1024 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1025 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1019 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1026 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact989 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1027 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact993 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1028 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1029 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1028 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1030 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1029 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1031 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1030 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1032 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1029 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1033 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact987 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1034 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact997 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1035 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1034 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1036 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact996 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1037 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact991 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact1038 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic15 _ _ _ fact997 fact996 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1039 : TotallyDisconnectedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1038 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1040 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic85 _ _ _ _ fact991 fact1038 fact992 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1041 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic16 _ _ _ fact1040 fact1034 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1042 : TotallySeparatedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1041 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1043 : T25Space TopologyByExample.OmegaOne :=
  propLogic18 _ _ _ fact1034 fact993 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1044 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1043 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1045 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact987 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1046 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1040 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1047 : Countable (CofiniteTopology ℕ) :=
  have h1805 : Countable ℕ := inferInstance
  let : Countable ℕ := h1805
  (by
    let X := ℕ
    let h_countable := h1805
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1048 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1049 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic15 _ _ _ fact1047 fact1048 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1050 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1808 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic74 _ _ fact1049 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1051 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
theorem fact1052 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℕ)))
theorem fact1053 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1054 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1055 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1819 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact1056 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1057 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact825 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1058 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1059 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1060 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1059 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1061 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1832 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact1062 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1835 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact1063 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1838 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1064 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1841 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℕ)))
theorem fact1065 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1844 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1066 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1847 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1067 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1068 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1069 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1068 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1070 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic33 _ _ fact1069 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1071 : Nonempty TopologyByExample.RadialInterval := by
  have h1856 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h1856
theorem fact1072 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1857 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1073 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1074 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1075 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1076 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic30 _ _ fact1075 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1077 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1078 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1079 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1080 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1079 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1081 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1080 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1082 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic33 _ _ fact1081 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1083 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic33 _ _ fact1080 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1084 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1878 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1085 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1086 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1087 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1885 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1088 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1888 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1089 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic0 _ _ fact1075 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1090 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic30 _ _ fact1089 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1091 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1092 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1068 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1093 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic100 _ _ _ fact1091 fact1092 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1094 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic30 _ _ fact1093 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1095 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1096 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1097 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1098 : T0Space TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1097 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1099 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic33 _ _ fact1098 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1100 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1909 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1101 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1912 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1102 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1915 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1103 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1918 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1104 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1921 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1105 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic31 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1106 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h1926 : Nonempty TopologyByExample.RadialInterval := condition1071
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1107 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1108 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1109 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1108 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1110 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic62 _ _ _ fact1109 fact62 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1111 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact1110 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1112 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1938 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1938
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1113 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h1939 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1112
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1939
  have h1937 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h1937
theorem fact1114 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1940 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1113
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1115 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1116 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1115 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1117 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic62 _ _ _ fact1116 fact73 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1118 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact1117 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1119 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic31 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1120 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic31 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1121 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact1122 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic62 _ _ _ fact1121 fact87 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1123 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact1122 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1124 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact1125 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact1126 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact1115 fact1125 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1127 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1126 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1128 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact1124 fact1127 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1129 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic66 _ _ _ fact1128 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1130 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic21 _ _ fact1129 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1131 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic31 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1132 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1969 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1113
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1133 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1972 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1113
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1134 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic64 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1135 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic21 _ _ fact1134 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1136 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1115 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1137 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic62 _ _ _ fact1136 fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1138 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact1137 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1139 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic31 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1140 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic31 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1141 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1142 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1143 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1142 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1144 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1109 fact1143 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1145 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic22 _ _ fact1144 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1146 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := by
  have h1998 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1112
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1998
  have h1997 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := inferInstance
  exact h1997
theorem fact1147 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1999 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1146
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1148 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1149 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1150 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1151 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic64 _ _ _ fact1150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1152 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic21 _ _ fact1151 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1153 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1154 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1155 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1156 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1155 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1157 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1121 fact1156 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1158 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic22 _ _ fact1157 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1159 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic66 _ _ _ fact1128 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1160 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic21 _ _ fact1159 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1161 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1162 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1163 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2028 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1146
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1164 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2031 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1146
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1165 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact1150 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1166 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic64 _ _ _ fact1165 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1167 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic21 _ _ fact1166 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1168 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1169 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1136 fact1168 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1170 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic22 _ _ fact1169 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1171 : SeqCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1172 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1173 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1174 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1175 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1176 : CompactSpace Unit :=
  propLogic75 _ _ _ fact1174 fact1175 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1177 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1178 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1176 fact1177 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1179 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1180 : PerfectlyNormalSpace Unit :=
  propLogic3 _ _ fact1179 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (Unit)))
theorem fact1181 : CompletelyNormalSpace Unit :=
  propLogic4 _ _ fact1180 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1182 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1183 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1182 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1184 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1183 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1185 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1181 fact1184 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1186 : Nonempty Unit := by
  have h2066 : Nonempty Unit := inferInstance
  exact h2066
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1187 : Nonempty (WithTopology Bool ⊤) := by
  have h2069 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2069
  have h2068 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2069
    exact (inferInstance))
  exact h2068
theorem fact1188 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2067 : Nonempty Unit := condition1186
  have _h2070 : Nonempty (WithTopology Bool ⊤) := condition1187
  propLogic32 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1189 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1190 : CountablyCompactSpace Unit :=
  propLogic3 _ _ fact1176 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1191 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1177 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1192 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1190 fact1191 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1193 : Subsingleton Unit := inferInstance
theorem fact1194 : DiscreteTopology Unit :=
  propLogic4 _ _ fact1193 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1195 : ExtremallyDisconnected Unit :=
  propLogic3 _ _ fact1194 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1196 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1182 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1197 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1196 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1198 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1195 fact1197 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1199 : SecondCountableTopology Unit :=
  propLogic3 _ _ fact1175 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1200 : FirstCountableTopology Unit :=
  propLogic4 _ _ fact1199 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1201 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1202 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1201 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1203 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1200 fact1202 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1204 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1205 : T0Space Unit :=
  propLogic3 _ _ fact1204 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact1206 : TopologyByExample.HasClosedPoint Unit :=
  have _h2101 : Nonempty Unit := condition1186
  propLogic11 _ _ _ fact1176 fact1205 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1207 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic102 _ _ _ fact1206 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1208 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2105 : Nonempty Unit := condition1186
  have _h2106 : Nonempty (WithTopology Bool ⊤) := condition1187
  propLogic32 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1209 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1189 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1210 : LocallyConnectedSpace Unit :=
  propLogic3 _ _ fact1179 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1211 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1182 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1212 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1211 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1213 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1210 fact1212 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1214 : LocallyPathConnectedSpace Unit :=
  propLogic3 _ _ fact1179 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1215 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1214 fact1211 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1216 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1182 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1217 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact1218 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h2129 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2129
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2129
    exact (not_subsingleton X))
theorem fact1219 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact1217 fact1218 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1220 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact1216 fact1219 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1221 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact1220 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1222 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic103 _ _ _ fact1221 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1223 : T2Space Unit :=
  propLogic3 _ _ fact1179 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1224 : NormalSpace Unit :=
  propLogic11 _ _ _ fact1176 fact1223 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1225 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1182 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1226 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1225 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1227 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1224 fact1226 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1228 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2145 : Nonempty Unit := condition1186
  have _h2146 : Nonempty (WithTopology Bool ⊤) := condition1187
  propLogic32 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1229 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1199 fact1201 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1230 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1189 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1231 : IndiscreteTopology Unit :=
  propLogic4 _ _ fact1193 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1232 : SeqCompactSpace Unit :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1233 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic15 _ _ _ fact1177 fact1217 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1234 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1232 fact1233 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1235 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1189 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1236 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic50 _ _ _ fact1182 fact1218 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1237 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic103 _ _ _ fact1236 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1238 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact1236 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1239 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic103 _ _ _ fact1238 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1240 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic103 _ _ _ fact1220 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1241 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1182 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact1242 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact1182 fact1218 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1243 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic50 _ _ _ fact1241 fact1242 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1244 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic103 _ _ _ fact1243 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1245 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact1220 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1246 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic103 _ _ _ fact1245 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1247 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact1220 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1248 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic103 _ _ _ fact1247 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1249 : WeaklyLocallyCompactSpace Unit :=
  propLogic3 _ _ fact1176 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1250 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1177 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1251 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic101 _ _ _ fact1249 fact1250 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1252 : Nonempty (WithTopology (ℕ) ⊤) := by
  have h2196 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2196
  have h2195 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2196
    exact (inferInstance))
  exact h2195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1253 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h2198 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h2198
theorem fact1254 : ¬(CompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2197 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2199 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic64 _ _ _ fact988 («conditional_rule.product-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1255 : ¬(CompletelyNormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2202 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  propLogic47 _ _ fact989 («conditional_rule.product-completely-normal-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1256 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ _ fact862 fact995 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1257 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic104 _ _ _ _ _ fact857 fact1009 («conditional_rule.product-countably-compact-compact-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1258 : ¬(LindelofSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2209 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  propLogic47 _ _ fact1016 («conditional_rule.product-lindelof-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1259 : NormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ _ fact857 fact879 fact869 fact1024 fact1010 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1260 : RegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ _ fact879 fact1027 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1261 : SeqCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ _ fact881 fact1008 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1262 : ¬(SigmaCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2218 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2219 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic64 _ _ _ fact1033 («conditional_rule.product-sigma-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1263 : ¬(T0Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2222 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2223 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic66 _ _ _ fact883 («conditional_rule.product-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1264 : ¬(T1Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2226 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2227 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic66 _ _ _ fact884 («conditional_rule.product-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1265 : ¬(T2Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2230 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2231 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic66 _ _ _ fact875 («conditional_rule.product-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1266 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2234 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2235 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic66 _ _ _ fact885 («conditional_rule.product-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1267 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2238 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2239 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic66 _ _ _ fact886 («conditional_rule.product-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1268 : ¬(T25Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2242 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2243 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic66 _ _ _ fact887 («conditional_rule.product-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1269 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2246 : Nonempty (WithTopology (ℕ) ⊤) := condition1252
  have _h2247 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1253
  propLogic64 _ _ _ fact1045 («conditional_rule.product-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1270 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ _ fact861 fact1046 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1271 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1272 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1273 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1271 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1274 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1273 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1275 : ¬(∀ s : Set TopologyByExample.RadialPlane, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic59 _ _ fact1272 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1276 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_frechetUrysohnSpace
theorem fact1277 : ¬(FirstCountableTopology TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1276 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1278 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1279 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1278 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1280 : ¬(LindelofSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialPlane)))
theorem fact1281 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1282 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1281 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1283 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1282 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1284 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1285 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1286 : ¬(SecondCountableTopology TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1277 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialPlane)))
theorem fact1287 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1288 : ¬(SigmaCompactSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1280 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialPlane)))
theorem fact1289 : T25Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1279 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1290 : T2Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1289 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1291 : T1Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1290 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
theorem fact1292 : T0Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1291 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1293 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ _ fact1290 fact1285 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1294 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact1295 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1296 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1297 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1298 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h2284 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h2283 : CompletelyNormalSpace ℝ := propLogic4 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact1297 h2284
    exact h2283
theorem fact1299 : CompletelyRegularSpace ℝ :=
  propLogic3 _ _ fact1294 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact1300 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact1301 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact1300 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact1302 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact1303 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact1302 fact1295 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact1304 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact1303 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact1305 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1306 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1307 : Nonempty ℝ := by
  have h2295 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h2295
theorem fact1308 : ¬(Subsingleton ℝ) :=
  have _h2296 : Nonempty ℝ := condition1307
  propLogic0 _ _ fact1306 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact1309 : ¬(DiscreteTopology ℝ) :=
  propLogic35 _ _ _ fact1301 fact1308 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1310 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1311 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact1310 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1312 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact1311 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1313 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic3 _ _ fact1296 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1314 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic3 _ _ fact1313 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1315 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic4 _ _ fact1314 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1316 : T2Space ℝ :=
  propLogic3 _ _ fact1305 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1317 : T1Space ℝ :=
  propLogic4 _ _ fact1316 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1318 : TopologyByExample.HasClosedPoint ℝ :=
  have _h2314 : Nonempty ℝ := condition1307
  propLogic4 _ _ fact1317 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact1319 : ¬(IndiscreteTopology ℝ) :=
  propLogic0 _ _ fact1295 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact1320 : LindelofSpace ℝ :=
  propLogic4 _ _ fact1311 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1321 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1322 : LocallyConnectedSpace ℝ :=
  propLogic4 _ _ fact1321 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1323 : NormalSpace ℝ :=
  propLogic3 _ _ fact1298 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact1324 : PerfectlyNormalSpace ℝ :=
  propLogic3 _ _ fact1305 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (ℝ)))
theorem fact1325 : RegularSpace ℝ :=
  propLogic3 _ _ fact1299 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1326 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic3 _ _ fact1311 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact1327 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact1328 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact1327 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact1329 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic3 _ _ fact1311 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact1330 : T0Space ℝ :=
  propLogic4 _ _ fact1317 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1331 : T25Space ℝ :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1332 : WeaklyLocallyCompactSpace ℝ :=
  propLogic3 _ _ fact1327 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact1333 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic50 _ _ _ fact1301 fact1319 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact1334 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact1335 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact1336 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic106 _ _ _ fact1334 fact1335 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact1337 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1338 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact1339 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1340 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1339 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1341 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1342 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1343 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact1344 : ¬(DiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1343 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1345 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1346 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1345 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1347 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic34 _ _ _ _ fact1337 fact1346 fact1336 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1348 : SigmaCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1349 : LindelofSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1348 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1350 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact1338 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1351 : ¬(LocallyConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic6 _ _ _ fact1339 fact1350 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1352 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1353 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1352 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1354 : ¬(LocallyPathConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic9 _ _ _ fact1353 fact1344 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1355 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic11 _ _ _ fact1337 fact1345 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1356 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1340 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1357 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact1341 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1358 : ¬(SecondCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1357 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1359 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1360 : T0Space TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1346 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1361 : TotallySeparatedSpace TopologyByExample.StoneCechRemainder :=
  propLogic16 _ _ _ fact1339 fact1360 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1362 : TotallyDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1361 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1363 : T25Space TopologyByExample.StoneCechRemainder :=
  propLogic18 _ _ _ fact1360 fact1356 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1364 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1365 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1125 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1366 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic66 _ _ _ fact1365 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1367 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1368 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1369 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic26 _ _ _ fact1367 fact1368 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1370 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1124 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1371 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1370 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1372 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic26 _ _ _ fact1369 fact1371 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1373 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1143 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1374 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1375 : R0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1374 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1376 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic26 _ _ _ fact1373 fact1375 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1377 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1372 fact1376 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1378 : Nonempty TopologyByExample.CountableBouquet := by
  have h2410 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h2410
theorem fact1379 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2409 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1112
  have _h2411 : Nonempty TopologyByExample.CountableBouquet := condition1378
  propLogic32 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1380 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1115 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1381 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact1380 fact1365 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1382 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic66 _ _ _ fact1381 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1383 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1108 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1384 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1142 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1385 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1383 fact1384 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1386 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1387 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1386 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1388 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1380 fact1387 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1389 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1369 fact1373 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1390 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2432 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1112
  have _h2433 : Nonempty TopologyByExample.CountableBouquet := condition1378
  propLogic32 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1391 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1108 fact1142 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1392 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1393 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1376 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1394 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact1392 fact1393 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1395 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact1107 fact1365 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1396 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic66 _ _ _ fact1395 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1397 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic66 _ _ _ fact1125 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1398 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic50 _ _ _ fact1380 fact1125 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1399 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic66 _ _ _ fact1398 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1400 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1401 : Nonempty TopologyByExample.LongRay := by
  have h2455 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h2455
theorem fact1402 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2456 : Nonempty TopologyByExample.LongRay := condition1401
  have _h2457 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic29 _ _ _ fact1400 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1403 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1402 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1404 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1405 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact1404 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1406 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1405 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1407 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1408 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h2467 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h2466 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1407 h2467
    exact h2466
theorem fact1409 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1410 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic42 _ _ _ _ fact1408 fact1409 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1411 : RegularSpace TopologyByExample.LongRay :=
  propLogic26 _ _ _ fact1408 fact1409 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1412 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic26 _ _ _ fact1411 fact1409 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1413 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic11 _ _ _ fact203 fact205 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1414 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1413 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1415 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1412 fact1414 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1416 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1410 fact1415 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1417 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact1418 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1417 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1419 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1420 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1418 fact1419 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1421 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1408 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1422 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact1423 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1422 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact1424 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic27 _ _ _ fact1423 fact1400 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact1425 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic44 _ _ _ fact1421 fact1424 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact1426 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1425 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1427 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2498 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic23 _ _ fact1424 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1428 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1427 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1429 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact1430 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact1431 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1430 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact1432 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic43 _ _ _ fact1400 fact1431 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1433 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h2507 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h2502 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic18 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact1429 fact1432 h2507
    exact h2502
theorem fact1434 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1435 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1434 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1436 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1435 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1437 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1438 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact1437 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1439 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1438 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1440 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1436 fact1439 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1441 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1433 fact1440 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1442 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact1443 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic46 _ _ _ fact1432 fact1442 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1444 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1443 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1445 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1446 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic47 _ _ fact1445 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1447 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact1446 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1448 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1447 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1449 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1404 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1450 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1446 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1451 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic42 _ _ _ _ fact1408 fact1409 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1452 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic26 _ _ _ fact205 fact243 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1453 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1411 fact1452 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1454 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1451 fact1453 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1455 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1456 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1455 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1457 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1456 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1458 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic47 _ _ fact1457 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact1459 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1458 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1460 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ fact1456 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact1461 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1460 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1462 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1463 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1462 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1464 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1424 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1465 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2559 : Nonempty TopologyByExample.LongRay := condition1401
  have _h2560 : Nonempty TopologyByExample.ContinuumCube := condition210
  propLogic29 _ _ _ fact1464 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1466 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1465 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1467 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1421 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1468 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ fact1467 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact1469 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1467 fact237 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1470 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1468 fact1469 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1471 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ fact1421 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact1472 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1421 fact206 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1473 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1471 fact1472 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1474 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic49 _ _ _ fact1408 fact1409 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact1475 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1408 fact205 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1476 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1474 fact1475 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1477 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic51 _ _ _ fact1408 fact1409 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1478 : T25Space TopologyByExample.LongRay :=
  propLogic18 _ _ _ fact1467 fact1411 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1479 : T25Space TopologyByExample.ContinuumCube :=
  propLogic18 _ _ _ fact237 fact1452 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1480 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1478 fact1479 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1481 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1477 fact1480 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1482 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1483 : CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1482 fact203 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1484 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact817 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1485 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1482 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1486 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1485 fact215 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1487 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact219 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1488 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact825 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1489 : LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1488 fact224 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1490 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact829 fact1439 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1491 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact833 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1492 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact816 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1493 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1494 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1495 : TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact843 fact1494 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1496 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact234 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1497 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1482 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1498 : SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1497 fact223 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1499 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1059 fact237 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1500 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1482 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1501 : WeaklyLocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1500 fact243 («conditional_rule.sum-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1502 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1503 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1502 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1504 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1505 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1504 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1506 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1507 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2638 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2637 : T2Space TopologyByExample.LongLine := propLogic3 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1506 h2638
    exact h2637
theorem fact1508 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1509 : RegularSpace TopologyByExample.LongLine :=
  propLogic26 _ _ _ fact1507 fact1508 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1510 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic26 _ _ _ fact1509 fact1508 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1511 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1414 fact1510 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1512 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1513 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1512 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1514 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact215 fact1513 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1515 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1516 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1513 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1517 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1515 fact1516 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1518 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact219 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1519 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic27 _ _ _ fact1513 fact1502 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1520 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1519 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1521 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1522 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1521 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1523 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1522 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1524 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1439 fact1523 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1525 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1438 fact1522 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1526 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact1504 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1527 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1526 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1528 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1527 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1529 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic11 _ _ _ fact203 fact205 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1530 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2677 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2676 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1506 h2677
    exact h2676
theorem fact1531 : NormalSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1530 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1532 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1529 fact1531 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1533 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1526 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1534 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1452 fact1509 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1535 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1536 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1537 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1536 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1538 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1537 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1539 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact234 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1540 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1519 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1541 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1540 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1542 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1507 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1543 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1542 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1544 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact237 fact1543 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1545 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact206 fact1542 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1546 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact205 fact1507 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1547 : T25Space TopologyByExample.LongLine :=
  propLogic18 _ _ _ fact1543 fact1509 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1548 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1479 fact1547 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1549 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact243 fact1508 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1550 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic76 _ _ _ fact862 fact957 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1551 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic76 _ _ _ fact864 fact958 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1552 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic76 _ _ _ fact879 fact971 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1553 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic77 _ _ _ fact962 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1554 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact883 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1555 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact884 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1556 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact875 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1557 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact885 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1558 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact886 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1559 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact887 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1560 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic77 _ _ _ fact959 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1561 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic76 _ _ _ fact861 fact986 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1562 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1563 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1562 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1564 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1563 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1565 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1564 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1566 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1567 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1566 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1568 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic31 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1569 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic31 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1570 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic61 _ _ _ fact1568 fact1569 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1571 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic76 _ _ _ fact1567 fact1570 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1572 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1562 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1573 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1574 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1573 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1575 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic22 _ _ fact1121 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1576 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic65 _ _ _ fact1568 fact1575 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1577 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic76 _ _ _ fact1574 fact1576 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1578 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic21 _ _ fact1128 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1579 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic67 _ _ _ fact1568 fact1578 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1580 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic77 _ _ _ fact1579 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1581 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1582 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic22 _ _ fact1136 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1583 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic65 _ _ _ fact1568 fact1582 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1584 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic76 _ _ _ fact1581 fact1583 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1585 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1563 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1586 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic68 _ _ fact1568 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1587 : ¬(T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic77 _ _ _ fact1586 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1588 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact1586 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1589 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic77 _ _ _ fact1588 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1590 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1591 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic31 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1592 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic65 _ _ _ fact1568 fact1591 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1593 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic76 _ _ _ fact1590 fact1592 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1594 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h2791 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic3 _ _ fact1482 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1595 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic23 _ _ fact817 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1596 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2799 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2799
  (by
    let X := ℕ
    let h_infinite := h2799
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1597 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1598 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2800 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic107 _ _ _ _ _ _ fact1482 fact825 fact1048 fact1596 fact1597 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1599 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic20 _ _ _ fact1047 fact1598 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1600 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic82 _ _ fact1599 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1601 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1602 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1601 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1603 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact826 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1604 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic31 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1605 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1488 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1606 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1607 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic23 _ _ fact833 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1608 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2821 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2821
  (by
    let X := ℕ
    let h_infinite := h2821
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1609 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1608 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1610 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic23 _ _ fact1609 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1611 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic23 _ _ fact816 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1612 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1613 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact1612 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1614 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1608 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1615 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic20 _ _ _ fact1059 fact1614 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1616 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic23 _ _ fact1615 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1617 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact825 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1618 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact843 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1619 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1620 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1619 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1621 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1497 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1622 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic79 _ _ fact1059 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1623 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic79 _ _ fact1048 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1624 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic23 _ _ fact1608 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1625 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic82 _ _ fact1614 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1626 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic79 _ _ fact1482 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1627 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic23 _ _ fact631 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1628 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic23 _ _ fact632 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1629 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic31 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1630 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1629 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))))
theorem fact1631 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic22 _ _ fact636 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1632 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic21 _ _ fact637 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1633 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic21 _ _ fact640 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1634 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic23 _ _ fact642 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1635 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic23 _ _ fact643 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1636 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic23 _ _ fact630 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1637 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic21 _ _ fact641 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1638 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic23 _ _ fact646 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1639 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic22 _ _ fact647 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1640 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic22 _ _ fact635 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1641 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic21 _ _ fact648 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1642 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic79 _ _ fact649 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1643 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic82 _ _ fact631 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1644 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1645 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic3 _ _ fact1644 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1646 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem fact1647 : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic13 _ _ _ fact1645 fact1646 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1648 : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic1 _ _ fact1647 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1649 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic23 _ _ fact1648 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1650 : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic1 _ _ fact1646 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1651 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic23 _ _ fact1650 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1652 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic79 _ _ fact1644 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1653 : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem fact1654 : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic4 _ _ fact1653 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1655 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic22 _ _ fact1654 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1656 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem fact1657 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic21 _ _ fact1656 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1658 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic31 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1659 : ¬(LindelofSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic17 _ _ _ fact1645 fact1646 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1660 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic21 _ _ fact1659 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1661 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1662 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic3 _ _ fact1661 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1663 : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1664 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1665 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact1666 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1665 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1667 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic17 _ _ _ fact1664 fact1666 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1668 : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic46 _ _ _ fact1663 fact1667 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1669 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic23 _ _ fact1668 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1670 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic23 _ _ fact1646 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1671 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem fact1672 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic9 _ _ _ fact1671 fact1656 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1673 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic21 _ _ fact1672 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1674 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic3 _ _ fact1645 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1675 : ¬(SecondCountableTopology TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1656 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1676 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic23 _ _ fact1675 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1677 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLexicographicProduct.not_countableChainCondition
theorem fact1678 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1677 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1679 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic21 _ _ fact1678 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1680 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic22 _ _ fact1653 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1681 : ¬(SigmaCompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic0 _ _ fact1659 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1682 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic21 _ _ fact1681 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1683 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic82 _ _ fact1648 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongLexicographicProduct)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1684 : Nonempty TopologyByExample.LongLexicographicProduct := by
  have h2950 : Nonempty TopologyByExample.LongLexicographicProduct := inferInstance
  exact h2950
theorem fact1685 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  have _h2951 : Nonempty TopologyByExample.LongLexicographicProduct := condition1684
  propLogic32 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1686 : ¬(CompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic23 _ _ fact1403 («conditional_rule.uniform-cone-compact-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1687 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic23 _ _ fact1406 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1688 : CompletelyRegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1416 («conditional_rule.uniform-cone-completely-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1689 : CountablyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic22 _ _ fact1420 («conditional_rule.uniform-cone-countably-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1690 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1426 («conditional_rule.uniform-cone-first-countable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1691 : ¬(LindelofSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1428 («conditional_rule.uniform-cone-lindelof» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1692 : LocallyConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1441 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1693 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic23 _ _ fact1444 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1694 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic23 _ _ fact1448 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1695 : ¬(NormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic23 _ _ fact1449 («conditional_rule.uniform-cone-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1696 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1450 («conditional_rule.uniform-cone-perfectly-normal» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1697 : RegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1454 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1698 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic23 _ _ fact1459 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1699 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1461 («conditional_rule.uniform-cone-separable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1700 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1463 («conditional_rule.uniform-cone-sequentially-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1701 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1466 («conditional_rule.uniform-cone-sigma-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1702 : T0Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1470 («conditional_rule.uniform-cone-t0» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1703 : T1Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1473 («conditional_rule.uniform-cone-t1» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1704 : T2Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1476 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1705 : T25Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ fact1481 («conditional_rule.uniform-cone-urysohn» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1706 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic82 _ _ fact1403 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1707 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1564 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1708 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1707 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1709 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1504 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1710 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1709 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1711 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1712 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1713 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic19 _ _ _ fact1711 fact1712 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1714 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1713 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1715 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1714 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1716 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1715 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1717 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic82 _ _ fact1716 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1718 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact215 fact1567 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1719 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic22 _ _ fact1718 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1720 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact219 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1721 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ fact1720 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1722 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1562 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1723 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ fact1722 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1724 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1439 fact1574 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1725 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic3 _ _ fact1724 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1726 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1438 fact1573 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1727 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ fact1726 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1728 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1527 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1729 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1728 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1730 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1731 : NormalSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact1730 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1732 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1529 fact1731 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1733 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact1567 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1734 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1515 fact1733 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1735 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic81 _ _ _ fact1732 fact1734 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1736 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1526 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1737 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ fact1736 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1738 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1714 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1739 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1738 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1740 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1741 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1740 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1742 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1494 fact1581 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1743 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic22 _ _ fact1742 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1744 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact234 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1745 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ fact1744 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1746 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1563 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1747 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ fact1746 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1748 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact237 fact1711 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1749 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ fact1748 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1750 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1712 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1751 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic82 _ _ fact1750 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1752 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1753 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1752 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1754 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1753 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1755 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1752 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1756 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1755 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1757 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic82 _ _ fact1756 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1758 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic82 _ _ fact1707 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1759 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1760 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1761 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic16 _ _ _ fact1759 fact1760 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1762 : T2Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1761 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1763 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1764 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic6 _ _ _ fact1762 fact1763 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1765 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic47 _ _ fact1764 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1766 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1763 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1767 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic47 _ _ fact1766 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1768 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1759 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1769 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic108 _ _ fact1768 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1770 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic31 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1771 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic4 _ _ fact1770 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))))
theorem fact1772 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1773 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1772 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1774 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic33 _ _ fact1773 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1775 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1776 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic33 _ _ fact1775 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1777 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic31 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.VaughanSpace)))
theorem fact1778 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1768 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1779 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic17 _ _ _ fact1778 fact1763 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1780 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic30 _ _ fact1779 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1781 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1766 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1782 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic6 _ _ _ fact1759 fact1781 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1783 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic47 _ _ fact1782 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1784 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic47 _ _ fact1763 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1785 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic30 _ _ fact1781 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1786 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic4 _ _ fact1778 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1787 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1788 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1787 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1789 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1788 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1790 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic47 _ _ fact1789 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1791 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic30 _ _ fact1788 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1792 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1775 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1793 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1792 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1794 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic18 _ _ _ fact1793 fact1773 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1795 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic33 _ _ fact1794 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1796 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1779 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1797 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic30 _ _ fact1796 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1798 : T0Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic108 _ _ fact1760 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.VaughanSpace)))
theorem fact1799 : T1Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1762 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1800 : T1Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic108 _ _ fact1799 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1801 : T2Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic4 _ _ fact1762 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1802 : T25Space TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1761 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1803 : T25Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic108 _ _ fact1802 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1804 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic82 _ _ fact1764 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1805 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact1806 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact1807 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1806 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1808 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic109 _ _ _ _ _ fact1805 fact221 fact1807 («conditional_rule.wedge-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1809 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic110 _ _ _ _ _ fact1805 fact221 fact1504 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1810 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact1811 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1812 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic19 _ _ _ fact1810 fact1811 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1813 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact1812 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1814 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1813 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1815 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic109 _ _ _ _ _ fact1805 fact221 fact1814 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1816 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact1817 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact1816 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1818 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact1817 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1819 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact1820 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact1819 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1821 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1820 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1822 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic111 _ _ _ _ _ fact1805 fact221 fact1818 fact1821 («conditional_rule.wedge-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1823 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact1824 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1823 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1825 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic109 _ _ _ _ _ fact1805 fact221 fact1824 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1826 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic110 _ _ _ _ _ fact1805 fact221 fact219 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1827 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact1828 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact1827 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1829 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic112 _ _ _ _ _ fact1805 fact221 fact1828 fact224 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1830 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact1831 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1830 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1832 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact1830 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1833 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1832 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1834 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1835 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact1834 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1836 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic112 _ _ _ _ _ fact1805 fact221 fact1835 fact1529 («conditional_rule.wedge-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1837 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact1838 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1837 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1839 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1812 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1840 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1839 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1841 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1813 («conditional_rule.wedge-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1842 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic114 _ _ _ _ _ fact1805 fact221 fact231 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1843 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact1827 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1844 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic112 _ _ _ _ _ fact1805 fact221 fact1843 fact1494 («conditional_rule.wedge-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1845 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact1824 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1846 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1845 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1847 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1806 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1848 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact1849 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic113 _ _ _ _ _ fact1805 fact221 fact1848 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1850 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h3241 : Nonempty (CofiniteTopology ℕ) := condition820
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1851 : CompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic115 _ _ _ _ _ fact1850 fact176 fact1482 fact161 («conditional_rule.wedge-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1852 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic116 _ _ _ _ _ fact1850 fact176 fact817 («conditional_rule.wedge-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1853 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic117 _ _ _ _ _ fact1850 fact176 fact166 («conditional_rule.wedge-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1854 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic115 _ _ _ _ _ fact1850 fact176 fact1485 fact170 («conditional_rule.wedge-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1855 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic115 _ _ _ _ _ fact1850 fact176 fact826 fact173 («conditional_rule.wedge-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1856 : LindelofSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ _ _ fact1850 fact176 fact1488 fact179 («conditional_rule.wedge-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1857 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ _ _ fact1850 fact176 fact829 fact181 («conditional_rule.wedge-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1858 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic119 _ _ _ _ _ fact1850 fact176 fact833 («conditional_rule.wedge-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1859 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic120 _ _ _ _ _ fact1850 fact176 fact183 («conditional_rule.wedge-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1860 : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic119 _ _ _ _ _ fact1850 fact176 fact816 («conditional_rule.wedge-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1861 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic120 _ _ _ _ _ fact1850 fact176 fact187 («conditional_rule.wedge-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1862 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic120 _ _ _ _ _ fact1850 fact176 fact165 («conditional_rule.wedge-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1863 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic120 _ _ _ _ _ fact1850 fact176 fact190 («conditional_rule.wedge-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1864 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ _ _ fact1850 fact176 fact843 fact191 («conditional_rule.wedge-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1865 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ _ _ fact1850 fact176 fact1619 fact193 («conditional_rule.wedge-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1866 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ _ _ fact1850 fact176 fact1497 fact194 («conditional_rule.wedge-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1867 : T0Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ _ _ fact1850 fact176 fact1059 fact195 («conditional_rule.wedge-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1868 : ¬(T1Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic120 _ _ _ _ _ fact1850 fact176 fact196 («conditional_rule.wedge-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1869 : ¬(T2Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic120 _ _ _ _ _ fact1850 fact176 fact182 («conditional_rule.wedge-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1870 : ¬(T25Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic120 _ _ _ _ _ fact1850 fact176 fact199 («conditional_rule.wedge-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1871 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ _ _ fact1850 fact176 fact1500 fact201 («conditional_rule.wedge-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
