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
public import TopologyByExample.Spaces.AttachedDispersionFan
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
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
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
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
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
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableSpread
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
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FixedPointProperty
public import TopologyByExample.Theorems.FortSpaces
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
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointAttachment
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(LindelofSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_lindelofSpace
theorem fact1 : ¬(SigmaCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact2 : ¬(CompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
theorem fact5 : ¬(NormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic16 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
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
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact17 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic9 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic9 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlexandroffPlank) :=
  propLogic9 _ _ fact12 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact20 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic9 _ _ fact10 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact21 : T25Space TopologyByExample.AlexandroffPlank :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.AlexandroffPlank)))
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
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact28 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic25 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact30 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact31 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact32 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact33 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact34 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic41 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact36 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact37 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact38 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact39 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact40 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact41 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact42 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact43 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact44 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition45 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h58 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h58
theorem fact46 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h59 : Nonempty TopologyByExample.AlexandroffSquare := condition45
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact47 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ fact32 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact48 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact49 : SigmaCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact50 : LindelofSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact51 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ fact41 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact53 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic41 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact55 : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic23 _ _ _ fact33 fact54 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact56 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ fact43 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact57 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ fact38 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact58 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact59 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact60 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic31 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact61 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic9 _ _ fact60 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact62 : T25Space TopologyByExample.AlexandroffSquare :=
  propLogic11 _ _ _ fact59 fact55 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact63 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic31 _ _ _ fact37 fact48 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact64 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact65 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact66 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact67 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact68 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact69 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact70 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact71 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic23 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact73 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact74 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact75 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic23 _ _ _ fact71 fact74 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact77 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact78 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact78 fact65 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact80 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact81 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact77 fact64 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact83 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact84 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact85 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition86 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h128 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h128
theorem fact87 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h129 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition86
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact88 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact89 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact90 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ fact65 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact91 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact92 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact72 fact82 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact93 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h139 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition86
  propLogic9 _ _ fact89 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact94 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact72 fact93 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact95 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact96 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact97 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact66 fact65 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact98 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact99 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact100 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic31 _ _ _ fact76 fact82 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact101 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ fact100 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact102 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact103 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic31 _ _ _ fact78 fact64 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact104 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic31 _ _ _ fact76 fact90 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact105 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.BingExampleG.closed_discrete_continuum
theorem fact106 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
theorem fact107 : ¬(CompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact108 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact109 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact110 : CompletelyRegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact111 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_perfectlyNormalSpace
theorem fact112 : ¬(IndiscreteTopology TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact113 : ¬(PreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ _ fact109 fact112 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact114 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BingExampleG.not_countableChainCondition
theorem fact115 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic79 _ _ fact105 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact116 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ fact115 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact117 : ¬(CountablyCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact118 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact119 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_firstCountableTopology
theorem fact120 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_metacompactSpace
theorem fact121 : ¬(ParacompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ fact120 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact122 : ¬(LindelofSpace TopologyByExample.BingExampleG.Space) :=
  propLogic35 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact123 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ _ fact109 fact111 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact124 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ fact123 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact125 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact126 : NormalSpace TopologyByExample.BingExampleG.Space :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact127 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ fact113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact128 : RegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact129 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact130 : ¬(SecondCountableTopology TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ fact119 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact131 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ fact114 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact132 : ¬(SeqCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ fact117 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact133 : ¬(SigmaCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ fact122 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact134 : T0Space TopologyByExample.BingExampleG.Space :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact135 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space :=
  propLogic6 _ _ _ fact109 fact134 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact136 : T2Space TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact137 : T1Space TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact138 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact139 : T25Space TopologyByExample.BingExampleG.Space :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact140 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact141 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact142 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact143 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact144 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ _ fact142 fact143 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact145 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact146 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact147 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact148 : NormalSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ _ fact142 fact147 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact149 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact150 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic23 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact151 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact152 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact153 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact147 fact141 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact154 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact155 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact156 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact157 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact158 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact159 : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem fact160 : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact159 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact161 : T1Space TopologyByExample.Butterfly :=
  propLogic5 _ _ fact160 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition162 : Nonempty TopologyByExample.Butterfly := by
  have h243 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h243
theorem fact163 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h244 : Nonempty TopologyByExample.Butterfly := condition162
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact164 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact165 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact166 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ _ fact142 fact165 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact167 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact168 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact169 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact170 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact171 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact172 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ _ fact171 fact164 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact173 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ _ fact142 fact147 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact174 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ fact153 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact175 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact176 : T25Space TopologyByExample.Butterfly :=
  propLogic5 _ _ fact158 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact177 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact178 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic31 _ _ _ fact152 fact155 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact179 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ fact178 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact180 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic24 _ _ _ fact149 fact165 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact181 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic31 _ _ _ fact152 fact165 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact182 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact183 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact184 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact185 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact186 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact187 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact188 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact189 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact190 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic24 _ _ _ fact188 fact189 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact191 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact192 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic117 _ _ _ _ fact185 fact187 fact191 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact193 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic7 _ _ _ fact184 fact192 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact194 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact195 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact196 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact189 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact197 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact198 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact199 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic9 _ _ fact194 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact200 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic9 _ _ fact190 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact201 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic17 _ _ _ fact185 fact200 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact202 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic25 _ _ _ fact197 fact196 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact203 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic9 _ _ fact190 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact204 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact205 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic16 _ _ _ fact185 fact203 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition206 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h318 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h319 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h318
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h319
  have h317 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h318
    let h_nonempty := h319
    exact (inferInstance))
  exact h317
theorem fact207 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h320 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact208 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h324 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h324
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact209 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact208 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact210 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact211 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact210 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact212 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact213 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h333 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact214 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact215 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic32 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact216 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact217 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact208 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact218 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact217 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact219 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact220 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact219 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact221 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact220 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact222 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact223 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h352 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic41 _ _ _ fact208 fact222 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact224 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact223 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact225 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact208 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact226 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact227 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact226 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact228 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic32 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact229 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact230 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h367 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact231 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact232 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact210 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact233 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact232 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact234 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact235 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h377 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact236 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h382 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h382
  have h383 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h382
    let h_countable_bounded := h383
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact237 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact238 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact237 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact239 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic32 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact240 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic41 _ _ _ fact208 fact232 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact241 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact240 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact242 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact225 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact243 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact222 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact244 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h397 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact245 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h400 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact246 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h403 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact247 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic9 _ _ fact230 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact248 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact208 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact249 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact248 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact250 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h412 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition206
  propLogic33 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact251 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact252 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact251 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact253 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact252 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact254 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic32 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact255 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact256 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact255 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact257 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact256 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact258 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic10 _ _ _ fact254 fact257 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition259 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h428 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h428
theorem fact260 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h429 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic33 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact261 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact262 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact263 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic68 _ _ fact262 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact264 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact265 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic35 _ _ _ fact262 fact264 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact266 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact267 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact268 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact267 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact269 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact270 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact271 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h446 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact272 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact273 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact274 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact275 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact276 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic10 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact277 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact276 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact278 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic32 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact279 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact280 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h461 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic33 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact281 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact282 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic5 _ _ fact254 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact283 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact275 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact284 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact283 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact285 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic14 _ _ _ fact282 fact284 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact286 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h473 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic33 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact287 : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countableSpread
theorem fact288 : ¬(HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact287 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact289 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact288 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact290 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact289 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact291 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic32 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact292 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact264 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact293 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact251 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact294 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h488 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic33 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact295 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h491 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic33 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact296 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h494 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic33 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact297 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic9 _ _ fact280 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact298 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact299 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic67 _ _ fact298 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact300 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h501 : Nonempty TopologyByExample.NovakSpace.Carrier := condition259
  propLogic33 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact302 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact301 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact303 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact304 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact305 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic23 _ _ _ fact303 fact304 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact306 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact307 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact308 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact309 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact310 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic16 _ _ _ fact308 fact309 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact311 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic141 _ _ _ _ _ fact305 fact304 fact306 fact310 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact312 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact313 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact314 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact315 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact301 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact316 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact317 : ¬(DiscreteTopology TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact318 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic4 _ _ _ fact306 fact317 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact319 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact320 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact321 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic8 _ _ _ fact320 fact312 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact322 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact323 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic7 _ _ _ fact306 fact317 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact324 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact306 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact325 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic8 _ _ _ fact324 fact317 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact326 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic9 _ _ fact318 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact327 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact328 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact329 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic25 _ _ _ fact302 fact312 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact330 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic11 _ _ _ fact308 fact327 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact331 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic142 _ _ _ _ fact304 fact306 fact310 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact332 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact333 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact332 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact334 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact335 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ fact334 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact336 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact337 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact338 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ fact334 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.CompleteErdos)))
theorem fact339 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact340 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact341 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact342 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact343 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact344 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic4 _ _ _ fact341 fact343 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact345 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact346 : ¬(CountablyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic8 _ _ _ fact345 fact333 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact347 : FirstCountableTopology TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompleteErdos)))
theorem fact348 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ _ fact341 fact343 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact349 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic9 _ _ fact348 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact350 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact351 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic23 _ _ _ fact345 fact350 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact352 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic9 _ _ fact344 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact353 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact354 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact355 : ¬(SeqCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic25 _ _ _ fact335 fact333 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact356 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact357 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact358 : T25Space TopologyByExample.CompleteErdos :=
  propLogic5 _ _ fact340 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact359 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic142 _ _ _ _ fact350 fact341 fact342 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact360 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_abelianFundamentalGroupSpace
theorem fact361 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact362 : ¬(AlexandrovDiscrete TopologyByExample.CountableBouquet) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact363 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact364 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_finitelyGeneratedHomologySpace
theorem fact365 : ¬(CompactSpace TopologyByExample.CountableBouquet) :=
  propLogic17 _ _ _ fact363 fact364 (fun _ _ ↦ «conditional_rule.cw-compact-implies-finitely-generated-homology» (X := (TopologyByExample.CountableBouquet)))
theorem fact366 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact367 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact368 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact367 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact369 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact370 : R0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact371 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic23 _ _ _ fact368 fact370 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact372 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact373 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact374 : ¬(CountablyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ _ fact366 fact361 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact375 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact376 : T0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact377 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CountableBouquet :=
  propLogic41 _ _ _ fact371 fact376 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition378 : Nonempty TopologyByExample.CountableBouquet := by
  have h626 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h626
theorem fact379 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h627 : Nonempty TopologyByExample.CountableBouquet := condition378
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact380 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact381 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact382 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact383 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact363 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact384 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact382 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact385 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableBouquet) :=
  propLogic9 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact386 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact371 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact387 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic9 _ _ fact361 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact388 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact389 : ¬(SeqCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic9 _ _ fact374 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact390 : T2Space TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact363 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact391 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic9 _ _ fact360 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-abelian-fundamental-group» (X := (TopologyByExample.CountableBouquet)))
theorem fact392 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact393 : ¬(TotallySeparatedSpace TopologyByExample.CountableBouquet) :=
  propLogic9 _ _ fact392 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact394 : T25Space TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact395 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic24 _ _ _ fact366 fact361 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact396 : ¬(ZeroDimensionalSpace TopologyByExample.CountableBouquet) :=
  propLogic25 _ _ _ fact383 fact362 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.CountableBouquet)))
theorem fact397 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact398 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h660 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h660
  have h661 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h660
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h661
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h660
    let h_infinite := h661
    exact (Infinite.not_finite))
theorem fact399 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic17 _ _ _ fact397 fact398 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact400 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact401 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact402 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic9 _ _ fact398 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact403 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic17 _ _ _ fact397 fact402 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact404 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h672 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h672
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h672
    exact (not_countable))
