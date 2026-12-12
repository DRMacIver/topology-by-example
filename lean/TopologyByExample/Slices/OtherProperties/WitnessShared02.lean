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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CocountableReals
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.Sierpinski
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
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
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact2 : ¬(CompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
theorem fact5 : ¬(NormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic7 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact6 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact7 : ¬(RegularSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_regularSpace
theorem fact8 : ¬(CompletelyRegularSpace TopologyByExample.AlexandroffPlank) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact9 : ¬(PreconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_preconnectedSpace
theorem fact10 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffPlank.not_countableChainCondition
theorem fact11 : ¬(CountablyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_firstCountableTopology
theorem fact13 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
theorem fact15 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact17 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact20 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact21 : T25Space TopologyByExample.AlexandroffPlank :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact22 : T2Space TopologyByExample.AlexandroffPlank :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact23 : T1Space TopologyByExample.AlexandroffPlank :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact24 : T0Space TopologyByExample.AlexandroffPlank :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact25 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact27 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact28 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic20 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact30 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact31 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact32 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact33 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact34 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic14 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact36 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact37 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact38 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact39 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact40 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact41 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact42 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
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
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact48 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact49 : SigmaCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact50 : LindelofSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact51 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact53 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic14 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact55 : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic9 _ _ _ fact33 fact54 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact56 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact57 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact58 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact59 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact60 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic12 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact61 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact62 : T25Space TopologyByExample.AlexandroffSquare :=
  propLogic15 _ _ _ fact59 fact55 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact63 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic12 _ _ _ fact37 fact48 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact64 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact65 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact66 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact67 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact68 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact69 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact70 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact71 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact72 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact73 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact74 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact75 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact76 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact77 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact78 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact79 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact80 : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact81 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact82 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact83 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition84 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h118 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h118
theorem fact85 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h119 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact86 : LindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact87 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact88 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact89 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic14 _ _ _ fact65 fact88 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact90 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact91 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic42 _ _ _ fact82 fact90 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact92 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact93 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact94 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic15 _ _ _ fact93 fact73 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact95 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact96 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact97 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic12 _ _ _ fact72 fact75 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact98 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact99 : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact100 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic137 _ _ _ _ fact77 fact83 fact76 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact101 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact102 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact103 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact104 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact105 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact106 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact107 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact108 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact109 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact110 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact111 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact112 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact108 fact111 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact113 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact114 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact115 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact116 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact115 fact102 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact117 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact118 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic19 _ _ _ fact114 fact101 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact119 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact120 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact121 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact122 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition123 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h186 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h186
theorem fact124 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h187 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact125 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact126 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact127 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact128 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic80 _ _ _ _ fact113 fact103 fact101 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact129 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact130 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact109 fact119 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact131 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h199 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact132 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic42 _ _ _ fact109 fact131 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact133 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact134 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact135 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact103 fact102 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact136 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact137 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact138 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact113 fact119 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact139 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact140 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact141 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact133 fact128 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact142 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact113 fact127 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact143 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.BingExampleG.closed_discrete_continuum
theorem fact144 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
theorem fact145 : ¬(CompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact146 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact147 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact148 : CompletelyRegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact149 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_perfectlyNormalSpace
theorem fact150 : ¬(IndiscreteTopology TopologyByExample.BingExampleG.Space) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact151 : ¬(PreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic11 _ _ _ fact147 fact150 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact152 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BingExampleG.not_countableChainCondition
theorem fact153 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic55 _ _ fact143 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact154 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact153 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact155 : ¬(CountablyCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact156 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact157 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_firstCountableTopology
theorem fact158 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_metacompactSpace
theorem fact159 : ¬(ParacompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact160 : ¬(LindelofSpace TopologyByExample.BingExampleG.Space) :=
  propLogic41 _ _ _ fact156 fact159 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact161 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic11 _ _ _ fact147 fact149 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact162 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact163 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact164 : NormalSpace TopologyByExample.BingExampleG.Space :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact165 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact166 : RegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact167 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact168 : ¬(SecondCountableTopology TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact169 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact170 : ¬(SeqCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact171 : ¬(SigmaCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact172 : T0Space TopologyByExample.BingExampleG.Space :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact173 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space :=
  propLogic8 _ _ _ fact147 fact172 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact174 : T2Space TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact175 : T1Space TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact176 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact177 : T25Space TopologyByExample.BingExampleG.Space :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact178 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact179 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_coherentSpace
theorem fact180 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact181 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact182 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact183 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact184 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact185 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact186 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact187 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic18 _ _ _ fact183 fact186 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact188 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact189 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact190 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact191 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact192 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact193 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic13 _ _ _ fact192 fact181 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact194 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact195 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact196 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact197 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition198 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h297 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h297
theorem fact199 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h298 : Nonempty TopologyByExample.CircleTwoOrigins := condition198
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact200 : ¬(TopologyByExample.KCSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact201 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact202 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact203 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact204 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact205 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact206 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact207 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact208 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact209 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic15 _ _ _ fact208 fact191 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact210 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact211 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact212 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact213 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic12 _ _ _ fact190 fact194 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact214 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact215 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact216 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact217 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact218 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact219 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic24 _ _ fact218 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact220 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic23 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact221 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact222 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact223 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact224 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic24 _ _ fact223 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact225 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic42 _ _ _ fact220 fact224 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition226 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h348 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h348
theorem fact227 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h349 : Nonempty TopologyByExample.AttachedDispersionFan := condition226
  propLogic21 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact228 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact229 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic23 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact230 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact231 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact232 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact233 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic24 _ _ fact232 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact234 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact235 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact236 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic22 _ _ fact235 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact237 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact238 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact239 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact240 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic22 _ _ fact239 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact241 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic23 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact242 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact243 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h376 : Nonempty TopologyByExample.AttachedDispersionFan := condition226
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact244 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic2 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact245 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact246 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact247 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact248 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic24 _ _ fact247 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact249 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic3 _ _ _ fact245 fact248 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact250 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h388 : Nonempty TopologyByExample.AttachedDispersionFan := condition226
  propLogic21 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact251 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact252 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic24 _ _ fact251 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact253 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic24 _ _ fact217 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact254 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact255 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic22 _ _ fact254 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact256 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h399 : Nonempty TopologyByExample.AttachedDispersionFan := condition226
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact257 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h402 : Nonempty TopologyByExample.AttachedDispersionFan := condition226
  propLogic21 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact258 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h405 : Nonempty TopologyByExample.AttachedDispersionFan := condition226
  propLogic21 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact259 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact260 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact261 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic24 _ _ fact260 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact262 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h412 : Nonempty TopologyByExample.AttachedDispersionFan := condition226
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact263 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition264 : Nonempty TopologyByExample.LongRay := by
  have h416 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition265 : Nonempty TopologyByExample.ContinuumCube := by
  have h418 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h418
theorem fact266 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h417 : Nonempty TopologyByExample.LongRay := condition264
  have _h419 : Nonempty TopologyByExample.ContinuumCube := condition265
  propLogic66 _ _ _ fact263 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact267 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact266 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact268 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic23 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact269 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact270 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact271 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact272 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact271 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact273 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic42 _ _ _ fact268 fact272 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition274 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h434 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h434
theorem fact275 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h435 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition274
  propLogic21 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact276 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact277 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic23 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact278 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact279 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact280 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ _ fact279 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact281 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact282 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact283 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact284 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact285 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic27 _ _ fact284 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact286 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic28 _ _ _ _ fact281 fact283 fact285 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact287 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h452 : Nonempty TopologyByExample.LongRay := condition264
  propLogic50 _ _ fact286 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact288 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact287 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact289 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact290 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h460 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h459 : T2Space TopologyByExample.LongRay := propLogic6 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact289 h460
    exact h459
theorem fact291 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact292 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h462 : Nonempty TopologyByExample.LongRay := condition264
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact293 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h465 : Nonempty TopologyByExample.ContinuumCube := condition265
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact294 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact295 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact296 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact297 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact296 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact298 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic13 _ _ _ fact297 fact263 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact299 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h475 : Nonempty TopologyByExample.ContinuumCube := condition265
  propLogic50 _ _ fact298 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact300 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact299 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact301 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic23 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact302 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact303 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h484 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition274
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact304 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact305 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact306 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact307 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact306 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact308 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ _ fact305 fact307 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact309 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h496 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition274
  propLogic21 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact310 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact311 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact312 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact313 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h504 : Nonempty TopologyByExample.ContinuumCube := condition265
  propLogic50 _ _ fact312 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact314 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact313 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact315 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic23 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact316 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact317 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact316 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact318 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact319 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h515 : Nonempty TopologyByExample.LongRay := condition264
  have _h516 : Nonempty TopologyByExample.ContinuumCube := condition265
  propLogic66 _ _ _ fact318 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact320 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ fact319 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact321 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact322 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact323 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact321 fact322 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact324 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ _ fact323 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact325 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h528 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition274
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact326 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h531 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition274
  propLogic21 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact327 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h534 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition274
  propLogic21 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact328 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact303 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact329 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact330 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact331 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact329 fact330 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact332 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ _ fact331 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact333 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h545 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition274
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact334 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition335 : Nonempty ℝ := by
  have h548 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition336 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h550 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h550
theorem fact337 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h549 : Nonempty ℝ := condition335
  have _h551 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic67 _ _ _ fact334 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact338 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact339 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact340 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact341 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact339 fact340 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact342 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact343 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact344 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact345 : CompletelyRegularSpace ℝ :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact346 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact347 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact348 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact347 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact349 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact346 fact348 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact350 : CompletelyRegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact345 fact349 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact351 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact352 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact353 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact354 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact355 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact356 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact352 fact355 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact357 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact358 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact359 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic10 _ _ _ fact357 fact358 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact360 : ¬(CountablyCompactSpace ℝ) :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact361 : ¬(CountablyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h584 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic50 _ _ fact360 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact362 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact363 : ¬(Subsingleton ℝ) :=
  have _h589 : Nonempty ℝ := condition335
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact364 : ¬(DiscreteTopology ℝ) :=
  propLogic41 _ _ _ fact352 fact363 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact365 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h592 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic50 _ _ fact364 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact366 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact367 : SecondCountableTopology ℝ :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact368 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact369 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact370 : FirstCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact371 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact372 : T2Space ℝ :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact373 : T1Space ℝ :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact374 : TopologyByExample.HasClosedPoint ℝ :=
  have _h608 : Nonempty ℝ := condition335
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact375 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact376 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact377 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h615 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact378 : TopologyByExample.HasClosedPoint (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact374 fact377 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact379 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact380 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact379 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact381 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact367 fact380 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact382 : LindelofSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact383 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact384 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact385 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact386 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact385 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact387 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact384 fact386 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact388 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact389 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact390 : LocallyPathConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact383 fact389 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact391 : RegularSpace ℝ :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact392 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact391 fact346 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact393 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact394 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact395 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact393 fact394 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact396 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact392 fact395 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact397 : ParacompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact398 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact351 fact354 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact399 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact400 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact380 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact401 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact399 fact400 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact402 : ¬(SeqCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact403 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact404 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact403 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact405 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact347 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact406 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact404 fact405 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact407 : T0Space ℝ :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact408 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact409 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact407 fact408 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact410 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact373 fact376 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact411 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact372 fact375 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact412 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact413 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h678 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic4 _ _ fact412 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact414 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ _ fact354 fact413 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact415 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact416 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h682 : Nonempty ℝ := condition335
  have _h683 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic67 _ _ _ fact415 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact417 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact418 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h688 : Nonempty ℝ := condition335
  have _h689 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic67 _ _ _ fact417 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact419 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact420 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact421 : T25Space ℝ :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact422 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact423 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact424 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact423 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact425 : T25Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact421 fact424 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact426 : WeaklyLocallyCompactSpace ℝ :=
  propLogic6 _ _ fact403 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact427 : WeaklyLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact426 fact348 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact428 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact429 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic12 _ _ _ fact355 fact428 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact430 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h714 : Nonempty ℝ := condition335
  have _h715 : Nonempty (Set.Ico (0 : ℝ) 1) := condition336
  propLogic67 _ _ _ fact429 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact431 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_abelianFundamentalGroupSpace
theorem fact432 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact433 : ¬(LocallyCompactSpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_locallyCompactSpace
theorem fact434 : ¬(CompactSpace TopologyByExample.CountableBouquet) :=
  propLogic19 _ _ _ fact432 fact433 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact435 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact436 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact437 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic6 _ _ fact436 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact438 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact439 : R0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact440 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic9 _ _ _ fact437 fact439 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact441 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact442 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact443 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact444 : ¬(CountablyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic11 _ _ _ fact435 fact443 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact445 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact446 : T0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact447 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CountableBouquet :=
  propLogic14 _ _ _ fact440 fact446 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition448 : Nonempty TopologyByExample.CountableBouquet := by
  have h738 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h738
theorem fact449 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h739 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact450 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact451 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact450 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact452 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact453 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact454 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic6 _ _ fact452 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact455 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact456 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact457 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact458 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact459 : ¬(SeqCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact444 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact460 : T2Space TopologyByExample.CountableBouquet :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact461 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact431 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-abelian-fundamental-group» (X := (TopologyByExample.CountableBouquet)))
theorem fact462 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact463 : ¬(TotallySeparatedSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact462 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact464 : T25Space TopologyByExample.CountableBouquet :=
  propLogic6 _ _ fact447 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact465 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic13 _ _ _ fact435 fact443 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact466 : ¬(ZeroDimensionalSpace TopologyByExample.CountableBouquet) :=
  propLogic108 _ _ _ _ fact453 fact458 fact457 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact467 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact468 : ¬(Finite ℕ) :=
  have h773 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h773
  (by
    let X := ℕ
    let h_infinite := h773
    exact (Infinite.not_finite))
theorem fact469 : ¬(CompactSpace ℕ) :=
  propLogic19 _ _ _ fact467 fact468 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition470 : Nonempty ℕ := by
  have h776 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h776
  have h775 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h776
    exact (inferInstance))
  exact h775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition471 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h779 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h779
  have h778 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h779
    exact (inferInstance))
  exact h778
theorem fact472 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h777 : Nonempty ℕ := condition470
  have _h780 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic48 _ _ _ fact469 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact473 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact474 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact475 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact474 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact476 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h788 : Nonempty ℕ := condition470
  propLogic62 _ _ _ fact467 fact475 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact477 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact478 : CompletelyRegularSpace ℕ :=
  propLogic6 _ _ fact477 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact479 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact480 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact479 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact481 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact478 fact480 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact482 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact468 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact483 : ¬(PreconnectedSpace ℕ) :=
  propLogic19 _ _ _ fact467 fact482 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact484 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h803 : Nonempty ℕ := condition470
  have _h804 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic48 _ _ _ fact483 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact485 : Countable ℕ :=
  have h810 : Countable ℕ := inferInstance
  let : Countable ℕ := h810
  (by
    let X := ℕ
    let h_countable := h810
    exact (inferInstance))
theorem fact486 : LindelofSpace ℕ :=
  propLogic6 _ _ fact485 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact487 : ¬(CountablyCompactSpace ℕ) :=
  propLogic10 _ _ _ fact486 fact469 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact488 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h813 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic35 _ _ fact487 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact489 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact474 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact490 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h818 : Nonempty ℕ := condition470
  propLogic62 _ _ _ fact467 fact489 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact491 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact492 : SecondCountableTopology ℕ :=
  propLogic6 _ _ fact491 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact493 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact494 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact495 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact496 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact493 fact495 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact497 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact498 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic138 _ _ _ _ _ fact486 fact497 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact499 : LocallyConnectedSpace ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact500 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact501 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact500 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact502 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact501 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact503 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact499 fact502 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact504 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact505 : LocallyPathConnectedSpace ℕ :=
  propLogic6 _ _ fact504 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact506 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact505 fact501 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact507 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact508 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h852 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h852
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h852
    exact (not_subsingleton X))
theorem fact509 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact507 fact508 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact510 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic2 _ _ fact509 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact511 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h855 : Nonempty ℕ := condition470
  have _h856 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic53 _ _ _ fact510 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact512 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact513 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact512 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact514 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h863 : Nonempty ℕ := condition470
  propLogic63 _ _ _ fact467 fact513 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact515 : TopologyByExample.PSpace ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact516 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic9 _ _ _ fact502 fact479 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact517 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact516 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact518 : TopologyByExample.PSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact515 fact517 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact519 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact483 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact520 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h876 : Nonempty ℕ := condition470
  have _h877 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic48 _ _ _ fact519 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact521 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h880 : Nonempty ℕ := condition470
  propLogic63 _ _ _ fact467 fact474 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact522 : RegularSpace ℕ :=
  propLogic6 _ _ fact478 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact523 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact480 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact524 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact522 fact523 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact525 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact492 fact494 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact526 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic6 _ _ fact485 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact527 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact494 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact528 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact526 fact527 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact529 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic4 _ _ fact488 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact530 : SigmaCompactSpace ℕ :=
  propLogic6 _ _ fact485 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact531 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact497 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact532 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact530 fact531 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact533 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact534 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact494 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact535 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact533 fact534 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact536 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact473 fact508 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact537 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h913 : Nonempty ℕ := condition470
  have _h914 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic53 _ _ _ fact536 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact538 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact539 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h919 : Nonempty ℕ := condition470
  have _h920 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic53 _ _ _ fact538 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact540 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h923 : Nonempty ℕ := condition470
  have _h924 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic53 _ _ _ fact509 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact541 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact542 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ _ fact473 fact508 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact543 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact541 fact542 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact544 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h933 : Nonempty ℕ := condition470
  have _h934 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic53 _ _ _ fact543 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact545 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact509 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact546 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h939 : Nonempty ℕ := condition470
  have _h940 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic53 _ _ _ fact545 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact547 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact509 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact548 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h945 : Nonempty ℕ := condition470
  have _h946 : Nonempty (WithTopology (ℝ) ⊤) := condition471
  propLogic53 _ _ _ fact547 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact549 : WeaklyLocallyCompactSpace ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact550 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact497 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact551 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact549 fact550 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact552 : ZeroDimensionalSpace ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact553 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic49 _ _ _ fact552 fact479 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact554 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h960 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h959 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic6 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact467 h960
    exact h959
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact555 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h961 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h958 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact554 h961
    exact h958
theorem fact556 : TopologyByExample.FullyT4Space ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact557 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact558 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact559 : T2Space ℕ :=
  propLogic6 _ _ fact558 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact560 : T1Space ℕ :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact561 : TopologyByExample.HasClosedPoint ℕ :=
  have _h973 : Nonempty ℕ := condition470
  propLogic0 _ _ fact560 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
theorem fact562 : NormalSpace ℕ :=
  propLogic6 _ _ fact556 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact563 : ParacompactSpace ℕ :=
  propLogic6 _ _ fact558 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact564 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact565 : ¬(SeqCompactSpace ℕ) :=
  propLogic20 _ _ _ fact558 fact469 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact566 : T0Space ℕ :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact567 : TotallySeparatedSpace ℕ :=
  propLogic8 _ _ _ fact552 fact566 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact568 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact567 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact569 : T25Space ℕ :=
  propLogic15 _ _ _ fact566 fact522 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact570 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact571 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact572 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h994 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h994
  have h995 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h994
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h995
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h994
    let h_infinite := h995
    exact (Infinite.not_finite))
theorem fact573 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact571 fact572 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact574 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact570 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact575 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact572 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact576 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact571 fact575 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact577 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1004 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1004
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1004
    exact (not_countable))
theorem fact578 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic18 _ _ _ fact571 fact577 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact579 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic10 _ _ _ fact571 fact577 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact580 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact571 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact581 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact580 fact573 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact582 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact571 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact583 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact582 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact584 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact579 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact585 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact586 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact571 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact587 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact571 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact588 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact586 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact589 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact582 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact590 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact576 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact591 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact574 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact592 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact571 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact593 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact592 fact577 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact594 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact578 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact595 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact582 fact573 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact596 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact585 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact597 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact592 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact598 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact582 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact599 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact600 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact571 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact601 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic8 _ _ _ fact600 fact597 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact602 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact601 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact603 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact584 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact604 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic15 _ _ _ fact597 fact591 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact605 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact571 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact606 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact607 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1062 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1061 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact606 h1062
    exact h1061
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact608 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1065 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h1064 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic6 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact606 h1065
    exact h1064
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact609 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1066 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h1063 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic0 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact608 h1066
    exact h1063
theorem fact610 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact611 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact610 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact612 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic14 _ _ _ fact607 fact611 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact613 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact614 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact615 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact614 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact616 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact607 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact617 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact618 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact614 fact617 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact619 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ fact618 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact620 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact621 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact620 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact622 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact623 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1084 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1083 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic125 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact607 fact608 fact620 h1084
    exact h1083
theorem fact624 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact622 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact625 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact610 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact626 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic18 _ _ _ fact625 fact619 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact627 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact625 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact628 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact627 fact619 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact629 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic14 _ _ _ fact607 fact611 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact630 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact631 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic139 _ _ _ _ _ fact623 fact615 fact629 fact630 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact632 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact607 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact633 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ _ fact611 fact632 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact634 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact621 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact635 : SeqCompactSpace TopologyByExample.DoubleArrow :=
  propLogic15 _ _ _ fact634 fact616 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact636 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact607 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact637 : T0Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact630 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact638 : T25Space TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact610 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact639 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic69 _ _ _ _ fact611 fact625 fact632 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact640 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact641 : Finite Bool :=
  have h1121 : Finite Bool := inferInstance
  let : Finite Bool := h1121
  (by
    let X := Bool
    let h_finite := h1121
    exact (inferInstance))
theorem fact642 : CompactSpace Bool :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact643 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact640 fact642 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact644 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact645 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact644 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact646 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact647 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact648 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic42 _ _ _ fact645 fact647 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact649 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact648 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition650 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1134 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition651 : Nonempty Bool := by
  have h1137 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1137
  have h1136 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1137
    exact (inferInstance))
  exact h1136
theorem fact652 : ¬(PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1135 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition650
  have _h1138 : Nonempty Bool := condition651
  propLogic21 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact653 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact640 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact654 : CountablyCompactSpace Bool :=
  propLogic6 _ _ fact642 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact655 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact653 fact654 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact656 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact657 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact656 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact658 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact659 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact658 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact660 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact661 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact657 fact660 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact662 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact663 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact662 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact664 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1159 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition650
  propLogic14 _ _ _ fact640 fact663 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact665 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic140 _ _ _ fact664 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact666 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact640 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact667 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact666 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact668 : LindelofSpace Bool :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact669 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact667 fact668 («conditional_rule.sum-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact670 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact656 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact671 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact670 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact672 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact673 : LocallyConnectedSpace Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact674 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact671 fact673 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact675 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact676 : LocallyPathConnectedSpace Bool :=
  propLogic6 _ _ fact675 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact677 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact670 fact676 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact678 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1190 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1190
  have h1191 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1190
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1191
  have h1192 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1190
    let h_nontrivial := h1191
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1192
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1190
    let h_nontrivial := h1191
    let h_nonempty := h1192
    exact (inferInstance))
theorem fact679 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact678 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact680 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1195 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1195
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1195
    exact (not_countable))
theorem fact681 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic113 _ _ _ _ _ fact640 fact679 fact657 fact680 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact682 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact681 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact683 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact682 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact684 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact644 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact685 : TopologyByExample.FullyT4Space Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact686 : NormalSpace Bool :=
  propLogic6 _ _ fact685 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact687 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact684 fact686 («conditional_rule.sum-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact688 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1208 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition650
  have _h1209 : Nonempty Bool := condition651
  propLogic21 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact689 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact644 fact647 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact690 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact691 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact690 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact692 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact640 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact693 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ _ fact692 fact648 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact694 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact693 («conditional_rule.sum-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact695 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact679 fact680 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact696 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact695 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact697 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic12 _ _ _ fact678 fact680 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact698 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact699 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact698 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact700 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact640 fact644 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact701 : TopologyByExample.ScatteredSpace Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact702 : SeqCompactSpace Bool :=
  propLogic47 _ _ _ fact642 fact701 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact703 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact700 fact702 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact704 : SigmaCompactSpace Bool :=
  propLogic6 _ _ fact642 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact705 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact666 fact704 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact706 : T0Space Bool :=
  propLogic6 _ _ fact701 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact707 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact663 fact706 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact708 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic55 _ _ fact678 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact709 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact656 fact708 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact710 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact711 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact681 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact712 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact709 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact713 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact712 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact714 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact715 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact714 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact716 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact717 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact716 («conditional_rule.sum-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact718 : WeaklyLocallyCompactSpace Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact719 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic115 _ _ _ fact692 fact718 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact720 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact648 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact721 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic66 _ _ _ fact720 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact722 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact723 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic2 _ _ fact722 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact724 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact725 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic2 _ _ fact724 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact726 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact727 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact726 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact728 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact729 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact730 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact731 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic2 _ _ fact730 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact732 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact733 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact729 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact734 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact730 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact735 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic11 _ _ _ fact726 fact734 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact736 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact735 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact737 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic6 _ _ fact727 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact738 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact728 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact739 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic2 _ _ fact738 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact740 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact733 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact741 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact742 : T0Space TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact741 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact743 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic8 _ _ _ fact726 fact742 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact744 : T2Space TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact743 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact745 : T25Space TopologyByExample.Ellentuck :=
  propLogic6 _ _ fact743 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact746 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact747 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact748 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact749 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic2 _ _ fact748 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact750 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact751 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic109 _ _ _ fact750 fact747 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact752 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic2 _ _ fact751 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact753 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact754 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic2 _ _ fact753 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact755 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic2 _ _ fact754 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact756 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact757 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic0 _ _ fact756 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact758 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic55 _ _ fact747 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact759 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact760 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic2 _ _ fact759 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact761 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact762 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact761 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact763 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact764 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition765 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h1328 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h1328
theorem fact766 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1329 : Nonempty TopologyByExample.EverywhereDoubledLine := condition765
  propLogic0 _ _ fact764 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact767 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact768 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic18 _ _ _ fact767 fact746 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact769 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact758 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact770 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact771 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic6 _ _ fact767 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact772 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic0 _ _ fact771 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact773 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic13 _ _ _ fact756 fact746 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact774 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic2 _ _ fact773 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact775 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact762 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact776 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact769 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact777 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact778 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact769 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact779 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact780 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic0 _ _ fact764 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact781 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic12 _ _ _ fact757 fact779 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact782 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact773 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact783 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact773 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact784 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic6 _ _ fact770 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact785 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic12 _ _ _ fact757 fact768 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact786 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact787 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact788 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact789 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic12 _ _ _ fact787 fact788 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact790 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic2 _ _ fact789 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact791 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic6 _ _ fact786 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact792 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact793 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact792 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact794 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic2 _ _ fact793 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact795 : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
theorem fact796 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic12 _ _ _ fact786 fact788 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact797 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact798 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic2 _ _ fact797 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact799 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact800 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic0 _ _ fact799 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact801 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact802 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic2 _ _ fact801 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact803 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic2 _ _ fact802 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact804 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact805 : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
theorem fact806 : ¬(LocallyPathConnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact805 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact807 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic2 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact808 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic6 _ _ fact791 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact809 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact795 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact810 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic2 _ _ fact792 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact811 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic6 _ _ fact786 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact812 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic41 _ _ _ fact811 fact789 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact813 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact796 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact814 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic6 _ _ fact811 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact815 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact792 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact816 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact815 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact817 : ¬(TotallyDisconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact815 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact818 : ¬(TotallySeparatedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact816 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact819 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact816 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact820 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic12 _ _ _ fact804 fact789 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact821 : ¬(ZeroDimensionalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact822 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact823 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact824 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact823 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact825 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact826 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact825 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact827 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic13 _ _ _ fact824 fact826 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact828 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ _ fact822 fact827 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact829 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact830 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic42 _ _ _ fact822 fact826 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact831 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact832 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic19 _ _ _ fact822 fact831 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact833 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact834 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact833 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition835 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1434 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1434
theorem fact836 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1435 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition835
  propLogic0 _ _ fact834 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact837 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic42 _ _ _ fact823 fact828 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact838 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact839 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact832 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact840 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact839 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact841 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact842 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact829 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact843 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic141 _ _ _ _ fact823 fact833 fact840 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact844 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact834 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact845 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ _ fact841 fact831 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact846 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact847 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact832 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact848 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic20 _ _ _ fact823 fact830 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact849 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact838 fact825 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact850 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact851 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact852 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic62 _ _ _ fact850 fact851 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact853 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic22 _ _ fact105 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact854 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic62 _ _ _ fact850 fact853 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact855 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1471 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic21 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact856 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic61 _ _ _ fact850 fact855 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact857 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact858 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic62 _ _ _ fact850 fact857 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact859 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic22 _ _ fact120 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact860 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic62 _ _ _ fact850 fact859 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact861 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact862 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact861 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact863 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic22 _ _ fact129 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact864 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact863 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact865 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic24 _ _ fact130 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact866 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic64 _ _ _ fact850 fact865 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact867 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1497 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic21 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact868 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic64 _ _ _ fact850 fact867 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact869 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic2 _ _ fact868 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact870 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact871 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact870 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact872 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1507 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic21 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact873 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic64 _ _ _ fact850 fact872 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact874 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic22 _ _ fact114 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact875 : SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact874 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact876 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic22 _ _ fact134 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact877 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact876 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact878 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact879 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact878 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact880 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact881 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact880 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact882 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic60 _ _ fact850 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact883 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact882 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact884 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic23 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact885 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic63 _ _ _ fact850 fact884 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact886 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic18 _ _ _ fact885 fact868 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact887 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic60 _ _ fact850 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact888 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic2 _ _ fact887 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact889 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact886 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact890 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact886 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact891 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic60 _ _ fact850 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact892 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact893 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic22 _ _ fact436 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact894 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic62 _ _ _ fact892 fact893 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact895 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1554 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact896 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic61 _ _ _ fact892 fact895 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact897 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact898 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic62 _ _ _ fact892 fact897 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact899 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact443 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact900 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic61 _ _ _ fact892 fact899 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact901 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact902 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact892 fact901 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact903 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic22 _ _ fact453 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact904 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact892 fact903 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact905 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic22 _ _ fact454 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact906 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact892 fact905 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact907 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1580 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact908 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic64 _ _ _ fact892 fact907 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact909 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic2 _ _ fact908 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact910 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact911 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact892 fact910 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact912 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1590 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact913 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic64 _ _ _ fact892 fact912 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact914 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact457 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact915 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic64 _ _ _ fact892 fact914 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact916 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic22 _ _ fact458 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact917 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact892 fact916 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact918 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact919 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact892 fact918 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact920 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic60 _ _ fact892 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact921 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact920 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact922 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact923 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic63 _ _ _ fact892 fact922 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact924 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ _ fact923 fact908 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact925 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic60 _ _ fact892 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact926 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic2 _ _ fact925 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact927 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact924 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact928 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact924 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact929 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic60 _ _ fact892 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact930 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic23 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact931 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact932 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact933 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic8 _ _ _ fact931 fact932 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact934 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact933 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact935 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact105 fact934 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact936 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact935 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact937 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic62 _ _ _ fact930 fact936 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition938 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h1640 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1640
  have h1639 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h1639
theorem fact939 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1641 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition938
  propLogic21 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact940 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic61 _ _ _ fact930 fact939 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact941 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact942 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact120 fact941 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact943 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact942 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact944 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic62 _ _ _ fact930 fact943 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact945 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic23 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact946 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic63 _ _ _ fact930 fact945 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact947 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact948 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact947 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact949 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact950 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact129 fact949 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact951 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact950 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact952 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic63 _ _ _ fact930 fact951 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact953 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic72 _ _ _ fact130 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact954 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic24 _ _ fact953 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact955 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic64 _ _ _ fact930 fact954 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact956 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1673 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition938
  propLogic21 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact957 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic64 _ _ _ fact930 fact956 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact958 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic2 _ _ fact957 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact959 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic23 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact960 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic63 _ _ _ fact930 fact959 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact961 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1683 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition938
  propLogic21 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact962 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic64 _ _ _ fact930 fact961 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact963 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact964 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic73 _ _ _ fact963 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact965 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic24 _ _ fact964 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact966 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic64 _ _ _ fact930 fact965 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact967 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact968 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact134 fact967 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact969 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact968 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact970 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic63 _ _ _ fact930 fact969 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact971 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic23 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact972 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic63 _ _ _ fact930 fact971 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact973 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic60 _ _ fact930 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact974 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact973 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact975 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic23 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact976 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic63 _ _ _ fact930 fact975 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact977 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic18 _ _ _ fact976 fact957 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact978 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact979 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact980 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact979 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition981 : Nonempty TopologyByExample.Helly.Space := by
  have h1719 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1719
theorem fact982 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1720 : Nonempty TopologyByExample.Helly.Space := condition981
  propLogic0 _ _ fact980 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact983 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic142 _ _ _ fact982 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact984 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact985 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact986 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ fact985 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact987 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact986 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact988 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact983 fact987 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact989 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact990 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact989 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact991 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact983 fact990 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact992 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact993 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact994 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic3 _ _ _ fact992 fact993 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact995 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact996 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ fact995 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact997 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact996 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact998 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact983 fact997 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact999 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1000 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact999 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1001 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1002 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1003 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1000 fact1002 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1004 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact983 fact1003 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1005 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic6 _ _ fact1004 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1006 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1007 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1008 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1006 fact1007 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1009 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact983 fact1008 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1010 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact984 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1011 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact983 fact1010 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1012 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1013 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact1012 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1014 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact1013 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1015 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1016 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1015 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1017 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1014 fact1016 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1018 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact983 fact1017 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1019 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1013 fact1015 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1020 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact983 fact1019 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1021 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact995 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1022 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact983 fact1021 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1023 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic2 _ _ fact1022 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1024 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic14 _ _ _ fact999 fact979 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1025 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1026 : NormalSpace TopologyByExample.LeftRay :=
  propLogic6 _ _ fact1025 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1027 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1024 fact1026 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1028 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact983 fact1027 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1029 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact989 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1030 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1029 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1031 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact983 fact1030 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1032 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1033 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact1032 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1034 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1033 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1035 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact983 fact1034 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1036 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1037 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1038 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1036 fact1037 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1039 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact983 fact1038 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1040 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact1006 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1041 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact1040 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1042 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic15 _ _ _ fact1041 fact1000 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1043 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1042 fact1001 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1044 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact983 fact1043 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1045 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact985 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1046 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ _ fact983 fact1045 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1047 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic60 _ _ fact983 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1048 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1047 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1049 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact999 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1050 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1051 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1049 fact1050 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1052 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic59 _ _ _ fact983 fact1051 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1053 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic18 _ _ _ fact1052 fact1022 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1054 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1053 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1055 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact1056 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact1057 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact1058 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact1059 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic15 _ _ _ fact1057 fact1058 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact1060 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact1061 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact1062 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1061 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1063 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1062 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1064 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic4 _ _ fact1063 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1065 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic100 _ _ _ _ _ fact1056 fact1059 fact1060 fact1064 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact1066 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1065 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact1067 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact1068 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1067 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact1069 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1057 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact1070 : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact1057 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrregularLattice)))
theorem fact1071 : T0Space TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact1058 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact1072 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1056 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact1073 : T25Space TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact1055 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact1074 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic20 _ _ _ fact1056 fact1062 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1075 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact1076 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1075 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1077 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic6 _ _ fact1002 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1078 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact1079 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1078 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1080 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1081 : Nonempty TopologyByExample.LeftRay := by
  have h1872 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h1872
theorem fact1082 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay) :=
  have _h1873 : Nonempty TopologyByExample.LeftRay := condition1081
  propLogic27 _ _ fact1050 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1083 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic68 _ _ _ fact1080 fact1082 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact1084 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact993 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1085 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1086 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ fact994 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1087 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1088 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic6 _ _ fact1078 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1089 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact993 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1090 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1084 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1091 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic47 _ _ _ fact1026 fact1088 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1092 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1084 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1093 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic108 _ _ _ _ fact1016 fact1037 fact1087 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (TopologyByExample.LeftRay)))
theorem fact1094 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1095 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1096 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1897 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h1896 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1095 h1897
    exact h1896
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1097 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1901 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h1900 : T2Space TopologyByExample.LongLine := propLogic6 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1095 h1901
    exact h1900
theorem fact1098 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1099 : RegularSpace TopologyByExample.LongLine :=
  propLogic9 _ _ _ fact1097 fact1098 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1100 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic9 _ _ _ fact1099 fact1098 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1101 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1102 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1101 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1103 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1104 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1105 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1104 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1106 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact1105 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1107 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1108 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic2 _ _ fact1107 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1109 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact1108 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact1110 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1111 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1097 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1112 : Nonempty TopologyByExample.LongLine := by
  have h1917 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h1917
theorem fact1113 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h1918 : Nonempty TopologyByExample.LongLine := condition1112
  propLogic0 _ _ fact1111 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1114 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact1107 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1115 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic13 _ _ _ fact1105 fact1094 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1116 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1117 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact1116 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1118 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1117 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1119 : NormalSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact1096 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1120 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1103 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1121 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact1120 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact1122 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1115 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1123 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1111 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1124 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact1102 fact1109 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact1125 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1124 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact1126 : T25Space TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1123 fact1099 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1127 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact1102 fact1114 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact1128 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1949 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1949
  have h1950 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1949
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1950
  have h1951 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1951
  have h1952 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1952
  have h1953 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1949
    let h_nonempty := h1950
    let h_no_bot := h1951
    let h_countable := h1952
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1949
    let h_nonempty := h1950
    let h_no_bot := h1951
    let h_countable := h1952
    let h_countable_coinitial := h1953
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1129 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact1128 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1130 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h1956 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1956
  have h1957 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1956
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1957
  have h1955 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1956
    let h_nonempty := h1957
    exact (inferInstance))
  exact h1955
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1131 : Nonempty (WithTopology Bool ⊤) := by
  have h1960 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1960
  have h1959 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1960
    exact (inferInstance))
  exact h1959
theorem fact1132 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1958 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h1961 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic110 _ _ _ fact1129 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1133 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1134 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1135 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1134 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1136 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1968 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic57 _ _ _ fact1133 fact1135 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1137 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact1134 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1138 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1139 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1978 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1978
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1978
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1140 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ _ fact1138 fact1139 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1141 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ _ fact1137 fact1140 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1142 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1143 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1982 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h1983 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic110 _ _ _ fact1142 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1144 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact1145 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1986 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic50 _ _ fact1128 («conditional_rule.product-countably-compact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1146 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h1990 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1990
  have h1991 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h1990
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h1990
    let h_countable_cofinal_below := h1991
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1147 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1148 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1149 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact1146 fact1148 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1150 : LindelofSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ fact1144 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1151 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact1134 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1152 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1151 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1153 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact1133 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1154 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1153 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1155 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact1152 fact1154 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1156 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact1151 fact1153 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1157 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact1133 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1158 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact1159 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h2017 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2017
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2017
    exact (not_subsingleton X))
theorem fact1160 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact1158 fact1159 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1161 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact1157 fact1160 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1162 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact1161 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1163 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2021 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2022 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1162 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1164 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact1135 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1165 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h2027 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic59 _ _ _ fact1133 fact1164 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1166 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2033 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2033
  have h2034 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2033
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2034
  have h2035 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2035
  have h2036 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2036
  have h2037 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2033
    let h_nonempty := h2034
    let h_no_bot := h2035
    let h_countable := h2036
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2033
    let h_nonempty := h2034
    let h_no_bot := h2035
    let h_countable := h2036
    let h_countable_coinitial := h2037
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1167 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1166 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1168 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1167 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1169 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2040 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic50 _ _ fact1168 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1170 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2043 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2044 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic110 _ _ _ fact1141 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1171 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2049 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2049
  (by
    let X := ℕᵒᵈ
    let h_countable := h2049
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1172 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic47 _ _ _ fact1171 fact1146 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1173 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact1172 fact1147 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1174 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ fact1144 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1175 : ¬(SeqCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1145 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1176 : SigmaCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ fact1144 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1177 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact1133 fact1159 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1178 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2061 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2062 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1177 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1179 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1177 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1180 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2067 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2068 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1179 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1181 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2071 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2072 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1161 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1182 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1133 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact1183 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic3 _ _ _ fact1133 fact1159 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1184 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact1182 fact1183 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1185 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2081 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2082 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1184 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1186 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1161 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1187 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2087 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2088 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1186 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1188 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact1134 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1189 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact1133 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1190 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact1188 fact1189 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1191 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1161 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1192 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2099 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2100 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1191 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1193 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1194 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1195 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact1194 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1196 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact1193 fact1195 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1197 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ _ fact1152 fact1168 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1198 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2111 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1130
  have _h2112 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic110 _ _ _ fact1197 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1199 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1200 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact1201 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact1200 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact1202 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1203 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact1202 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact1204 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1205 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1206 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact1205 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1207 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h2130 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2131 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2130
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2131
  (by
    let X := ℝ
    let h_continuum := h2130
    let h_uncountable := h2131
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1208 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic12 _ _ _ fact1206 fact1207 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1209 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic103 _ _ _ _ _ fact1201 fact1203 fact1204 fact1208 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact1210 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact1209 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact1211 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic24 _ _ fact1210 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1212 : Nonempty (CofiniteTopology ℝ) := by
  have h2138 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2139 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2138
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2139
  have h2140 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2138
    let h_uncountable := h2139
    exact (inferInstance))
  let : Infinite ℝ := h2140
  have h2137 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2138
    let h_uncountable := h2139
    let h_infinite := h2140
    exact (inferInstance))
  exact h2137
theorem fact1213 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2141 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1214 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1215 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1216 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h2149 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2150 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2149
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2150
  have h2151 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2149
    let h_uncountable := h2150
    exact (inferInstance))
  let : Infinite ℝ := h2151
  (by
    let X := ℝ
    let h_continuum := h2149
    let h_uncountable := h2150
    let h_infinite := h2151
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1217 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic106 _ _ fact1216 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1218 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic24 _ _ fact1207 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1219 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1220 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1221 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1222 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic22 _ _ fact1221 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1223 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h2165 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h2165
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact1224 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact1223 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1225 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic22 _ _ fact1224 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1226 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2169 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1227 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1228 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1229 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2176 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1230 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2179 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1231 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact1207 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1232 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic24 _ _ fact1231 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1233 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic22 _ _ fact1202 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1234 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1235 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1236 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact1204 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1237 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic22 _ _ fact1236 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1238 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2196 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1239 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2199 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1240 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2202 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1241 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2205 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1242 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2208 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1243 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1244 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2213 : Nonempty (CofiniteTopology ℝ) := condition1212
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1245 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1246 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1247 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2220 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1248 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1249 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic23 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1250 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic22 _ _ fact446 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1251 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2229 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CountableBouquet)))
theorem fact1252 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2232 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact1253 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2235 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1254 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2238 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CountableBouquet)))
theorem fact1255 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2241 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact1256 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2244 : Nonempty TopologyByExample.CountableBouquet := condition448
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CountableBouquet)))
theorem fact1257 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h2252 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2252
  (by
    let X := ℝ
    let h_uncountable := h2252
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact1258 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ fact1257 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1259 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1260 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h2258 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2258
  have h2257 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2258
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h2257
theorem fact1261 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h2259 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1260
  propLogic0 _ _ fact1259 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1262 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact1259 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1263 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact1264 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact1263 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1265 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic39 _ _ _ _ fact1261 fact1262 fact1264 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1266 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ _ fact1258 fact1265 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1267 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact1266 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1268 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2268 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic50 _ _ fact1267 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1269 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ _ fact1268 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1270 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have h2273 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1260
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2273
  have h2274 : Nonempty (WithTopology Bool ⊤) := condition1131
  let : Nonempty (WithTopology Bool ⊤) := h2274
  have h2272 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  exact h2272
theorem fact1271 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2275 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1272 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic23 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1273 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic23 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1274 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact1275 : TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ fact1274 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1276 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
theorem fact1277 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact1278 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1277 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1279 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic40 _ _ _ _ _ fact1259 fact1275 fact1276 fact1278 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1280 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2290 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic50 _ _ fact1279 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1281 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ _ fact1280 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1282 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic23 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1283 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ fact1257 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1284 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact1283 fact1154 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1285 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic22 _ _ fact1284 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1286 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic14 _ _ _ fact1274 fact1259 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1287 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ fact1286 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1288 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact1289 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1288 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1290 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ _ fact1287 fact1289 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1291 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2311 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1260
  have _h2312 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic110 _ _ _ fact1290 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1292 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ _ fact1291 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1293 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2316 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1294 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic23 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1295 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic23 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1296 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2323 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1297 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2326 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1298 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h2332 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2332
  (by
    let X := ℝ
    let h_uncountable := h2332
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact1299 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact1298 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1300 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2334 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic50 _ _ fact1299 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1301 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ _ fact1300 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1302 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2339 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic50 _ _ fact1298 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1303 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ _ fact1302 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1304 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic23 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1305 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2346 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1260
  have _h2347 : Nonempty (WithTopology Bool ⊤) := condition1131
  propLogic76 _ _ _ fact1177 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1306 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ _ fact1305 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1307 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2351 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1308 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2354 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1309 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2357 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1310 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2360 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1311 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2363 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1312 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic23 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1313 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2368 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1270
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1314 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1315 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1316 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1317 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1316 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1318 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ _ fact1315 fact1317 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1319 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1320 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1321 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1322 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1323 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1322 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1324 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1321 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1325 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ _ fact1323 fact1324 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1326 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact1325 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1327 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1328 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1327 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1329 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1328 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1330 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1331 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1330 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1332 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1314 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1333 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1315 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1334 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2395 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2395
theorem fact1335 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2396 : Nonempty TopologyByExample.PosetTwoZeros := condition1334
  propLogic14 _ _ _ fact1320 fact1333 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1336 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1319 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1337 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1322 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1338 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1327 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1339 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1314 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1340 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact1324 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1341 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1342 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact1341 fact1328 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1343 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1342 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1344 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact1322 fact1332 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1345 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1322 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1346 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact1320 fact1315 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1347 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1348 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic65 _ _ _ _ fact1322 fact1341 fact1324 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1349 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1336 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1350 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1349 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1351 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1352 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ _ fact1338 fact1324 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1353 : Nonempty TopologyByExample.FortissimoSierpinski := by
  have h2432 : Nonempty TopologyByExample.FortissimoSierpinski := inferInstance
  exact h2432
theorem fact1354 : ¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2431 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2433 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact790 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1355 : ¬(CompletelyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic127 _ _ _ _ _ _ _ _ _ fact810 fact83 fact78 fact75 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1356 : ¬(CompletelyRegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2438 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2439 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact794 («conditional_rule.product-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1357 : ¬(CountablyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2442 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  propLogic35 _ _ fact798 («conditional_rule.product-countably-compact-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1358 : ParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic130 _ _ _ fact65 fact799 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1359 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic0 _ _ fact1358 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1360 : ¬(FirstCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2449 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  propLogic35 _ _ fact803 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1361 : LindelofSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic128 _ _ _ _ _ fact65 fact804 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1362 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2454 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2455 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic48 _ _ _ fact74 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1363 : ¬(LocallyPathConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2458 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2459 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic48 _ _ _ fact87 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1364 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2462 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2463 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact807 («conditional_rule.product-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1365 : NormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic129 _ _ _ _ _ _ _ _ _ _ _ fact65 fact69 fact77 fact808 fact800 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1366 : ¬(PerfectlyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2468 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  propLogic35 _ _ fact810 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1367 : ¬(RegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2471 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2472 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact793 («conditional_rule.product-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1368 : ¬(SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2475 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  propLogic35 _ _ fact812 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1369 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2478 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  propLogic35 _ _ fact813 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1370 : ¬(SeqCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic4 _ _ fact1357 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1371 : ¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2483 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2484 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact789 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1372 : T0Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic49 _ _ _ fact96 fact814 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1373 : ¬(T1Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2489 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2490 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact815 («conditional_rule.product-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1374 : ¬(T2Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2493 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2494 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact816 («conditional_rule.product-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1375 : ¬(T25Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2497 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition84
  have _h2498 : Nonempty TopologyByExample.FortissimoSierpinski := condition1353
  propLogic53 _ _ _ fact819 («conditional_rule.product-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1376 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2502 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2502
theorem fact1377 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2501 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  have _h2503 : Nonempty TopologyByExample.RealsContinuumPower := condition1376
  propLogic72 _ _ _ fact102 («conditional_rule.product-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1378 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1379 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic2 _ _ fact1378 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1380 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2508 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic35 _ _ fact1379 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1381 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1382 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic9 _ _ _ fact112 fact1381 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1383 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1384 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1383 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1385 : PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic9 _ _ _ fact113 fact1384 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1386 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2517 : Nonempty TopologyByExample.RealsContinuumPower := condition1376
  propLogic35 _ _ fact116 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1387 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1388 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2520 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic35 _ _ fact1387 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1389 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic6 _ _ fact1381 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1390 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic42 _ _ _ fact1389 fact1378 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1391 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2527 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic35 _ _ fact1390 («conditional_rule.product-lindelof-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1392 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1393 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1392 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1394 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic9 _ _ _ fact129 fact1393 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1395 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2534 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  have _h2535 : Nonempty TopologyByExample.RealsContinuumPower := condition1376
  propLogic72 _ _ _ fact130 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1396 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2538 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic35 _ _ fact1378 («conditional_rule.product-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1397 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2541 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  have _h2542 : Nonempty TopologyByExample.RealsContinuumPower := condition1376
  propLogic72 _ _ _ fact132 («conditional_rule.product-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1398 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1379 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1399 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2547 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic35 _ _ fact1398 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1400 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic9 _ _ _ fact133 fact1389 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1401 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1387 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1402 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2554 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  propLogic35 _ _ fact1401 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1403 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1404 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic9 _ _ _ fact134 fact1403 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1405 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  propLogic4 _ _ fact1386 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))))
theorem fact1406 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2561 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  have _h2562 : Nonempty TopologyByExample.RealsContinuumPower := condition1376
  propLogic72 _ _ _ fact101 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1407 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2565 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition123
  have _h2566 : Nonempty TopologyByExample.RealsContinuumPower := condition1376
  propLogic72 _ _ _ fact141 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1408 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic143 _ _ fact358 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1409 : CompletelyRegularSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact345 fact345 («conditional_rule.sum-completely-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1410 : ¬(CountablyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic143 _ _ fact360 («conditional_rule.sum-countably-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1411 : FirstCountableTopology (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact368 fact368 («conditional_rule.sum-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1412 : LindelofSpace ℝ :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1413 : LindelofSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1412 fact1412 («conditional_rule.sum-lindelof» (X := (ℝ)) (Y := (ℝ)))
theorem fact1414 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact384 fact384 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact1415 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact391 fact391 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1416 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact404 fact404 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1417 : T0Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact407 fact407 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
theorem fact1418 : T1Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact373 fact373 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact1419 : T2Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact372 fact372 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
theorem fact1420 : T25Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact421 fact421 («conditional_rule.sum-urysohn» (X := (ℝ)) (Y := (ℝ)))
theorem fact1421 : WeaklyLocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact426 fact426 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1422 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1423 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1424 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1425 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic11 _ _ _ fact1423 fact1424 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1426 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic2 _ _ fact1425 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1427 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1423 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1428 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic6 _ _ fact1427 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1429 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1430 : R0Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1429 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1431 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic9 _ _ _ fact1428 fact1430 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1432 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1433 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1432 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1434 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic55 _ _ fact1422 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1435 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1423 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1436 : T0Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1429 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1437 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic14 _ _ _ fact1431 fact1436 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1438 : Nonempty TopologyByExample.RadialInterval := by
  have h2619 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h2619
theorem fact1439 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h2620 : Nonempty TopologyByExample.RadialInterval := condition1438
  propLogic0 _ _ fact1429 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1440 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1434 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1441 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1442 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic6 _ _ fact1441 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1443 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1442 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1444 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic6 _ _ fact1431 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1445 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1424 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1446 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic70 _ _ _ fact1422 fact1435 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1447 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1425 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1448 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1440 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1449 : T25Space TopologyByExample.RadialInterval :=
  propLogic6 _ _ fact1437 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1450 : T2Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1449 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1451 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic13 _ _ _ fact1423 fact1424 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1452 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1453 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1454 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic109 _ _ _ fact1453 fact1452 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1455 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1456 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact1457 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact1456 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact1458 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1459 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic69 _ _ _ _ fact1455 fact1457 fact1458 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact1460 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1454 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1461 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic11 _ _ _ fact1459 fact1460 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1462 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1461 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1463 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic109 _ _ _ fact1453 fact1452 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1464 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1465 : T0Space TopologyByExample.RationalSequence :=
  propLogic6 _ _ fact1464 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1466 : T1Space TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact1455 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact1467 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1468 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic2 _ _ fact1467 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1469 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1470 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic2 _ _ fact1469 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1471 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1472 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic2 _ _ fact1467 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1473 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1474 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1473 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1475 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2671 : Nonempty TopologyByExample.RealsContinuumPower := condition1376
  propLogic0 _ _ fact1474 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1476 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1471 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1477 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1387 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1478 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic18 _ _ _ fact1473 fact1378 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1479 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic18 _ _ _ fact1473 fact1476 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1480 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1474 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1481 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic12 _ _ _ fact1384 fact1472 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1482 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1481 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1483 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic15 _ _ _ fact1480 fact1389 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1484 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic12 _ _ _ fact1393 fact1478 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1485 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1486 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1487 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic11 _ _ _ fact1485 fact1486 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1488 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1489 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1490 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1485 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1491 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1490 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1492 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic9 _ _ _ fact1489 fact1491 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1493 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1494 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1495 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1496 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ fact1495 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1497 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1498 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic145 _ _ _ _ fact1497 fact1490 fact1496 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1499 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1490 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1500 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic14 _ _ _ fact1492 fact1499 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1501 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact1492 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1502 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic47 _ _ _ fact1497 fact1501 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1503 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ fact1488 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1504 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic11 _ _ _ fact1502 fact1503 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1505 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic14 _ _ _ fact1497 fact1490 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1506 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact1505 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1507 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact1500 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1508 : Finite Prop := inferInstance
theorem fact1509 : AlexandrovDiscrete Prop :=
  propLogic0 _ _ fact1508 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1510 : CompactSpace Prop :=
  propLogic0 _ _ fact1508 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1511 : CompletelyNormalSpace Prop := inferInstance
theorem fact1512 : T0Space Prop := inferInstance
theorem fact1513 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1514 : ¬(R0Space Prop) :=
  propLogic3 _ _ _ fact1512 fact1513 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1515 : ¬(RegularSpace Prop) :=
  propLogic4 _ _ fact1514 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1516 : ¬(CompletelyRegularSpace Prop) :=
  propLogic2 _ _ fact1515 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1517 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1518 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact1517 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1519 : CountablyCompactSpace Prop :=
  propLogic6 _ _ fact1510 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact1520 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic6 _ _ fact1519 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact1521 : SecondCountableTopology Prop :=
  propLogic6 _ _ fact1508 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1522 : FirstCountableTopology Prop :=
  propLogic0 _ _ fact1521 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1523 : LindelofSpace Prop :=
  propLogic0 _ _ fact1521 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact1524 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1525 : LocallyConnectedSpace Prop :=
  propLogic0 _ _ fact1524 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1526 : ¬(T2Space Prop) :=
  propLogic4 _ _ fact1513 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1527 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic2 _ _ fact1526 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1528 : NormalSpace Prop :=
  propLogic6 _ _ fact1511 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1529 : TopologyByExample.PSpace Prop :=
  propLogic6 _ _ fact1509 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact1530 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic2 _ _ fact1514 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1531 : TopologyByExample.ScatteredSpace Prop :=
  propLogic14 _ _ _ fact1508 fact1512 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact1532 : TopologicalSpace.SeparableSpace Prop :=
  propLogic6 _ _ fact1521 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact1533 : SeqCompactSpace Prop :=
  propLogic47 _ _ _ fact1510 fact1531 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Prop)))
theorem fact1534 : SigmaCompactSpace Prop :=
  propLogic6 _ _ fact1510 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact1535 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic4 _ _ fact1513 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1536 : ¬(TotallySeparatedSpace Prop) :=
  propLogic4 _ _ fact1526 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1537 : ¬(T25Space Prop) :=
  propLogic4 _ _ fact1526 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1538 : WeaklyLocallyCompactSpace Prop :=
  propLogic6 _ _ fact1510 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact1539 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic7 _ _ _ fact1512 fact1536 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1540 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic53 _ _ _ fact469 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1541 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1542 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h2779 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h2778 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact1541 h2779
    exact h2778
theorem fact1543 : CompletelyNormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1542 fact555 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1544 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact1545 : CompletelyRegularSpace Bool :=
  propLogic6 _ _ fact1544 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact1546 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic22 _ _ fact1545 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact1547 : CompletelyRegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1546 fact478 («conditional_rule.sum-completely-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1548 : Nonempty (ℕ → Bool) := by
  have h2788 : Nonempty (ℕ → Bool) := inferInstance
  exact h2788
theorem fact1549 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2789 : Nonempty (ℕ → Bool) := condition1548
  have _h2790 : Nonempty ℕ := condition470
  propLogic21 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1550 : ¬(CountablyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic53 _ _ _ fact487 («conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1551 : FirstCountableTopology (ℕ → Bool) :=
  propLogic22 _ _ fact660 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1552 : FirstCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1551 fact493 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1553 : TopologyByExample.HasClosedPoint Bool :=
  have _h2801 : Nonempty Bool := condition651
  propLogic14 _ _ _ fact642 fact706 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact1554 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic36 _ _ fact1553 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact1555 : TopologyByExample.HasClosedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic146 _ _ _ fact1554 («conditional_rule.sum-has-closed-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1556 : SecondCountableTopology (ℕ → Bool) :=
  propLogic22 _ _ fact659 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact1557 : LindelofSpace (ℕ → Bool) :=
  propLogic0 _ _ fact1556 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact1558 : LindelofSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1557 fact486 («conditional_rule.sum-lindelof» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1559 : ¬(Subsingleton Bool) :=
  have h2815 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2815
  (by
    let X := Bool
    let h_nontrivial := h2815
    exact (not_subsingleton X))
theorem fact1560 : ¬(PreconnectedSpace Bool) :=
  propLogic19 _ _ _ fact672 fact1559 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1561 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic51 _ _ _ fact1560 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1562 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact1561 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1563 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact1560 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1564 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic52 _ _ _ fact1563 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1565 : ¬(LocallyPathConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact1564 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1566 : NormalSpace (ℕ → Bool) :=
  propLogic6 _ _ fact1542 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact1567 : NormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1566 fact562 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1568 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1569 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact1568 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact1570 : ParacompactSpace (ℕ → Bool) :=
  propLogic6 _ _ fact1569 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact1571 : ParacompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1570 fact563 («conditional_rule.sum-paracompact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1572 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2838 : Nonempty (ℕ → Bool) := condition1548
  have _h2839 : Nonempty ℕ := condition470
  propLogic21 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1573 : RegularSpace Bool :=
  propLogic6 _ _ fact1545 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact1574 : RegularSpace (ℕ → Bool) :=
  propLogic22 _ _ fact1573 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact1575 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1574 fact522 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1576 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1556 fact492 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1577 : TopologicalSpace.SeparableSpace Bool :=
  propLogic6 _ _ fact659 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact1578 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic22 _ _ fact1577 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact1579 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1578 fact526 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1580 : ¬(SeqCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic53 _ _ _ fact565 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1581 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic147 _ _ fact642 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact1582 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1581 fact530 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1583 : T0Space (ℕ → Bool) :=
  propLogic22 _ _ fact706 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1584 : T0Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1583 fact566 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1585 : T2Space Bool :=
  propLogic6 _ _ fact1568 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1586 : T1Space Bool :=
  propLogic0 _ _ fact1585 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact1587 : T1Space (ℕ → Bool) :=
  propLogic22 _ _ fact1586 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1588 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1587 fact560 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1589 : T2Space (ℕ → Bool) :=
  propLogic22 _ _ fact1585 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1590 : T2Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1589 fact559 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1591 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1592 : TotallyDisconnectedSpace Bool :=
  propLogic122 _ _ _ _ fact642 fact658 fact1591 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1593 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic22 _ _ fact1592 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1594 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1593 fact568 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1595 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1596 : TotallySeparatedSpace Bool :=
  propLogic123 _ _ _ fact1595 fact1560 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1597 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic22 _ _ fact1596 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact1598 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1597 fact567 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1599 : T25Space Bool :=
  propLogic6 _ _ fact1596 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1600 : T25Space (ℕ → Bool) :=
  propLogic22 _ _ fact1599 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1601 : T25Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1600 fact569 («conditional_rule.sum-urysohn» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1602 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic147 _ _ fact642 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact1603 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1602 fact549 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1604 : ZeroDimensionalSpace Bool :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact1605 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic22 _ _ fact1604 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact1606 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic81 _ _ _ fact1605 fact552 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1607 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact266 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1608 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h2916 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2916
  (by
    let X := ℕ
    let h_infinite := h2916
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1609 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact1608 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1610 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2920 : Countable ℕ := inferInstance
  let : Countable ℕ := h2920
  have h2921 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2921
  (by
    let X := ℕ
    let h_countable := h2920
    let h_infinite := h2921
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1611 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1610 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1612 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ _ fact1609 fact1611 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1613 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact1612 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1614 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1613 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1615 : Countable (CofiniteTopology ℕ) :=
  have h2929 : Countable ℕ := inferInstance
  let : Countable ℕ := h2929
  (by
    let X := ℕ
    let h_countable := h2929
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1616 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1617 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h2933 : Countable ℕ := inferInstance
  let : Countable ℕ := h2933
  (by
    let X := ℕ
    let h_countable := h2933
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1618 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1619 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2936 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2936
  (by
    let X := ℕ
    let h_infinite := h2936
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1620 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1621 : Nonempty (CofiniteTopology ℕ) := by
  have h2938 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2938
  have h2937 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2938
    exact (inferInstance))
  exact h2937
theorem fact1622 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2939 : Nonempty (CofiniteTopology ℕ) := condition1621
  propLogic82 _ _ _ _ _ _ fact1616 fact1617 fact1618 fact1619 fact1620 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1623 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1615 fact1622 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1624 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1623 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1625 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact1616 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1626 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1625 fact279 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1627 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact287 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1628 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact299 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1629 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1630 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1631 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact1630 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1632 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact1631 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1633 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1634 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact1633 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1635 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1634 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1636 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact1632 fact1635 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1637 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1629 fact1636 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1638 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2967 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2967
  (by
    let X := ℕ
    let h_infinite := h2967
    exact (inferInstance))
theorem fact1639 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ _ fact1638 fact1610 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1640 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1639 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1641 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2973 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2973
  (by
    let X := ℕ
    let h_infinite := h2973
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1642 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact1641 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1643 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1642 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1644 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1612 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1645 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1613 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1646 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1645 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1647 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1618 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1648 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1641 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1649 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1647 fact1648 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1650 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1649 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1651 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact313 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1652 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2994 : Nonempty TopologyByExample.ContinuumCube := condition265
  propLogic50 _ _ fact311 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1653 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact1652 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1654 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact316 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1655 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact319 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1656 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1647 fact323 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1657 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact291 fact283 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1658 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1618 fact1657 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1659 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1641 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1660 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1648 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1661 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1094 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1662 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1663 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic72 _ _ _ fact1662 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1664 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1665 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1666 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic14 _ _ _ fact1664 fact1665 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1667 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1666 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1668 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1667 fact1100 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1669 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact1664 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1670 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1669 fact1105 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1671 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact1669 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1672 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1671 fact1106 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1673 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1674 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1673 fact1110 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1675 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1115 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1676 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1677 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1676 fact1118 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1678 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1679 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic72 _ _ _ fact1678 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1680 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact1662 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1681 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact1680 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1682 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic72 _ _ _ fact1681 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1683 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic14 _ _ _ fact1664 fact1665 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1684 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1683 fact1119 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1685 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic72 _ _ _ fact1680 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1686 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact1664 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1687 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1665 fact1686 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1688 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1687 fact1099 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1689 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1690 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact1689 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1691 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic72 _ _ _ fact1690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1692 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic72 _ _ _ fact1689 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1693 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact1673 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1694 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact1693 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1695 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact1694 fact1669 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1696 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1695 fact1104 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1697 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1122 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1698 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1665 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1699 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1698 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1700 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1699 fact1123 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1701 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1698 fact1111 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1702 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1665 fact1097 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1703 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact1699 fact1687 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1704 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1703 fact1126 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1705 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact986 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1706 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact1613 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1707 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1706 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1708 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact996 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1709 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic23 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1710 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1002 fact1709 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1711 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic23 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1712 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1077 fact1711 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1713 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1617 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1714 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1713 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1715 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1007 fact1714 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1716 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact984 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1717 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1629 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1718 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1016 fact1717 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1719 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact1639 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1720 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1719 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1721 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact1085 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1722 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic23 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1723 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1026 fact1722 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1724 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact1086 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1725 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact995 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1726 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1727 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1728 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1727 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1729 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1037 fact1728 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1730 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic23 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1731 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1001 fact1730 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1732 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact985 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1733 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1647 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1734 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact992 fact1733 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1735 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact993 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1736 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact1084 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1737 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic72 _ _ _ fact1092 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1738 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic23 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1739 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1050 fact1738 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1740 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic8 _ _ _ fact1259 fact1274 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1741 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ _ fact1740 fact1278 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1742 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic50 _ _ fact1741 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1743 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic50 _ _ fact1267 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1744 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic23 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1745 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact1744 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1746 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact1747 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ _ fact1746 fact1741 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1748 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic24 _ _ fact1747 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1749 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic24 _ _ fact1279 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1750 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact1746 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1751 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ fact1283 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1752 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic50 _ _ fact1290 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1753 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic50 _ _ fact1266 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1754 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1267 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1755 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic24 _ _ fact1754 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1756 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic50 _ _ fact1299 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1757 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic24 _ _ fact1298 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1758 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact1298 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1759 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact1274 fact1758 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1760 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic24 _ _ fact1759 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1761 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact1259 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1762 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic84 _ _ fact1761 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1763 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic83 _ _ fact1741 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1764 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic23 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1765 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact1764 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact1766 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic22 _ _ fact620 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1767 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic23 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
theorem fact1768 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic22 _ _ fact624 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1769 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic50 _ _ fact626 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1770 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic50 _ _ fact628 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1771 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic50 _ _ fact617 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1772 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic22 _ _ fact614 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1773 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic22 _ _ fact636 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1774 : T0Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic84 _ _ fact637 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1775 : T1Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic84 _ _ fact630 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1776 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic84 _ _ fact607 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1777 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact218 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1778 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic50 _ _ fact1777 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1779 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1780 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact1779 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1781 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic50 _ _ fact1780 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1782 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1783 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ _ fact254 fact1782 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1784 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1783 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1785 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ fact1784 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1786 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1785 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1787 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic83 _ _ fact1786 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1788 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic23 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1789 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic0 _ _ fact1788 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))))
theorem fact1790 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact232 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1791 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1790 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1792 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact286 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1793 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1792 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1794 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1795 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1794 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1796 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact239 fact1795 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1797 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic22 _ _ fact1796 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1798 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact221 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1799 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic50 _ _ fact1798 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1800 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact222 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1801 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic50 _ _ fact1800 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1802 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1803 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic6 _ _ fact1802 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1804 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic14 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1805 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1803 fact1804 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1806 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1807 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact1806 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1808 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1809 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact1808 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1810 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1807 fact1809 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1811 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic85 _ _ _ fact1805 fact1810 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1812 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ fact1783 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1813 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1812 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1814 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1813 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1815 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact1784 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1816 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic50 _ _ fact1815 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1817 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact286 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact1818 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic73 _ _ _ fact1817 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1819 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic50 _ _ fact1818 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1820 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1821 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1822 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic71 _ _ _ fact1820 fact1821 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1823 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic22 _ _ fact1822 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1824 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact251 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1825 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1824 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1826 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic72 _ _ _ fact217 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1827 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1826 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1828 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic83 _ _ fact1777 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1829 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact986 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1830 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic50 _ _ fact1829 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1831 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1662 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1832 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic50 _ _ fact1831 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1833 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact996 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1834 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic83 _ _ fact1833 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1835 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1669 fact1002 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1836 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic22 _ _ fact1835 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1837 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1673 fact1007 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1838 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic22 _ _ fact1837 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1839 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact984 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1840 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1839 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1841 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1676 fact1016 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1842 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic6 _ _ fact1841 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1843 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1678 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1844 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic50 _ _ fact1843 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1845 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1681 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1846 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic50 _ _ fact1845 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1847 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1683 fact1026 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1848 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1671 fact1077 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1849 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic85 _ _ _ fact1847 fact1848 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1850 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1680 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1851 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1850 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1852 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact995 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1853 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic50 _ _ fact1852 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1854 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1855 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic50 _ _ fact1854 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1856 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1689 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1857 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1856 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1858 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1695 fact1001 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1859 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic22 _ _ fact1858 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1860 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact985 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1861 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1860 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1862 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1699 fact992 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1863 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic84 _ _ fact1862 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1864 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact993 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1865 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic83 _ _ fact1864 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1866 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact1084 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1867 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic50 _ _ fact1866 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1868 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact1092 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1869 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic83 _ _ fact1868 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1870 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic83 _ _ fact1829 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1871 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1705 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1872 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic50 _ _ fact1871 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1873 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ _ fact1779 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1874 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic50 _ _ fact1873 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1875 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1708 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1876 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic83 _ _ fact1875 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1877 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic81 _ _ _ fact1808 fact1710 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1878 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic22 _ _ fact1877 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1879 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ _ fact286 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1880 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact1879 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1881 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1716 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1882 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact1881 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1883 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic81 _ _ _ fact1635 fact1718 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1884 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic6 _ _ fact1883 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1885 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1720 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1886 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic50 _ _ fact1885 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1887 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1779 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1888 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact1887 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1889 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ _ fact1888 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1890 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic50 _ _ fact1889 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1891 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic81 _ _ _ fact1804 fact1723 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1892 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic81 _ _ _ fact1809 fact1712 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1893 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic85 _ _ _ fact1891 fact1892 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1894 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ _ fact1887 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1895 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact1894 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1896 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1725 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1897 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic50 _ _ fact1896 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1898 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ _ fact1817 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1899 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic50 _ _ fact1898 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1900 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic81 _ _ _ fact1821 fact1729 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1901 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic22 _ _ fact1900 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1902 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1903 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ _ fact1902 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1904 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact1903 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1905 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1732 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1906 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact1905 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1907 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic81 _ _ _ fact322 fact1734 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1908 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic84 _ _ fact1907 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1909 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1735 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1910 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic83 _ _ fact1909 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1911 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1736 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1912 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic50 _ _ fact1911 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1913 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1737 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1914 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic83 _ _ fact1913 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1915 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic83 _ _ fact1871 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1916 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact124 fact892 fact102 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1917 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic90 _ _ _ _ _ fact124 fact892 fact105 fact893 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1918 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic89 _ _ _ _ _ fact124 fact892 fact895 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1919 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic90 _ _ _ _ _ fact124 fact892 fact113 fact1246 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1920 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact124 fact892 fact116 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1921 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic89 _ _ _ _ _ fact124 fact892 fact899 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1922 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact124 fact892 fact115 fact901 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1923 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact124 fact892 fact129 fact903 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1924 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact124 fact892 fact130 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1925 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact124 fact892 fact108 fact910 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1926 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact124 fact892 fact132 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1927 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic93 _ _ _ _ _ fact124 fact892 fact912 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1928 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic93 _ _ _ _ _ fact124 fact892 fact907 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1929 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic93 _ _ _ _ _ fact124 fact892 fact914 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1930 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact124 fact892 fact134 fact916 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1931 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact124 fact892 fact135 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1932 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact124 fact892 fact101 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1933 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact124 fact892 fact141 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