theorem fact405 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic7 _ _ _ fact397 fact404 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact406 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic8 _ _ _ fact397 fact404 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact407 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact408 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic7 _ _ _ fact407 fact399 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact409 : TopologyByExample.DoorSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact410 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact411 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition412 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h689 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h689
  have h690 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h689
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h690
  have h688 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h689
    let h_infinite := h690
    exact (inferInstance))
  exact h688
theorem fact413 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h691 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition412
  propLogic5 _ _ fact409 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact414 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic9 _ _ fact406 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact415 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact416 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact417 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact415 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact418 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact419 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic9 _ _ fact403 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact420 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact410 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact421 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact422 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic24 _ _ _ fact421 fact404 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact423 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic9 _ _ fact405 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact424 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic25 _ _ _ fact410 fact399 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact425 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic9 _ _ fact414 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact426 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact421 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact427 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact410 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact428 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact429 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ _ fact400 fact426 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact430 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact431 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic11 _ _ _ fact426 fact420 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact432 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact433 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact434 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact435 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact436 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact435 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact437 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact438 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact437 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact439 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact440 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact441 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact442 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact443 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact444 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic9 _ _ fact440 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact445 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic9 _ _ fact441 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact446 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ _ fact437 fact445 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact447 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic9 _ _ fact446 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact448 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic5 _ _ fact438 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact449 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic9 _ _ fact439 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact450 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact449 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact451 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic9 _ _ fact444 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact452 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact453 : T0Space TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact454 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic6 _ _ _ fact437 fact453 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact455 : T2Space TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact454 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact456 : T25Space TopologyByExample.Ellentuck :=
  propLogic5 _ _ fact454 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact457 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact458 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h765 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h765
  have h766 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h765
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h766
  have h767 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h765
    let h_nontrivial := h766
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h767
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h765
    let h_nontrivial := h766
    let h_nonempty := h767
    exact (inferInstance))
theorem fact459 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact460 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact461 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact463 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact462 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact464 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact461 fact463 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact465 : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem fact466 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact467 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h780 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h780
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h780
    exact (not_countable))
theorem fact468 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic31 _ _ _ fact458 fact467 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact469 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact459 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact470 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact471 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic79 _ _ fact458 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact472 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact473 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact470 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition474 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h792 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h792
theorem fact475 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h793 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition474
  propLogic41 _ _ _ fact459 fact473 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact476 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact459 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact477 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact476 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact478 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact479 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact480 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact458 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact481 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic112 _ _ _ _ _ fact459 fact480 fact472 fact467 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact482 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact483 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact484 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact460 fact463 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact485 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact484 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact486 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact459 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact487 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact486 fact464 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact488 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact480 fact467 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact489 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact468 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact490 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ _ fact459 fact460 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact491 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact457 fact471 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact492 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact466 fact471 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact493 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact481 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact494 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact481 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact495 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact466 fact463 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact496 : Finite Bool :=
  have h837 : Finite Bool := inferInstance
  let : Finite Bool := h837
  (by
    let X := Bool
    let h_finite := h837
    exact (inferInstance))
theorem fact497 : CompactSpace Bool :=
  propLogic0 _ _ fact496 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact498 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact499 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h842 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h840 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic5 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact498 h842
    exact h840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact500 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h843 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h839 : CompletelyNormalSpace Bool := propLogic0 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact499 h843
    exact h839
theorem fact501 : ZeroDimensionalSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact502 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact501 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact503 : ¬(Subsingleton Bool) :=
  have h850 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h850
  (by
    let X := Bool
    let h_nontrivial := h850
    exact (not_subsingleton X))
theorem fact504 : ¬(PreconnectedSpace Bool) :=
  propLogic17 _ _ _ fact498 fact503 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact505 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact506 : CountablyCompactSpace Bool :=
  propLogic5 _ _ fact497 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact507 : TopologyByExample.DoorSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
theorem fact508 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact509 : SecondCountableTopology Bool :=
  propLogic5 _ _ fact508 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact510 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact511 : TopologyByExample.FullyT4Space Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition512 : Nonempty Bool := by
  have h866 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h866
  have h865 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h866
    exact (inferInstance))
  exact h865
theorem fact513 : TopologyByExample.HasClosedPoint Bool :=
  have _h867 : Nonempty Bool := condition512
  propLogic5 _ _ fact507 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem fact514 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic3 _ _ _ fact498 fact496 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact515 : LindelofSpace Bool :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact516 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact517 : LocallyConnectedSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact518 : LocallyPathConnectedSpace Bool :=
  propLogic5 _ _ fact516 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact519 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact520 : NormalSpace Bool :=
  propLogic5 _ _ fact511 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact521 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic9 _ _ fact504 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact522 : PerfectlyNormalSpace Bool :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact523 : RegularSpace Bool :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact524 : TopologyByExample.ScatteredSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact525 : TopologicalSpace.SeparableSpace Bool :=
  propLogic5 _ _ fact509 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact526 : SeqCompactSpace Bool :=
  propLogic3 _ _ _ fact497 fact524 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact527 : SigmaCompactSpace Bool :=
  propLogic5 _ _ fact497 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact528 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact529 : T0Space Bool :=
  propLogic5 _ _ fact524 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact530 : T1Space Bool :=
  propLogic5 _ _ fact514 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact531 : T2Space Bool :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact532 : TotallyDisconnectedSpace Bool :=
  propLogic12 _ _ _ _ fact497 fact508 fact505 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact533 : TotallySeparatedSpace Bool :=
  propLogic30 _ _ _ fact528 fact504 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact534 : T25Space Bool :=
  propLogic5 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact535 : WeaklyLocallyCompactSpace Bool :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact536 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h915 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h915
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h915
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact537 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact536 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact538 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h918 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h918
  have h919 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h918
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h919
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h918
    let h_infinite := h919
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact539 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact538 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact540 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h925 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h925
  have h926 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h925
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h926
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h925
    let h_infinite := h926
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact541 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact540 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact542 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ _ fact539 fact541 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact543 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact544 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact538 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact545 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact546 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact545 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact547 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact548 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact547 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact549 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact539 fact548 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact550 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic79 _ _ fact538 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact551 : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ _ fact549 fact550 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact552 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact553 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact554 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact543 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition555 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h949 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h949
theorem fact556 : TopologyByExample.HasClosedPoint (OnePoint (WithDiscreteTopology ℝ)) :=
  have _h950 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition555
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact557 : SigmaCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact543 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact558 : LindelofSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact559 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact545 fact537 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact560 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact559 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact561 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact536 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact562 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ _ fact543 fact547 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact563 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact547 fact542 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact564 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact554 fact536 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact565 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact546 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact566 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact536 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact567 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact553 fact561 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact568 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact569 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact570 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact545 fact569 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact571 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact569 fact565 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact572 : WeaklyLocallyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact543 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact573 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact574 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact575 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ _ fact573 fact574 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact576 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact574 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact577 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact578 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact579 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact580 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact581 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact582 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact583 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic23 _ _ _ fact573 fact582 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact584 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic10 _ _ _ fact583 fact574 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact585 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic8 _ _ _ fact582 fact581 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact586 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ _ fact577 fact585 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact587 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic9 _ _ fact586 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact588 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic9 _ _ fact581 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact589 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact590 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic9 _ _ fact581 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact591 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact592 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic9 _ _ fact584 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact593 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact594 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact573 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact595 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ _ fact589 fact594 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact596 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic6 _ _ _ fact577 fact593 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact597 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact593 fact583 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact598 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact599 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact600 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact601 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic23 _ _ _ fact599 fact600 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact602 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic23 _ _ _ fact601 fact600 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact603 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact604 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact603 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact605 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ fact604 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact606 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact607 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact608 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact609 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact610 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ fact604 fact598 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact611 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact612 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact613 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic78 _ _ _ _ fact599 fact612 fact600 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact614 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ _ fact613 fact606 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact615 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ fact612 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact616 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ _ fact615 fact608 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact617 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact618 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact619 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ fact609 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact620 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact621 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ fact610 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact622 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ fact618 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact623 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact624 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ fact611 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact625 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact626 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact627 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact628 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact629 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact630 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact629 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact631 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ fact628 fact630 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact632 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact625 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact633 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact634 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact635 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact636 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact637 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact638 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact639 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact638 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact640 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact641 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition642 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1072 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1072
theorem fact643 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1073 : Nonempty (Set.Ico (0 : ℝ) 1) := condition642
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact644 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact626 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact645 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact646 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact634 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact647 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact645 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact648 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact635 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact649 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact648 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact650 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact629 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact651 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact652 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1090 : Nonempty (Set.Ico (0 : ℝ) 1) := condition642
  propLogic9 _ _ fact637 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact653 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact654 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic16 _ _ _ fact632 fact652 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact655 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact654 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact656 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact655 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact657 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ fact639 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact658 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic31 _ _ _ fact633 fact644 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact659 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact660 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition661 : Nonempty TopologyByExample.ContinuumCube := by
  have h1109 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1109
theorem fact662 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1110 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic0 _ _ fact660 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact663 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic114 _ _ _ fact662 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact664 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact665 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact664 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact666 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact665 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact667 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact666 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact668 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact663 fact667 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact669 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact670 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact669 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact671 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact663 fact670 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact672 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact673 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact674 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic14 _ _ _ fact672 fact673 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact675 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact674 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact676 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact675 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact677 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact676 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact678 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact663 fact677 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact679 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact680 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact679 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact681 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact682 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact681 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact683 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact680 fact682 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact684 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact663 fact683 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact685 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact686 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic44 _ _ fact685 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact687 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic45 _ _ _ _ fact679 fact660 fact686 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact688 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact687 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact689 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact663 fact688 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact690 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact664 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact691 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact663 fact690 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact692 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact675 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact693 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact663 fact692 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact694 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact693 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact695 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic41 _ _ _ fact679 fact659 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact696 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact697 : NormalSpace TopologyByExample.LeftRay :=
  propLogic5 _ _ fact696 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact698 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact695 fact697 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact699 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact663 fact698 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact700 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact669 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact701 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact700 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact702 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact663 fact701 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact703 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact704 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact703 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact705 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact704 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact706 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact705 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact707 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact663 fact706 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact708 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact709 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact710 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact708 fact709 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact711 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact663 fact710 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact712 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact713 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact712 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact714 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact663 fact713 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact715 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact665 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact716 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact663 fact715 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact717 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ fact663 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact718 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact717 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact719 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact679 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact720 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact721 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact719 fact720 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact722 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact663 fact721 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact723 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ _ fact722 fact693 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact724 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact723 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact725 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact726 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact727 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact728 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact729 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact728 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact730 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact731 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact732 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ _ fact730 fact731 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact733 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ fact727 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact734 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ _ fact732 fact733 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact735 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact734 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact736 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact737 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact736 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact738 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ fact726 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact739 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ _ fact732 fact738 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact740 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ _ fact737 fact739 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact741 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact725 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact742 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact743 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact733 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact744 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact731 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact745 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact725 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact746 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact747 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact748 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact747 fact734 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact749 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact748 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact750 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ _ fact730 fact745 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact751 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ fact735 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact752 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact744 fact734 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact753 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact731 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact754 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ fact728 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact755 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact731 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact756 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic31 _ _ _ fact730 fact738 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact757 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic15 _ _ _ fact736 fact756 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact758 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ fact756 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact759 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ fact748 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact760 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact746 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact761 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic31 _ _ _ fact730 fact743 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact762 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact763 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition764 : Nonempty TopologyByExample.KirchSpace := by
  have h1266 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1266
theorem fact765 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1267 : Nonempty TopologyByExample.KirchSpace := condition764
  propLogic9 _ _ fact763 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact766 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic17 _ _ _ fact762 fact765 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact767 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact768 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact769 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact770 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact769 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact771 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic143 _ _ _ _ fact767 fact768 fact770 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact772 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact771 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact773 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact774 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact773 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact775 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact776 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact774 fact775 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact777 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact778 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact779 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic35 _ _ _ fact778 fact765 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact780 : LindelofSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact762 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KirchSpace)))
theorem fact781 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact782 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ _ fact762 fact773 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact783 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact782 fact779 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact784 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact785 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact768 fact766 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact786 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ fact777 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact787 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic3 _ _ _ fact762 fact767 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
theorem fact788 : TopologicalSpace.SeparableSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact762 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KirchSpace)))
theorem fact789 : ¬(SeqCompactSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ fact771 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact790 : SigmaCompactSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact762 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact791 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact773 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact792 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact778 fact765 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact793 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact794 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact795 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact768 fact770 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact796 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ fact775 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact797 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact798 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact799 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1319 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h1318 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact798 h1319
    exact h1318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact800 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1323 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1322 : T2Space TopologyByExample.LongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact798 h1323
    exact h1322
theorem fact801 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact802 : RegularSpace TopologyByExample.LongRay :=
  propLogic23 _ _ _ fact800 fact801 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact803 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic23 _ _ _ fact802 fact801 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact804 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact805 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact804 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact806 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact807 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact808 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact807 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact809 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact808 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact810 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact811 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact800 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition812 : Nonempty TopologyByExample.LongRay := by
  have h1335 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1335
theorem fact813 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1336 : Nonempty TopologyByExample.LongRay := condition812
  propLogic0 _ _ fact811 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact814 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact807 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact815 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact816 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact817 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact818 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact817 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact819 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact818 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact820 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ fact806 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact821 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact820 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact822 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ fact816 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact823 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact811 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact824 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic31 _ _ _ fact805 fact809 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact825 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ fact824 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact826 : T25Space TopologyByExample.LongRay :=
  propLogic11 _ _ _ fact823 fact802 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact827 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic31 _ _ _ fact805 fact814 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact828 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1363 : Nonempty TopologyByExample.LongRay := condition812
  have _h1364 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic84 _ _ _ fact797 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact829 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact830 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact829 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact831 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic41 _ _ _ fact679 fact659 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact832 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact833 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact803 fact832 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact834 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact835 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact834 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact836 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact835 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact837 : PreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact805 fact836 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact838 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact839 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1381 : Nonempty TopologyByExample.LongRay := condition812
  propLogic20 _ _ fact687 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact840 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact813 fact662 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact841 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic9 _ _ fact830 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact842 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1388 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic20 _ _ fact816 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact843 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact844 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact843 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact845 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact844 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact846 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact819 fact845 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact847 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact818 fact844 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact848 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact700 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact849 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1401 : Nonempty TopologyByExample.LongRay := condition812
  have _h1402 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic34 _ _ _ fact848 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact850 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact804 fact835 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact851 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1407 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic20 _ _ fact807 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact852 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic23 _ _ _ fact659 fact719 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact853 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact802 fact852 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact854 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1414 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic20 _ _ fact821 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact855 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1417 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic20 _ _ fact820 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact856 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact857 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1420 : Nonempty TopologyByExample.LongRay := condition812
  have _h1421 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic84 _ _ _ fact822 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact858 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact660 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact859 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact823 fact858 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact860 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact811 fact660 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact861 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact800 fact659 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact862 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact679 fact712 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact863 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact862 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact864 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic31 _ _ _ fact836 fact863 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact865 : ¬(TotallyDisconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1438 : Nonempty TopologyByExample.LongRay := condition812
  have _h1439 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic34 _ _ _ fact864 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact866 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact864 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact867 : ¬(TotallySeparatedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1444 : Nonempty TopologyByExample.LongRay := condition812
  have _h1445 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic34 _ _ _ fact866 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact868 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic9 _ _ fact829 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact869 : T25Space TopologyByExample.ContinuumCube :=
  propLogic11 _ _ _ fact858 fact852 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact870 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact826 fact869 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact871 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact801 fact719 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact872 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic31 _ _ _ fact845 fact700 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact873 : ¬(ZeroDimensionalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1458 : Nonempty TopologyByExample.LongRay := condition812
  have _h1459 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic34 _ _ _ fact872 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact874 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact875 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic67 _ _ fact874 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact876 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic32 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact877 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact876 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact878 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact879 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact878 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact880 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic68 _ _ fact879 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact881 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact882 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1475 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1474 : T2Space TopologyByExample.OmegaOne := propLogic5 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact881 h1475
    exact h1474
theorem fact883 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact882 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition884 : Nonempty TopologyByExample.OmegaOne := by
  have h1477 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1477
theorem fact885 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1478 : Nonempty TopologyByExample.OmegaOne := condition884
  propLogic0 _ _ fact883 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact886 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact885 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact887 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem fact888 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact887 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact889 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic67 _ _ fact888 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact890 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic32 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact891 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1489 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1488 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic11 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact881 fact879 h1489
    exact h1488
theorem fact892 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic68 _ _ fact891 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact893 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ fact888 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact894 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic67 _ _ fact893 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact895 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact896 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic68 _ _ fact895 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact897 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact874 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact898 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic67 _ _ fact897 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact899 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact883 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition900 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := by
  have h1505 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1505
theorem fact901 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1506 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := condition900
  propLogic71 _ _ fact899 («conditional_rule.closed-extension-not-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact902 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact901 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition903 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h1511 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1511
theorem fact904 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1512 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition903
  propLogic33 _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact905 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact906 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact891 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact907 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact908 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic68 _ _ fact907 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact909 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact910 : ExtremallyDisconnected (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact909 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact911 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact912 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact911 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact913 : FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic68 _ _ fact912 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact914 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic20 _ _ fact888 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact915 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic67 _ _ fact914 («conditional_rule.closed-extension-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact916 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ («conditional_rule.closed-extension-locally-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact917 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact916 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact918 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1539 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition903
  propLogic33 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact919 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact918 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact920 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1543 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition903
  propLogic33 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact921 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact922 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ fact921 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact923 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact922 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact924 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact923 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact925 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic67 _ _ fact924 («conditional_rule.closed-extension-second-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact926 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ («conditional_rule.closed-extension-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact927 : SeqCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic68 _ _ fact906 («conditional_rule.closed-extension-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact928 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ fact874 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact929 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic67 _ _ fact928 («conditional_rule.closed-extension-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact930 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact931 : T0Space TopologyByExample.OmegaOne :=
  propLogic5 _ _ fact930 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact932 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact931 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact933 : T0Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic68 _ _ fact932 («conditional_rule.closed-extension-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact934 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1568 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition903
  propLogic33 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact935 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1571 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition903
  propLogic33 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact936 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1574 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition903
  propLogic33 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact937 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic9 _ _ fact918 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact938 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ fact874 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact939 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic67 _ _ fact938 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact940 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1583 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition903
  propLogic33 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact941 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact942 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact943 : CompactSpace Unit :=
  propLogic47 _ _ _ fact941 fact942 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact944 : Subsingleton Unit := inferInstance
theorem fact945 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact946 : PerfectlyNormalSpace Unit :=
  propLogic5 _ _ fact945 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact947 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact946 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact948 : CountablyCompactSpace Unit :=
  propLogic5 _ _ fact943 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact949 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact950 : DiscreteTopology Unit :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact951 : ExtremallyDisconnected Unit :=
  propLogic5 _ _ fact950 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact952 : SecondCountableTopology Unit :=
  propLogic5 _ _ fact942 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact953 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact952 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact954 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact955 : T0Space Unit :=
  propLogic5 _ _ fact954 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition956 : Nonempty Unit := by
  have h1606 : Nonempty Unit := inferInstance
  exact h1606
theorem fact957 : TopologyByExample.HasClosedPoint Unit :=
  have _h1607 : Nonempty Unit := condition956
  propLogic41 _ _ _ fact943 fact955 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact958 : LocallyConnectedSpace Unit :=
  propLogic5 _ _ fact949 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact959 : LocallyPathConnectedSpace Unit :=
  propLogic5 _ _ fact949 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact960 : T2Space Unit :=
  propLogic5 _ _ fact949 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact961 : NormalSpace Unit :=
  propLogic41 _ _ _ fact943 fact960 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact962 : SeqCompactSpace Unit :=
  propLogic5 _ _ fact945 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact963 : WeaklyLocallyCompactSpace Unit :=
  propLogic5 _ _ fact943 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact964 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Appert)))
theorem fact965 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact966 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact965 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact967 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ _ fact966 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact968 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact969 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact970 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact971 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact972 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact971 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact973 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact974 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact975 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic2 _ _ _ _ fact969 fact972 fact974 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact976 : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact977 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic18 _ _ fact976 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact978 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic7 _ _ _ fact968 fact977 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact979 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact980 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.Appert)))
theorem fact981 : Countable TopologyByExample.Appert := inferInstance
theorem fact982 : Countable (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ _ fact981 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Appert)))
theorem fact983 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact984 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact985 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic7 _ _ _ fact984 fact974 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact986 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic18 _ _ fact985 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact987 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact988 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic41 _ _ _ fact969 fact972 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact989 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact988 fact974 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact990 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact991 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic18 _ _ fact990 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Appert)))
theorem fact992 : ¬(FrechetUrysohnSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic20 _ _ fact989 («conditional_rule.open-extension-frechet-urysohn-reflects» (X := (TopologyByExample.Appert)))
theorem fact993 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact994 : HereditarilyLindelofSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact981 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.Appert)))
theorem fact995 : NormalSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact996 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact981 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact997 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic127 _ _ _ _ _ fact995 fact971 fact996 fact984 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact998 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact999 : RegularSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact998 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact1000 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert :=
  propLogic41 _ _ _ fact994 fact999 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1001 : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic28 _ _ fact1000 («conditional_rule.open-extension-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1002 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic9 _ _ fact990 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1003 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic18 _ _ fact1002 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Appert)))
theorem fact1004 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic1 _ _ fact1003 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1005 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1006 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic9 _ _ fact985 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1007 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic18 _ _ fact1006 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1008 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic9 _ _ fact991 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1009 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.Appert)))
theorem fact1010 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1011 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic31 _ _ _ fact983 fact991 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1012 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact981 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact1013 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ _ fact1012 («conditional_rule.open-extension-separable» (X := (TopologyByExample.Appert)))
theorem fact1014 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1015 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1016 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact965 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1017 : T0Space TopologyByExample.Appert :=
  propLogic5 _ _ fact1016 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1018 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ _ fact1017 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Appert)))
theorem fact1019 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic115 _ _ _ _ fact982 fact1009 fact1011 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1020 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic144 _ _ _ _ fact964 fact1001 fact992 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1021 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic31 _ _ _ fact980 fact987 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1022 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic9 _ _ fact1020 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1023 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic9 _ _ fact1020 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1024 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic31 _ _ _ fact980 fact1004 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1025 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic32 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1026 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1027 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic19 _ _ fact1026 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1028 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1029 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic32 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1030 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact1031 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1032 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic3 _ _ _ fact1030 fact1031 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1033 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact1034 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact1033 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1035 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic7 _ _ _ fact1032 fact1034 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1036 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic18 _ _ fact1035 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1037 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact1035 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1038 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic18 _ _ fact1037 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1039 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic32 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1040 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
theorem fact1041 : ¬(Countable TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic79 _ _ fact1040 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)) (h1 := h1))
theorem fact1042 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic24 _ _ _ fact1030 fact1041 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1043 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic18 _ _ fact1042 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1044 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact1045 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic19 _ _ fact1044 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1046 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic32 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1047 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact1031 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1048 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic19 _ _ fact1047 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1049 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1050 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1051 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact1052 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact1051 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact1053 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1054 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact1053 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact1055 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1056 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1057 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact1056 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1058 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1787 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1788 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1787
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1788
  (by
    let X := ℝ
    let h_continuum := h1787
    let h_uncountable := h1788
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1059 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic31 _ _ _ fact1057 fact1058 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1060 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic138 _ _ _ _ _ fact1052 fact1054 fact1055 fact1059 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact1061 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact1060 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact1062 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic18 _ _ fact1061 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1063 : Nonempty (CofiniteTopology ℝ) := by
  have h1795 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1796 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1795
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1796
  have h1797 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1795
    let h_uncountable := h1796
    exact (inferInstance))
  let : Infinite ℝ := h1797
  have h1794 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1795
    let h_uncountable := h1796
    let h_infinite := h1797
    exact (inferInstance))
  exact h1794
theorem fact1064 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1798 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1065 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1066 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1067 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h1806 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1807 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1806
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1807
  have h1808 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1806
    let h_uncountable := h1807
    exact (inferInstance))
  let : Infinite ℝ := h1808
  (by
    let X := ℝ
    let h_continuum := h1806
    let h_uncountable := h1807
    let h_infinite := h1808
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1068 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic145 _ _ fact1067 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1069 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic18 _ _ fact1058 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1070 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1071 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1072 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1073 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ _ fact1072 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1074 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h1822 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1822
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact1075 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact1074 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1076 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ _ fact1075 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1077 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1826 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1078 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1079 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1080 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1833 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1081 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1836 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1082 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic9 _ _ fact1058 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1083 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic18 _ _ fact1082 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1084 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ _ fact1053 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1085 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1086 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1087 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1088 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ _ fact1087 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1089 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1853 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1090 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1856 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1091 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1859 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1092 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1862 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1093 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1865 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1094 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1095 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1870 : Nonempty (CofiniteTopology ℝ) := condition1063
  propLogic33 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1096 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1097 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact830 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1098 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h1877 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h1877
theorem fact1099 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1878 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1100 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1101 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1102 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact839 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1103 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1104 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1105 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ _ fact846 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1106 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ _ fact847 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1107 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1895 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1108 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1109 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1110 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1902 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1111 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1905 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1112 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact854 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1113 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact855 («conditional_rule.open-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1114 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1115 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1116 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ _ fact859 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1117 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1918 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1118 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1921 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1119 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1924 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1120 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1927 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1121 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1930 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1122 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1123 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1935 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1098
  propLogic33 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1124 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1125 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1124 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1126 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1127 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1940 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1939 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1126 h1940
    exact h1939
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1128 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1944 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1943 : T2Space TopologyByExample.OpenLongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1126 h1944
    exact h1943
theorem fact1129 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1130 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic23 _ _ _ fact1128 fact1129 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1131 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic23 _ _ _ fact1130 fact1129 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1132 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1133 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1132 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1134 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1135 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1136 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1137 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1136 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1138 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1139 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1128 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1140 : Nonempty TopologyByExample.OpenLongRay := by
  have h1954 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h1954
theorem fact1141 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h1955 : Nonempty TopologyByExample.OpenLongRay := condition1140
  propLogic0 _ _ fact1139 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1142 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1143 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1142 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1144 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1145 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ _ fact1135 fact1144 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1146 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1147 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact1146 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1148 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1149 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1142 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1150 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact1127 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1151 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact1134 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1152 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1151 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1153 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact1124 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1154 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact1145 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1155 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact1139 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1156 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ fact1133 fact1137 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1157 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact1156 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1158 : T25Space TopologyByExample.OpenLongRay :=
  propLogic11 _ _ _ fact1155 fact1130 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1159 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ fact1133 fact1143 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1160 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1161 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1162 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1163 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1988 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1987 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact1162 h1988
    exact h1987
theorem fact1164 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact1165 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact1164 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact1166 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact1167 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact1166 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact1168 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic8 _ _ _ fact1164 fact1160 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact1169 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact1168 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact1170 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1171 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1172 : Nonempty ℝ := by
  have h1999 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1999
theorem fact1173 : ¬(Subsingleton ℝ) :=
  have _h2000 : Nonempty ℝ := condition1172
  propLogic9 _ _ fact1171 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact1174 : ¬(DiscreteTopology ℝ) :=
  propLogic35 _ _ _ fact1167 fact1173 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1175 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1176 : SecondCountableTopology ℝ :=
  propLogic5 _ _ fact1175 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1177 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact1176 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1178 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic5 _ _ fact1161 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1179 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic5 _ _ fact1178 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1180 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic0 _ _ fact1179 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1181 : T2Space ℝ :=
  propLogic5 _ _ fact1170 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1182 : T1Space ℝ :=
  propLogic0 _ _ fact1181 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1183 : TopologyByExample.HasClosedPoint ℝ :=
  have _h2018 : Nonempty ℝ := condition1172
  propLogic0 _ _ fact1182 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact1184 : ¬(IndiscreteTopology ℝ) :=
  propLogic9 _ _ fact1160 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact1185 : LindelofSpace ℝ :=
  propLogic0 _ _ fact1176 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1186 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1187 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1188 : NormalSpace ℝ :=
  propLogic5 _ _ fact1163 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact1189 : PerfectlyNormalSpace ℝ :=
  propLogic5 _ _ fact1178 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact1190 : RegularSpace ℝ :=
  propLogic5 _ _ fact1165 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1191 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic5 _ _ fact1176 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact1192 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact1193 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact1192 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact1194 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic5 _ _ fact1176 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact1195 : T0Space ℝ :=
  propLogic0 _ _ fact1182 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1196 : T25Space ℝ :=
  propLogic5 _ _ fact1180 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1197 : WeaklyLocallyCompactSpace ℝ :=
  propLogic5 _ _ fact1192 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact1198 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic31 _ _ _ fact1167 fact1184 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact1199 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1200 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1199 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1201 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1202 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1201 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1203 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1204 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1205 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1204 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1206 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1207 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1206 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1208 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1209 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1199 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1210 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1211 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1212 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1213 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2059 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2059
theorem fact1214 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2060 : Nonempty TopologyByExample.RealsContinuumPower := condition1213
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1215 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic5 _ _ fact1203 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1216 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic10 _ _ _ fact1215 fact1201 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1217 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1218 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1217 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1219 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic9 _ _ fact1208 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1220 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic9 _ _ fact1210 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1221 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic7 _ _ _ fact1211 fact1201 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1222 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic9 _ _ fact1202 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1223 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic9 _ _ fact1210 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1224 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1225 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic7 _ _ _ fact1211 fact1219 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1226 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1227 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic31 _ _ _ fact1205 fact1209 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1228 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic9 _ _ fact1227 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1229 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic11 _ _ _ fact1226 fact1215 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1230 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic31 _ _ _ fact1218 fact1221 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1231 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact1232 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1231 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1233 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1232 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1234 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact669 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1235 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact1236 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1237 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic14 _ _ _ fact1235 fact1236 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1238 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic9 _ _ fact1237 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1239 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1238 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1240 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1239 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1241 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h2105 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h2105
theorem fact1242 : ¬(PreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2106 : Nonempty TopologyByExample.AttachedDispersionFan := condition1241
  have _h2107 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic33 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1243 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact1244 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1243 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1245 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1244 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1246 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1247 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact1246 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1248 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact680 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1249 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1247 fact1248 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1250 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact687 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1251 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact1252 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact1251 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1253 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact679 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1254 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1253 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1255 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1252 fact1254 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1256 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact1257 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1256 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1258 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic9 _ _ fact1256 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1259 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1258 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1260 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1261 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic5 _ _ fact1260 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1262 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1261 fact695 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1263 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2140 : Nonempty TopologyByExample.AttachedDispersionFan := condition1241
  have _h2141 : Nonempty TopologyByExample.ContinuumCube := condition661
  propLogic33 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1264 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1237 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1265 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1264 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1266 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1238 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1267 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact705 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1268 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic5 _ _ fact1251 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1269 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1268 fact708 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1270 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic9 _ _ fact1244 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1271 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1270 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1272 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1231 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1273 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact1274 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1273 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1275 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic74 _ _ _ fact65 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1276 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic75 _ _ _ fact1202 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1277 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic73 _ _ _ fact75 fact1203 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1278 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2170 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition86
  have _h2171 : Nonempty TopologyByExample.RealsContinuumPower := condition1213
  propLogic33 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1279 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic74 _ _ _ fact79 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1280 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic75 _ _ _ fact1210 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1281 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic75 _ _ _ fact1216 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1282 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic73 _ _ _ fact91 fact1218 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1283 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic74 _ _ _ fact92 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1284 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic75 _ _ _ fact1201 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1285 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2186 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition86
  have _h2187 : Nonempty TopologyByExample.RealsContinuumPower := condition1213
  propLogic33 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1286 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic75 _ _ _ fact1222 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1287 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic73 _ _ _ fact95 fact1215 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1288 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic75 _ _ _ fact1223 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1289 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic73 _ _ _ fact96 fact1224 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1290 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic74 _ _ _ fact97 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1291 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic74 _ _ _ fact64 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1292 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic74 _ _ _ fact103 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1293 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1294 : ¬(Finite ℕ) :=
  have h2207 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2207
  (by
    let X := ℕ
    let h_infinite := h2207
    exact (Infinite.not_finite))
theorem fact1295 : ¬(CompactSpace ℕ) :=
  propLogic17 _ _ _ fact1293 fact1294 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact1296 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic49 _ _ _ fact1295 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1297 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1298 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h2212 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h2211 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact1297 h2212
    exact h2211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1299 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2215 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h2214 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic5 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1293 h2215
    exact h2214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1300 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h2216 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h2213 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1299 h2216
    exact h2213
theorem fact1301 : CompletelyNormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1298 fact1300 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1302 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic19 _ _ fact502 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact1303 : ZeroDimensionalSpace ℕ :=
  propLogic5 _ _ fact1293 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact1304 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ fact1303 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact1305 : CompletelyRegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1302 fact1304 («conditional_rule.sum-completely-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1306 : Nonempty (ℕ → Bool) := by
  have h2227 : Nonempty (ℕ → Bool) := inferInstance
  exact h2227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1307 : Nonempty ℕ := by
  have h2230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2230
  have h2229 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2230
    exact (inferInstance))
  exact h2229
theorem fact1308 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2228 : Nonempty (ℕ → Bool) := condition1306
  have _h2231 : Nonempty ℕ := condition1307
  propLogic33 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1309 : Countable ℕ :=
  have h2237 : Countable ℕ := inferInstance
  let : Countable ℕ := h2237
  (by
    let X := ℕ
    let h_countable := h2237
    exact (inferInstance))
theorem fact1310 : LindelofSpace ℕ :=
  propLogic5 _ _ fact1309 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact1311 : ¬(CountablyCompactSpace ℕ) :=
  propLogic8 _ _ _ fact1310 fact1295 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact1312 : ¬(CountablyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic49 _ _ _ fact1311 («conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1313 : FirstCountableTopology (ℕ → Bool) :=
  propLogic19 _ _ fact510 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1314 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact1315 : SecondCountableTopology ℕ :=
  propLogic5 _ _ fact1314 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact1316 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact1315 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact1317 : FirstCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1313 fact1316 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1318 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic28 _ _ fact513 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact1319 : TopologyByExample.HasClosedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic146 _ _ _ fact1318 («conditional_rule.sum-has-closed-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1320 : SecondCountableTopology (ℕ → Bool) :=
  propLogic19 _ _ fact509 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact1321 : LindelofSpace (ℕ → Bool) :=
  propLogic0 _ _ fact1320 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact1322 : LindelofSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1321 fact1310 («conditional_rule.sum-lindelof» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1323 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic21 _ _ _ fact504 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1324 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic46 _ _ _ fact1323 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1325 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact521 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1326 : ¬(LocallyPathConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic46 _ _ _ fact1325 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1327 : NormalSpace (ℕ → Bool) :=
  propLogic5 _ _ fact1298 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact1328 : TopologyByExample.FullyT4Space ℕ :=
  propLogic5 _ _ fact1293 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact1329 : NormalSpace ℕ :=
  propLogic5 _ _ fact1328 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact1330 : NormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1327 fact1329 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1331 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic19 _ _ fact519 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact1332 : ParacompactSpace (ℕ → Bool) :=
  propLogic5 _ _ fact1331 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact1333 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic5 _ _ fact1293 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact1334 : ParacompactSpace ℕ :=
  propLogic5 _ _ fact1333 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact1335 : ParacompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1332 fact1334 («conditional_rule.sum-paracompact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1336 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2286 : Nonempty (ℕ → Bool) := condition1306
  have _h2287 : Nonempty ℕ := condition1307
  propLogic33 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1337 : RegularSpace (ℕ → Bool) :=
  propLogic19 _ _ fact523 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact1338 : RegularSpace ℕ :=
  propLogic5 _ _ fact1333 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact1339 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1337 fact1338 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1340 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1320 fact1315 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1341 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic19 _ _ fact525 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact1342 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic5 _ _ fact1309 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact1343 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1341 fact1342 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1344 : ¬(SeqCompactSpace ℕ) :=
  propLogic25 _ _ _ fact1333 fact1295 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact1345 : ¬(SeqCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic49 _ _ _ fact1344 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1346 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact497 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact1347 : SigmaCompactSpace ℕ :=
  propLogic5 _ _ fact1309 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact1348 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1346 fact1347 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1349 : T0Space (ℕ → Bool) :=
  propLogic19 _ _ fact529 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1350 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic5 _ _ fact1293 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1351 : T0Space ℕ :=
  propLogic5 _ _ fact1350 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1352 : T0Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1349 fact1351 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1353 : T1Space (ℕ → Bool) :=
  propLogic19 _ _ fact530 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1354 : T2Space ℕ :=
  propLogic5 _ _ fact1333 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1355 : T1Space ℕ :=
  propLogic0 _ _ fact1354 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact1356 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1353 fact1355 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1357 : T2Space (ℕ → Bool) :=
  propLogic19 _ _ fact531 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1358 : T2Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1357 fact1354 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1359 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic19 _ _ fact532 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1360 : TotallySeparatedSpace ℕ :=
  propLogic6 _ _ _ fact1303 fact1351 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact1361 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact1360 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact1362 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1359 fact1361 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1363 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic19 _ _ fact533 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact1364 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1363 fact1360 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1365 : T25Space (ℕ → Bool) :=
  propLogic19 _ _ fact534 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1366 : T25Space ℕ :=
  propLogic11 _ _ _ fact1351 fact1338 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact1367 : T25Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1365 fact1366 («conditional_rule.sum-urysohn» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1368 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact497 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact1369 : WeaklyLocallyCompactSpace ℕ :=
  propLogic5 _ _ fact1293 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact1370 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1368 fact1369 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1371 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic19 _ _ fact501 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact1372 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1371 fact1303 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1373 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact828 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1374 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact830 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1375 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic63 _ _ _ _ fact800 fact801 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1376 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1375 fact833 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1377 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact1378 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic5 _ _ fact1377 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1379 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1378 fact838 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1380 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic65 _ _ _ fact811 fact816 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact1381 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1380 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1382 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact842 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1383 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact1384 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic64 _ _ _ fact797 fact805 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1385 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h2385 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h2382 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic11 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact1383 fact1384 h2385
    exact h2382
theorem fact1386 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1385 fact846 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1387 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact1388 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic15 _ _ _ fact1384 fact1387 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1389 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1388 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1390 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic48 _ _ fact807 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1391 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact1390 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1392 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1391 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1393 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact829 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1394 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1390 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1395 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic63 _ _ _ _ fact800 fact801 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1396 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1395 fact853 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1397 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic48 _ _ fact821 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact1398 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1397 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1399 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic67 _ _ fact820 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact1400 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1399 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1401 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact856 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1402 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact857 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1403 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic68 _ _ fact823 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact1404 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1403 fact859 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1405 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic68 _ _ fact811 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact1406 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1405 fact860 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1407 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic69 _ _ _ fact800 fact801 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact1408 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1407 fact861 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1409 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic70 _ _ _ fact800 fact801 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1410 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1409 fact870 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1411 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1412 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1411 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1413 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact669 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1414 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1415 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2441 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2440 : T2Space TopologyByExample.LongLine := propLogic5 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1414 h2441
    exact h2440
theorem fact1416 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1417 : RegularSpace TopologyByExample.LongLine :=
  propLogic23 _ _ _ fact1415 fact1416 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1418 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic23 _ _ _ fact1417 fact1416 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1419 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact832 fact1418 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1420 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1421 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1420 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1422 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact680 fact1421 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1423 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic5 _ _ fact1421 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1424 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1248 fact1423 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1425 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact687 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1426 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact1427 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1426 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1428 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1427 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1429 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1430 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic5 _ _ fact1429 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1431 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1430 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1432 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact845 fact1431 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1433 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact844 fact1430 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1434 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact848 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1435 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2472 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2471 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1414 h2472
    exact h2471
theorem fact1436 : NormalSpace TopologyByExample.LongLine :=
  propLogic5 _ _ fact1435 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1437 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact695 fact1436 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1438 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact700 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1439 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact852 fact1417 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1440 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact705 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1441 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1442 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ fact1441 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1443 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1442 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1444 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact712 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1445 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ fact1427 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1446 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1445 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1447 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1415 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1448 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1447 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1449 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact858 fact1448 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1450 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact660 fact1447 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1451 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact659 fact1415 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1452 : T25Space TopologyByExample.LongLine :=
  propLogic11 _ _ _ fact1448 fact1417 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1453 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact869 fact1452 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1454 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact719 fact1416 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1455 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1456 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1455 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1457 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1456 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1458 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1459 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1458 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1460 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic81 _ _ _ fact1457 fact1459 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1461 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1462 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1461 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1463 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1464 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic5 _ _ fact1463 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1465 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic81 _ _ _ fact1462 fact1464 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1466 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1455 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1467 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1466 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1468 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1469 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic41 _ _ _ fact1463 fact1468 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1470 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic81 _ _ _ fact1467 fact1469 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1471 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1457 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1472 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic5 _ _ fact1459 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1473 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic81 _ _ _ fact1471 fact1472 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1474 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1475 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic9 _ _ fact1474 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1476 : ¬(TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic49 _ _ _ fact1475 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1477 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1478 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic49 _ _ _ fact1477 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1479 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2546 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2546
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2546
    exact (not_subsingleton X))
theorem fact1480 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic31 _ _ _ fact1455 fact1479 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1481 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic46 _ _ _ fact1480 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1482 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic9 _ _ fact1480 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1483 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic46 _ _ _ fact1482 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1484 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1455 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1485 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1486 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic17 _ _ _ fact1485 fact1479 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1487 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic24 _ _ _ fact1484 fact1486 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1488 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic46 _ _ _ fact1487 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1489 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1455 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1490 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.IndiscreteCardinality.nat_not_finite
theorem fact1491 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic35 _ _ _ fact1461 fact1490 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact1492 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic31 _ _ _ fact1489 fact1491 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1493 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic46 _ _ _ fact1492 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1494 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic9 _ _ fact1487 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1495 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic46 _ _ _ fact1494 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1496 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic9 _ _ fact1487 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1497 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic46 _ _ _ fact1496 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1498 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic81 _ _ _ fact1456 fact1458 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1499 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic20 _ _ fact65 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1500 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic19 _ _ fact67 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1501 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact1500 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1502 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic82 _ _ fact75 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1503 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1504 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact1503 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1505 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic18 _ _ fact79 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1506 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic19 _ _ fact83 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1507 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1508 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic19 _ _ fact78 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1509 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1510 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic20 _ _ fact92 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1511 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1512 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1513 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1514 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic147 _ _ _ _ fact1511 fact1512 fact1513 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1515 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic85 _ _ _ fact71 fact80 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1516 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic19 _ _ fact96 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1517 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic18 _ _ fact97 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1518 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic18 _ _ fact64 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1519 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic82 _ _ fact99 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1520 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic82 _ _ fact73 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1521 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic82 _ _ fact102 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1522 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic83 _ _ fact65 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1523 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1524 : Nonempty (CofiniteTopology ℕ) := by
  have h2630 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2630
  have h2629 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2630
    exact (inferInstance))
  exact h2629
theorem fact1525 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h2631 : Nonempty (CofiniteTopology ℕ) := condition1524
  propLogic5 _ _ fact1523 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1526 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h2638 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2638
  (by
    let X := ℕ
    let h_infinite := h2638
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1527 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact1526 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1528 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2642 : Countable ℕ := inferInstance
  let : Countable ℕ := h2642
  have h2643 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2643
  (by
    let X := ℕ
    let h_countable := h2642
    let h_infinite := h2643
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1529 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1528 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1530 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact1527 fact1529 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1531 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1530 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1532 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1531 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1533 : Countable (CofiniteTopology ℕ) :=
  have h2651 : Countable ℕ := inferInstance
  let : Countable ℕ := h2651
  (by
    let X := ℕ
    let h_countable := h2651
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1534 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h2654 : Countable ℕ := inferInstance
  let : Countable ℕ := h2654
  (by
    let X := ℕ
    let h_countable := h2654
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1535 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1536 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2657 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2657
  (by
    let X := ℕ
    let h_infinite := h2657
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1537 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1538 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2658 : Nonempty (CofiniteTopology ℕ) := condition1524
  propLogic42 _ _ _ _ _ _ fact1523 fact1534 fact1535 fact1536 fact1537 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1539 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact1533 fact1538 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1540 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic83 _ _ fact1539 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1541 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1542 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1541 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1543 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1534 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1544 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1543 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1545 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1546 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1534 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1547 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1546 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1548 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1549 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact1548 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1550 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2682 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2682
  (by
    let X := ℕ
    let h_infinite := h2682
    exact (inferInstance))
theorem fact1551 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ fact1550 fact1528 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1552 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1551 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1553 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2688 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2688
  (by
    let X := ℕ
    let h_infinite := h2688
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1554 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1553 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1555 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1554 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1556 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1530 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1557 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1531 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1558 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic18 _ _ fact1557 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1559 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1535 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1560 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1553 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1561 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact1559 fact1560 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1562 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1561 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1563 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact1534 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1564 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1565 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1564 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1566 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1567 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1566 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1568 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact1523 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1569 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1568 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1570 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic82 _ _ fact1559 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1571 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic82 _ _ fact1535 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1572 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1553 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1573 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic83 _ _ fact1560 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1574 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic82 _ _ fact1523 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1575 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact1576 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic5 _ _ fact1575 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1577 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact1578 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact1579 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic9 _ _ fact1578 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1580 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic10 _ _ _ fact1577 fact1579 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1581 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic9 _ _ fact1580 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1582 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic14 _ _ _ fact1576 fact1581 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1583 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1582 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1584 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic20 _ _ fact1583 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1585 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic0 _ _ fact1577 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1586 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic0 _ _ fact1585 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1587 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ _ fact1576 fact1579 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1588 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ _ fact1586 fact1587 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1589 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic83 _ _ fact1588 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1590 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1591 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic0 _ _ fact1590 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))))
theorem fact1592 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact1593 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic5 _ _ fact1592 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1594 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic19 _ _ fact1593 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1595 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact1596 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1595 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1597 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1596 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1598 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic18 _ _ fact1597 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1599 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic32 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1600 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic5 _ _ fact1575 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1601 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic5 _ _ fact1600 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1602 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic0 _ _ fact1576 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1603 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic15 _ _ _ fact1602 fact1580 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1604 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic20 _ _ fact1603 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1605 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic20 _ _ fact1582 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1606 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_closedRetracts
theorem fact1607 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic9 _ _ fact1606 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1608 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic9 _ _ fact1607 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1609 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ _ fact1586 fact1608 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1610 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic20 _ _ fact1609 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1611 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact1612 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic19 _ _ fact1611 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1613 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic82 _ _ fact1586 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1614 : T1Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic82 _ _ fact1585 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1615 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic20 _ _ fact1607 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1616 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic83 _ _ fact1608 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1617 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic82 _ _ fact1592 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1618 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact598 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1619 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic20 _ _ fact1618 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1620 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1621 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1622 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic103 _ _ _ fact1620 fact1621 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1623 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ fact1622 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1624 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ _ fact1623 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1625 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic20 _ _ fact1624 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1626 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1627 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1626 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1628 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact604 fact1627 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1629 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ fact1628 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1630 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact1631 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ _ fact1630 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1632 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic18 _ _ fact1631 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1633 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic32 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1634 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact610 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1635 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic18 _ _ fact1634 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1636 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact614 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1637 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic20 _ _ fact1636 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1638 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact616 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1639 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic20 _ _ fact1638 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1640 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1641 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1642 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ _ _ fact1640 fact1641 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1643 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact617 fact1642 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1644 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact1627 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1645 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact605 fact1644 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1646 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic85 _ _ _ fact1643 fact1645 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1647 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact619 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1648 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic20 _ _ fact1647 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1649 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic68 _ _ fact1620 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact1650 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact620 fact1649 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1651 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ fact1650 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1652 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact603 fact1626 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1653 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ fact1652 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1654 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact621 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1655 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic18 _ _ fact1654 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1656 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1657 : T0Space TopologyByExample.RationalSequence :=
  propLogic5 _ _ fact1656 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1658 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic68 _ _ fact1657 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1659 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact622 fact1658 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1660 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic82 _ _ fact1659 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1661 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic83 _ _ fact1618 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1662 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1663 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1662 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1664 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic20 _ _ fact1663 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1665 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1666 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact1665 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1667 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1668 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1669 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic41 _ _ _ fact1667 fact1668 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1670 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ _ fact1669 fact1663 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1671 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ _ _ fact1666 fact1670 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1672 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1671 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1673 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic20 _ _ fact1672 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1674 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1675 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact1674 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact1676 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact1667 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1677 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact1676 fact1663 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1678 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic18 _ _ fact1677 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1679 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1680 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic41 _ _ _ fact1679 fact1668 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1681 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1662 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1682 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact1680 fact1681 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1683 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1682 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1684 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic18 _ _ fact1683 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1685 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic19 _ _ fact1676 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1686 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact1665 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1687 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic5 _ _ fact1686 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1688 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ _ fact1667 fact1668 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1689 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact1688 fact1681 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1690 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic20 _ _ fact1689 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1691 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic20 _ _ fact1671 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1692 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact1665 fact1677 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1693 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact1692 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1694 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic18 _ _ fact1693 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1695 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact1683 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1696 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic20 _ _ fact1695 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1697 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact1667 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1698 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic19 _ _ fact1697 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1699 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact1667 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1700 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic19 _ _ fact1699 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1701 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact1668 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1702 : T0Space (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic82 _ _ fact1701 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1703 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic83 _ _ fact1663 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1704 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1705 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact1704 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1706 : Nonempty TopologyByExample.Helly.Space := by
  have h2953 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h2953
theorem fact1707 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h2954 : Nonempty TopologyByExample.Helly.Space := condition1706
  propLogic0 _ _ fact1705 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1708 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic114 _ _ _ fact1707 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1709 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact666 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1710 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact1708 fact1709 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1711 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic20 _ _ fact1710 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1712 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1713 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1712 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1714 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact1708 fact1713 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1715 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic20 _ _ fact1714 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1716 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact676 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1717 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact1708 fact1716 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1718 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic83 _ _ fact1717 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1719 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1720 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact1719 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1721 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1720 fact682 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1722 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact1708 fact1721 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1723 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic19 _ _ fact1722 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1724 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1725 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1726 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1724 fact1725 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1727 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact1708 fact1726 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1728 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic19 _ _ fact1727 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1729 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact664 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1730 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact1708 fact1729 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1731 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic18 _ _ fact1730 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1732 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1733 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact1732 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1734 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact1733 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1735 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1736 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1735 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1737 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1734 fact1736 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1738 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1708 fact1737 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1739 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact1738 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1740 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1733 fact1735 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1741 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1708 fact1740 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1742 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic28 _ _ fact1741 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1743 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact675 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1744 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact1708 fact1743 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1745 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1744 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1746 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic20 _ _ fact1745 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1747 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic41 _ _ _ fact1719 fact1704 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1748 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1747 fact697 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1749 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1708 fact1748 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1750 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic5 _ _ fact1722 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1751 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic85 _ _ _ fact1749 fact1750 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1752 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic9 _ _ fact1712 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1753 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1752 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1754 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact1708 fact1753 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1755 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic18 _ _ fact1754 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1756 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic20 _ _ fact1744 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1757 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1758 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic9 _ _ fact1757 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1759 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1760 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact1708 fact1759 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1761 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic20 _ _ fact1760 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1762 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1763 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1762 fact709 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1764 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1708 fact1763 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1765 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic19 _ _ fact1764 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1766 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact1724 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1767 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact1766 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1768 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact1767 fact1720 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1769 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1768 fact681 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1770 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1708 fact1769 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1771 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic19 _ _ fact1770 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1772 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact665 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1773 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact1708 fact1772 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1774 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic18 _ _ fact1773 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1775 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ fact1708 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1776 : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic83 _ _ fact1775 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1777 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1775 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1778 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic83 _ _ fact1777 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1779 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact1719 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1780 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1779 fact720 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1781 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact1708 fact1780 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1782 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ _ fact1781 fact1744 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1783 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic20 _ _ fact1782 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1784 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1782 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1785 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic83 _ _ fact1784 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1786 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic83 _ _ fact1710 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1787 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic74 _ _ _ fact65 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1788 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic20 _ _ fact1787 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1789 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact67 fact366 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1790 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic19 _ _ fact1789 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1791 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic0 _ _ fact1790 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1792 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact75 fact371 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1793 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic82 _ _ fact1792 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1794 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1795 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic0 _ _ fact1794 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1796 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic74 _ _ _ fact79 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1797 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ fact1796 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1798 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic75 _ _ _ fact361 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1799 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ fact1798 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1800 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact78 fact381 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1801 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic19 _ _ fact1800 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1802 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact91 fact383 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1803 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic5 _ _ fact1802 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1804 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic74 _ _ _ fact92 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1805 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic20 _ _ fact1804 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1806 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact71 fact368 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1807 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact80 fact375 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1808 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic85 _ _ _ fact1806 fact1807 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1809 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact95 fact386 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1810 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic5 _ _ fact1809 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1811 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic75 _ _ _ fact387 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1812 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic20 _ _ fact1811 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1813 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact96 fact388 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1814 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic19 _ _ fact1813 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1815 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic74 _ _ _ fact97 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1816 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ fact1815 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1817 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic74 _ _ _ fact64 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1818 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ fact1817 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1819 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic83 _ _ fact1787 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1820 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1411 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1821 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1820 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1822 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1823 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1822 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1824 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1823 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1825 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1826 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1827 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic41 _ _ _ fact1825 fact1826 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1828 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1827 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1829 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1828 fact1418 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1830 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1829 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1831 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1825 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1832 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1831 fact1421 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1833 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic19 _ _ fact1832 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1834 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1835 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1836 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1834 fact1835 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1837 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic19 _ _ fact1836 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1838 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1427 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1839 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact1838 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1840 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1841 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1840 fact1431 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1842 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact1841 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1843 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1844 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1843 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1845 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1844 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1846 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact1822 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1847 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1846 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1848 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1847 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1849 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1848 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1850 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic41 _ _ _ fact1825 fact1826 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1851 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1850 fact1436 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1852 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1831 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1853 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1852 fact1423 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1854 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic85 _ _ _ fact1851 fact1853 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1855 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1846 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1856 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact1855 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1857 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1825 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1858 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic23 _ _ _ fact1826 fact1857 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1859 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1858 fact1417 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1860 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact1859 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1861 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1862 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1861 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1863 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1862 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1864 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1863 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1865 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1861 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1866 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact1865 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1867 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1834 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1868 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1867 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1869 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 _ _ _ fact1868 fact1831 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1870 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1869 fact1420 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1871 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic19 _ _ fact1870 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1872 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1445 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1873 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact1872 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1874 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1826 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1875 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1874 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1876 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1875 fact1448 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1877 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1876 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1878 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1874 fact1447 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1879 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1878 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1880 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1826 fact1415 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1881 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact1880 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1882 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic11 _ _ _ fact1875 fact1858 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1883 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1882 fact1452 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1884 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1883 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1885 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic83 _ _ fact1820 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1886 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact666 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1887 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic20 _ _ fact1886 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1888 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic18 _ _ fact1531 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1889 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic75 _ _ _ fact1888 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1890 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic20 _ _ fact1889 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1891 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact676 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1892 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic83 _ _ fact1891 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1893 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1894 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact682 fact1893 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1895 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic19 _ _ fact1894 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1896 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1543 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1897 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact1725 fact1896 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1898 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic19 _ _ fact1897 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1899 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact664 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1900 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic18 _ _ fact1899 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1901 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1548 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1902 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact1736 fact1901 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1903 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic5 _ _ fact1902 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1904 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic18 _ _ fact1551 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1905 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic75 _ _ _ fact1904 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1906 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic20 _ _ fact1905 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1907 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact673 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1908 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1907 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1909 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact1908 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1910 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic20 _ _ fact1909 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1911 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1912 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact697 fact1911 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1913 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic5 _ _ fact682 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1914 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1915 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact1913 fact1914 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1916 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic85 _ _ _ fact1912 fact1915 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1917 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact674 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1918 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact1917 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1919 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic18 _ _ fact1918 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1920 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact675 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1921 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic20 _ _ fact1920 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1922 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact664 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1923 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact1922 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1924 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic20 _ _ fact1923 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1925 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1564 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1926 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact709 fact1925 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1927 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic19 _ _ fact1926 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1928 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1929 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact681 fact1928 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1930 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic19 _ _ fact1929 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1931 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact665 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1932 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic18 _ _ fact1931 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1933 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1559 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1934 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact672 fact1933 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1935 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic82 _ _ fact1934 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1936 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact673 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1937 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic83 _ _ fact1936 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1938 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact1907 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1939 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic20 _ _ fact1938 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1940 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact1907 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1941 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact1940 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1942 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic83 _ _ fact1941 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1943 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic83 _ _ fact1886 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1944 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1945 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1946 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic6 _ _ _ fact1944 fact1945 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1947 : T2Space TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1946 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1948 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1949 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ _ fact1947 fact1948 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1950 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic48 _ _ fact1949 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1951 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1948 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1952 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic48 _ _ fact1951 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1953 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1944 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1954 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic148 _ _ fact1953 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1955 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1956 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic0 _ _ fact1955 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))))
theorem fact1957 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1958 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1957 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1959 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic68 _ _ fact1958 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1960 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1961 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic68 _ _ fact1960 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1962 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic32 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.VaughanSpace)))
theorem fact1963 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic5 _ _ fact1953 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1964 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic10 _ _ _ fact1963 fact1948 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1965 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic67 _ _ fact1964 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1966 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic9 _ _ fact1951 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1967 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ _ fact1944 fact1966 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1968 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic48 _ _ fact1967 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1969 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic48 _ _ fact1948 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1970 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic67 _ _ fact1966 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1971 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic0 _ _ fact1963 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1972 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1973 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic9 _ _ fact1972 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1974 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1973 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1975 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic48 _ _ fact1974 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1976 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic67 _ _ fact1973 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1977 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic5 _ _ fact1960 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1978 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic5 _ _ fact1977 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1979 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic11 _ _ _ fact1978 fact1958 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1980 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic68 _ _ fact1979 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1981 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic9 _ _ fact1964 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1982 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic67 _ _ fact1981 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1983 : T0Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic148 _ _ fact1945 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.VaughanSpace)))
theorem fact1984 : T1Space TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1947 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1985 : T1Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic148 _ _ fact1984 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1986 : T2Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic0 _ _ fact1947 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1987 : T25Space TopologyByExample.VaughanSpace :=
  propLogic5 _ _ fact1946 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1988 : T25Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic148 _ _ fact1987 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1989 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic83 _ _ fact1949 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1990 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1991 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1990 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1992 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h3477 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h3477
theorem fact1993 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h3478 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1992
  propLogic0 _ _ fact1991 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1994 : Nonempty TopologyByExample.LongLine := by
  have h3481 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h3481
theorem fact1995 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3482 : Nonempty TopologyByExample.LongLine := condition1994
  propLogic0 _ _ fact1447 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1996 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic131 _ _ _ _ _ fact1993 fact1995 fact1411 («conditional_rule.wedge-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1997 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1998 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3488 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h3487 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic5 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1997 h3488
    exact h3487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1999 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3489 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h3486 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1998 h3489
    exact h3486
theorem fact2000 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic129 _ _ _ _ _ fact1993 fact1995 fact1999 fact1435 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2001 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3495 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h3494 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic5 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1998 h3495
    exact h3494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2002 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3498 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h3497 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1997 h3498
    exact h3497
theorem fact2003 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact2002 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2004 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact2001 fact2003 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2005 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact2004 fact2003 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2006 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic129 _ _ _ _ _ fact1993 fact1995 fact2005 fact1418 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2007 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact2008 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact2009 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact2008 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact2010 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic129 _ _ _ _ _ fact1993 fact1995 fact2007 fact2009 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2011 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact2002 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2012 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic129 _ _ _ _ _ fact1993 fact1995 fact2011 fact1421 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2013 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact2014 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic129 _ _ _ _ _ fact1993 fact1995 fact2013 fact1835 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2015 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic133 _ _ _ _ _ fact1993 fact1995 fact1427 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2016 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact2017 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic132 _ _ _ _ _ fact1993 fact1995 fact2016 fact1431 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2018 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact2019 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact2018 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2020 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic31 _ _ _ fact2002 fact2019 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2021 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact2020 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2022 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ _ fact1990 fact2021 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2023 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic134 _ _ _ _ _ fact1993 fact1995 fact2022 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2024 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact1999 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2025 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic132 _ _ _ _ _ fact1993 fact1995 fact2024 fact1436 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2026 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact2018 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2027 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic116 _ _ _ _ fact1991 fact2016 fact2026 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2028 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact2027 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2029 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic10 _ _ _ fact1990 fact2028 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2030 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic134 _ _ _ _ _ fact1993 fact1995 fact2029 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2031 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact2002 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2032 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact2031 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2033 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact2018 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2034 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic25 _ _ _ fact2032 fact2033 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2035 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic134 _ _ _ _ _ fact1993 fact1995 fact2034 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2036 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic132 _ _ _ _ _ fact1993 fact1995 fact2004 fact1417 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2037 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact2018 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2038 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact2037 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2039 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic134 _ _ _ _ _ fact1993 fact1995 fact2038 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2040 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic134 _ _ _ _ _ fact1993 fact1995 fact2037 («conditional_rule.wedge-separable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2041 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3563 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h3562 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1998 fact2011 h3563
    exact h3562
theorem fact2042 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic132 _ _ _ _ _ fact1993 fact1995 fact2041 fact1420 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2043 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic133 _ _ _ _ _ fact1993 fact1995 fact1445 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2044 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic132 _ _ _ _ _ fact1993 fact1995 fact2003 fact1416 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
