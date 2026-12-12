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
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.IndiscretePair
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OrdinalSupportHomeo
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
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
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
theorem fact65 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.BingExampleG.closed_discrete_continuum
theorem fact66 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
theorem fact67 : ¬(CompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact68 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact69 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact70 : CompletelyRegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact71 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_perfectlyNormalSpace
theorem fact72 : ¬(IndiscreteTopology TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact73 : ¬(PreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic7 _ _ _ fact69 fact72 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact74 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BingExampleG.not_countableChainCondition
theorem fact75 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic8 _ _ fact65 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact76 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic0 _ _ fact75 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact77 : ¬(CountablyCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact78 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact79 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_firstCountableTopology
theorem fact80 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_metacompactSpace
theorem fact81 : ¬(ParacompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact82 : ¬(LindelofSpace TopologyByExample.BingExampleG.Space) :=
  propLogic9 _ _ _ fact78 fact81 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact83 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic7 _ _ _ fact69 fact71 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact84 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact85 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact86 : NormalSpace TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact87 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact88 : RegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact89 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact90 : ¬(SecondCountableTopology TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact91 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact92 : ¬(SeqCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact93 : ¬(SigmaCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact94 : T0Space TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact95 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space :=
  propLogic10 _ _ _ fact69 fact94 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact96 : T2Space TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact97 : T1Space TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact98 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact99 : T25Space TopologyByExample.BingExampleG.Space :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact100 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic11 _ _ fact33 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact101 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic12 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact102 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic11 _ _ fact50 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact103 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic13 _ _ _ fact101 fact102 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition104 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h147 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h147
theorem fact105 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h148 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  propLogic14 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact106 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact107 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact108 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact109 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic11 _ _ fact42 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact110 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic15 _ _ fact46 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact111 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact112 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic15 _ _ fact51 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact113 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact114 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact115 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h169 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact116 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact117 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact118 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic11 _ _ fact61 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact119 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic6 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact120 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h179 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  propLogic14 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact121 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic11 _ _ fact58 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact122 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic11 _ _ fact32 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact123 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic15 _ _ fact35 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact124 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h188 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact125 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h191 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  propLogic14 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact126 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h194 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  propLogic14 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact127 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact128 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic11 _ _ fact63 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact129 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h201 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition130 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h205 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h206 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h205
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h206
  have h204 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h205
    let h_nonempty := h206
    exact (inferInstance))
  exact h204
theorem fact131 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h207 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact132 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h211 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h211
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact133 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact132 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact134 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact135 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact134 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact136 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact137 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h220 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact138 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact139 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact140 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact141 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact142 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact141 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact143 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact144 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact145 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact144 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact146 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact147 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h239 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic16 _ _ _ fact132 fact146 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact148 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact149 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact150 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact151 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact150 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact152 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact153 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact154 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h254 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact155 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact156 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact157 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact156 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact158 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact159 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h264 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact160 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h269 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h269
  have h270 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h269
    let h_countable_bounded := h270
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact161 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact162 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic11 _ _ fact161 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact163 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact164 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact132 fact156 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact165 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact164 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact166 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact149 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact167 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact146 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact168 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h284 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact169 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h287 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact170 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h290 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact171 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact172 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact173 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact172 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact174 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h299 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition130
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact175 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact176 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h303 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h303
  (by
    let X := ℝ
    let h_uncountable := h303
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact177 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact178 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact179 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic17 _ _ _ fact175 fact178 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact180 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h312 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h312
  (by
    let X := ℝ
    let h_uncountable := h312
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact181 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact182 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition183 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h318 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h318
  have h317 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h318
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h317
theorem fact184 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h319 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact185 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic18 _ _ _ fact184 fact179 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact186 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact181 fact185 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact187 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact188 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact189 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact190 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic19 _ _ _ fact181 fact189 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact191 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ _ fact188 fact190 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact192 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact193 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h336 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h336
  (by
    let X := ℝ
    let h_uncountable := h336
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact194 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact195 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact196 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact195 fact179 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact197 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic21 _ _ _ fact180 fact196 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact198 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact199 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic16 _ _ _ fact175 fact182 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact200 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact199 fact198 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact201 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact202 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact203 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact204 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact203 fact198 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact205 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact195 fact193 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact206 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ _ fact203 fact189 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact207 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact208 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact209 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact210 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact211 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic19 _ _ _ fact188 fact210 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact212 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact213 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ _ fact175 fact194 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact214 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ _ fact202 fact198 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact215 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact216 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic23 _ _ _ _ fact175 fact182 fact198 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact217 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ fact188 fact215 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact218 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact219 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact220 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact221 : R0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact222 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact223 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact224 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact225 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic21 _ _ _ fact221 fact224 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact226 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact227 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact228 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic24 _ _ _ fact227 fact220 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact229 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact230 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact231 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic7 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact232 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact233 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact234 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact235 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic18 _ _ _ fact233 fact219 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact236 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic21 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact237 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact238 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact239 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact240 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact241 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact242 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact243 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact244 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact245 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact246 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic21 _ _ _ fact245 fact223 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact247 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact248 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact249 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact250 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h428 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h428
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact251 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h430 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h431 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h430
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h431
  have h432 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h430
    let h_uncountable := h431
    exact (inferInstance))
  let : Infinite ℝ := h432
  (by
    let X := ℝ
    let h_continuum := h430
    let h_uncountable := h431
    let h_infinite := h432
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact252 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact253 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h438 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h439 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h438
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h439
  have h440 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h438
    let h_uncountable := h439
    exact (inferInstance))
  let : Infinite ℝ := h440
  (by
    let X := ℝ
    let h_continuum := h438
    let h_uncountable := h439
    let h_infinite := h440
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact254 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact255 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact256 : R0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact257 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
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
theorem fact258 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact259 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact260 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact256 fact259 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact261 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact254 fact260 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact262 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact263 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact264 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h462 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h463 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h462
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h463
  have h464 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h462
    let h_uncountable := h463
    exact (inferInstance))
  let : Infinite ℝ := h464
  (by
    let X := ℝ
    let h_continuum := h462
    let h_uncountable := h463
    let h_infinite := h464
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact265 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact266 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic19 _ _ _ fact263 fact265 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact267 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact268 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h469 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h470 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h469
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h470
  have h471 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h469
    let h_uncountable := h470
    exact (inferInstance))
  let : Infinite ℝ := h471
  (by
    let X := ℝ
    let h_continuum := h469
    let h_uncountable := h470
    let h_infinite := h471
    exact (inferInstance))
theorem fact269 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition270 : Nonempty (CofiniteTopology ℝ) := by
  have h476 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h477 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h476
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h477
  have h478 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h476
    let h_uncountable := h477
    exact (inferInstance))
  let : Infinite ℝ := h478
  have h475 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h476
    let h_uncountable := h477
    let h_infinite := h478
    exact (inferInstance))
  exact h475
theorem fact271 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h479 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact272 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact273 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact274 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h486 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h486
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact275 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact276 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact277 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact278 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact279 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic22 _ _ _ fact269 fact257 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact280 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact281 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact282 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact283 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic22 _ _ _ fact268 fact282 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact284 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact285 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact286 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ _ fact263 fact284 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact287 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact288 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
theorem fact289 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact290 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic16 _ _ _ fact287 fact289 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact291 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact292 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
theorem fact293 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact294 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact295 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
theorem fact296 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact297 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact298 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition299 : Nonempty TopologyByExample.ConcentricCircles := by
  have h521 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h521
theorem fact300 : TopologyByExample.HasClosedPoint TopologyByExample.ConcentricCircles :=
  have _h522 : Nonempty TopologyByExample.ConcentricCircles := condition299
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConcentricCircles)))
theorem fact301 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact302 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact303 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact302 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact304 : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
theorem fact305 : ¬(LocallyPathConnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact306 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic22 _ _ _ fact287 fact295 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)))
theorem fact307 : NormalSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConcentricCircles)))
theorem fact308 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact309 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ _ fact303 fact301 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact310 : WeaklyLocallyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact311 : RegularSpace TopologyByExample.ConcentricCircles :=
  propLogic25 _ _ _ fact289 fact310 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact312 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact313 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact314 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact297 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)))
theorem fact315 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic26 _ _ _ fact314 fact294 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact316 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact317 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
theorem fact318 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact319 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact320 : T25Space TopologyByExample.ConcentricCircles :=
  propLogic26 _ _ _ fact316 fact311 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact321 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic2 _ _ _ fact316 fact319 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
theorem fact322 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact323 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact324 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic7 _ _ _ fact322 fact323 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact325 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact326 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact327 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic4 _ _ fact322 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact328 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic24 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact329 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact330 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact331 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact332 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic7 _ _ _ fact328 fact331 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact333 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact334 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact335 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic25 _ _ _ fact322 fact334 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact336 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic13 _ _ _ fact335 fact323 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact337 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact338 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic20 _ _ _ fact334 fact329 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact339 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic7 _ _ _ fact337 fact338 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact340 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact341 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact342 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact343 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact344 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact345 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact346 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact347 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic10 _ _ _ fact337 fact346 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact348 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic26 _ _ _ fact346 fact335 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact349 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact350 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h603 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h603
  have h604 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h603
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h604
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h603
    let h_infinite := h604
    exact (Infinite.not_finite))
theorem fact351 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact352 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact353 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact354 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact355 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact349 fact354 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact356 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h615 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h615
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h615
    exact (not_countable))
theorem fact357 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic21 _ _ _ fact349 fact356 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact358 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic20 _ _ _ fact349 fact356 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact359 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact360 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact359 fact351 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact361 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact362 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact363 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic0 _ _ fact358 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact364 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact365 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact366 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact367 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact368 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact369 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact370 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact371 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact372 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact371 fact356 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact373 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact357 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact374 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact361 fact351 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact375 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact376 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact371 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact377 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact378 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact379 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ _ fact352 fact376 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact380 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact381 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact382 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic26 _ _ _ fact376 fact370 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact383 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition384 : Nonempty (WithDiscreteTopology ℝ) := by
  have h672 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h672
  have h673 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h672
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h673
  have h671 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h672
    let h_infinite := h673
    exact (inferInstance))
  exact h671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition385 : Nonempty (WithTopology Bool ⊤) := by
  have h676 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h676
  have h675 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h676
    exact (inferInstance))
  exact h675
theorem fact386 : ¬(CompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h674 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h677 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic27 _ _ _ fact351 («conditional_rule.product-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact387 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact388 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact389 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact390 : CompletelyRegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic25 _ _ _ fact353 fact389 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact391 : ¬(PreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h687 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h688 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic27 _ _ _ fact355 («conditional_rule.product-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact392 : ¬(CountablyCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h691 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic28 _ _ fact360 («conditional_rule.product-countably-compact-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact393 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact394 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact395 : FirstCountableTopology TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic25 _ _ _ fact362 fact394 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact396 : ¬(LindelofSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h699 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic28 _ _ fact364 («conditional_rule.product-lindelof-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact397 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact398 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact399 : LocallyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic25 _ _ _ fact366 fact398 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact400 : LocallyPathConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic25 _ _ _ fact367 fact397 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact401 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact402 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact403 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h716 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h716
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h716
    exact (not_subsingleton X))
theorem fact404 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact402 fact403 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact405 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact401 fact404 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact406 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact407 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h720 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h721 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic29 _ _ _ fact406 («conditional_rule.product-metrizable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact408 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact409 : ParacompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic30 _ _ _ fact368 fact408 («conditional_rule.product-paracompact-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact410 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h727 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h728 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic27 _ _ _ fact369 («conditional_rule.product-path-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact411 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact412 : RegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic25 _ _ _ fact370 fact411 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact413 : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h735 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic28 _ _ fact372 («conditional_rule.product-second-countable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact414 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h738 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic28 _ _ fact373 («conditional_rule.product-separable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact415 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h741 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h742 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic27 _ _ _ fact375 («conditional_rule.product-sigma-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact416 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic22 _ _ _ fact387 fact403 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact417 : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h747 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h748 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic29 _ _ _ fact416 («conditional_rule.product-t0» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact418 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact419 : ¬(T1Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h753 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h754 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic29 _ _ _ fact418 («conditional_rule.product-t1» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact420 : ¬(T2Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h757 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h758 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic29 _ _ _ fact405 («conditional_rule.product-t2» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact421 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact387 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact422 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact387 fact403 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact423 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic22 _ _ _ fact421 fact422 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact424 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h767 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h768 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic29 _ _ _ fact423 («conditional_rule.product-totally-disconnected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact425 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact426 : ¬(TotallySeparatedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h773 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h774 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic29 _ _ _ fact425 («conditional_rule.product-totally-separated» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact427 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact428 : ¬(T25Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h779 : Nonempty (WithDiscreteTopology ℝ) := condition384
  have _h780 : Nonempty (WithTopology Bool ⊤) := condition385
  propLogic29 _ _ _ fact427 («conditional_rule.product-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact429 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact430 : WeaklyLocallyCompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic25 _ _ _ fact383 fact429 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact431 : ZeroDimensionalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic25 _ _ _ fact352 fact388 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact432 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact433 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact432 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact434 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact435 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact434 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact436 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact437 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact438 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact439 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact440 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact441 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact442 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact443 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact444 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact445 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic7 _ _ _ fact436 fact444 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact446 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact447 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact448 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact449 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact448 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact450 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact451 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact452 : T0Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact451 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact453 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic10 _ _ _ fact436 fact452 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact454 : T2Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact455 : T25Space TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact453 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact456 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact457 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact458 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact459 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact460 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact461 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic31 _ _ _ fact460 fact457 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact462 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact461 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact463 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact464 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact465 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact464 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact466 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact467 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact466 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact468 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic8 _ _ fact457 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact469 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact470 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact469 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact471 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact472 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact473 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact474 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition475 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h839 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h839
theorem fact476 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h840 : Nonempty TopologyByExample.EverywhereDoubledLine := condition475
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact477 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact478 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic21 _ _ _ fact477 fact456 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact479 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact480 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact481 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact477 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact482 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact483 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic18 _ _ _ fact466 fact456 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact484 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact483 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact485 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact486 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact479 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact487 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact488 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact479 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact489 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact456 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact490 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact491 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ _ fact467 fact489 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact492 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact493 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact494 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact495 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ _ fact467 fact478 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact496 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact497 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h878 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h878
  have h879 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h878
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h879
  have h880 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h878
    let h_nontrivial := h879
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h880
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h878
    let h_nontrivial := h879
    let h_nonempty := h880
    exact (inferInstance))
theorem fact498 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact499 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact500 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact501 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact502 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact501 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact503 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact500 fact502 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact504 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h890 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h890
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h890
    exact (not_countable))
theorem fact505 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact497 fact504 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact506 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact498 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact507 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact508 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact497 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact509 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact510 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact507 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition511 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h902 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h902
theorem fact512 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h903 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition511
  propLogic16 _ _ _ fact498 fact510 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact513 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact498 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact514 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact513 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact515 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact516 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact515 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact517 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact518 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ _ _ fact498 fact517 fact509 fact504 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact519 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact520 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact521 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact499 fact502 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact522 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact521 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact523 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact498 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact524 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact523 fact503 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact525 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ _ fact517 fact504 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact526 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact527 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ fact498 fact499 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact528 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact496 fact508 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact529 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact530 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact518 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact531 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact518 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact532 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact533 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition534 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h946 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h946
theorem fact535 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h947 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition534
  propLogic1 _ _ fact533 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact536 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact537 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
theorem fact538 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact536 fact537 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact539 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact540 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact541 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact540 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact542 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact543 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact544 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact540 fact543 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact545 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact546 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact547 : LindelofSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact546 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact548 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic20 _ _ _ fact547 fact538 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact549 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact550 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact549 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact551 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact550 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact552 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact540 fact542 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact553 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact554 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact555 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact556 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact544 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact557 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact558 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact545 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact559 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact558 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact560 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact561 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact560 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact562 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic10 _ _ _ fact540 fact561 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact563 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact562 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact564 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic26 _ _ _ fact561 fact557 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact565 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic5 _ _ _ fact557 fact535 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact566 : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.arcConnectedSpace
theorem fact567 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) := TopologyByExample.FiniteSupportSequences.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition568 : Nonempty TopologyByExample.FiniteSupportSequences := by
  have h994 : Nonempty TopologyByExample.FiniteSupportSequences := inferInstance
  exact h994
theorem fact569 : ¬(BaireSpace TopologyByExample.FiniteSupportSequences) :=
  have _h995 : Nonempty TopologyByExample.FiniteSupportSequences := condition568
  propLogic1 _ _ fact567 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact570 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.metrizableSpace
theorem fact571 : RegularSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact572 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic21 _ _ _ fact571 fact569 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact573 : ¬(CompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact574 : PerfectlyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact575 : CompletelyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact574 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact576 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact577 : PreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact576 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact578 : FirstCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact579 : T2Space TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact580 : T1Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact581 : TopologyByExample.HasClosedPoint TopologyByExample.FiniteSupportSequences :=
  have _h1018 : Nonempty TopologyByExample.FiniteSupportSequences := condition568
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact582 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact567 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact583 : SigmaCompactSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
theorem fact584 : LindelofSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact583 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact585 : ParacompactSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact586 : NormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic25 _ _ _ fact585 fact579 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact587 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportSequences :=
  propLogic26 _ _ _ fact570 fact584 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact588 : SecondCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic16 _ _ _ fact570 fact587 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact589 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact590 : ¬(Subsingleton TopologyByExample.FiniteSupportSequences) :=
  have _h1035 : Nonempty TopologyByExample.FiniteSupportSequences := condition568
  propLogic0 _ _ fact582 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact591 : T0Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact592 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic22 _ _ _ fact577 fact590 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact593 : ¬(TotallySeparatedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact592 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact594 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ _ fact571 fact569 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact595 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic2 _ _ _ fact591 fact593 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact596 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact597 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact598 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic7 _ _ _ fact596 fact597 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact599 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact597 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact600 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact601 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact600 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact602 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact603 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact602 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact604 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact605 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact606 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic25 _ _ _ fact596 fact605 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact607 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic13 _ _ _ fact606 fact597 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact608 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic20 _ _ _ fact605 fact604 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact609 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic7 _ _ _ fact600 fact608 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact610 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact609 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact611 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact604 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact612 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact613 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact604 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact614 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact615 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact616 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact612 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact617 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact596 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact618 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ fact612 fact617 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact619 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic10 _ _ _ fact600 fact616 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact620 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic26 _ _ _ fact616 fact606 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact621 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact622 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact623 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact624 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact623 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact625 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact626 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact625 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact627 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ fact624 fact626 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact628 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact621 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact629 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact630 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact631 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact632 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact623 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact633 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact634 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact623 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact635 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact636 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact623 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact637 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact636 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition638 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1102 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1102
theorem fact639 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1103 : Nonempty (Set.Ico (0 : ℝ) 1) := condition638
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact640 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact622 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact641 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact642 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact630 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact643 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact641 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact644 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact645 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact644 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact646 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact625 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact647 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact623 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact648 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1120 : Nonempty (Set.Ico (0 : ℝ) 1) := condition638
  propLogic0 _ _ fact633 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact649 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact650 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ _ fact628 fact648 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact651 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact650 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact652 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact651 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact653 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact635 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact654 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic22 _ _ _ fact629 fact640 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact655 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact656 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact657 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact656 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact658 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact659 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact658 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact660 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic18 _ _ _ fact657 fact659 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact661 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ _ fact655 fact660 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact662 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact661 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact663 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic13 _ _ _ fact655 fact659 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact664 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact665 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic19 _ _ _ fact655 fact664 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact666 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact667 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact666 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition668 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1151 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1151
theorem fact669 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1152 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition668
  propLogic4 _ _ fact667 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact670 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic13 _ _ _ fact656 fact661 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact671 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact672 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact665 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact673 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact674 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact675 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact662 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact676 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic33 _ _ _ _ fact656 fact666 fact673 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact677 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact667 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact678 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ _ fact674 fact664 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact679 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact678 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact680 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact665 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact681 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ _ fact656 fact663 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact682 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic22 _ _ _ fact671 fact658 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact683 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact684 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact683 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition685 : Nonempty TopologyByExample.ContinuumCube := by
  have h1181 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1181
theorem fact686 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1182 : Nonempty TopologyByExample.ContinuumCube := condition685
  propLogic4 _ _ fact684 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact687 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic34 _ _ _ fact686 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact688 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact689 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact690 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact689 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact691 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact690 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact692 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic35 _ _ _ fact687 fact691 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact693 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact694 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact693 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact695 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic35 _ _ _ fact687 fact694 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact696 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact697 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact698 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic6 _ _ _ fact696 fact697 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact699 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact700 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact701 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact700 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact702 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic35 _ _ _ fact687 fact701 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact703 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact704 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact703 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact705 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact706 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact707 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact704 fact706 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact708 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic37 _ _ _ fact687 fact707 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact709 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact710 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic38 _ _ fact709 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact711 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic39 _ _ _ _ fact703 fact684 fact710 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact712 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact711 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact713 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic35 _ _ _ fact687 fact712 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact714 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact688 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact715 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact687 fact714 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact716 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact699 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact717 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact687 fact716 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact718 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact717 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact719 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic16 _ _ _ fact703 fact683 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact720 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact721 : NormalSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact720 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact722 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact719 fact721 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact723 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact687 fact722 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact724 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact693 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact725 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact724 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact726 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact687 fact725 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact727 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact711 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact728 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact727 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact729 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact687 fact728 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact730 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact731 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact732 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact730 fact731 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact733 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact687 fact732 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact734 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact735 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact734 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact736 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact687 fact735 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact737 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact689 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact738 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact687 fact737 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact739 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic42 _ _ fact687 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact740 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact739 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact741 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact703 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact742 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact743 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact741 fact742 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact744 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact687 fact743 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact745 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ _ fact744 fact717 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact746 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact745 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact747 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact748 : T1Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact747 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition749 : Nonempty TopologyByExample.Helly.Space := by
  have h1283 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1283
theorem fact750 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1284 : Nonempty TopologyByExample.Helly.Space := condition749
  propLogic4 _ _ fact748 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact751 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic34 _ _ _ fact750 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact752 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact690 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact753 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic35 _ _ _ fact751 fact752 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact754 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact755 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact754 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact756 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic35 _ _ _ fact751 fact755 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact757 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact700 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact758 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic35 _ _ _ fact751 fact757 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact759 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact760 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact759 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact761 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact760 fact706 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact762 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic37 _ _ _ fact751 fact761 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact763 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic3 _ _ fact762 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact764 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact765 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact766 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact764 fact765 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact767 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic37 _ _ _ fact751 fact766 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact768 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact688 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact769 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact751 fact768 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact770 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact771 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact770 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact772 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact771 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact773 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact774 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact773 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact775 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact772 fact774 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact776 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact751 fact775 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact777 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact771 fact773 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact778 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact751 fact777 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact779 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact699 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact780 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact751 fact779 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact781 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact782 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic16 _ _ _ fact759 fact747 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact783 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact782 fact721 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact784 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact751 fact783 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact785 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact754 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact786 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact785 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact787 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact751 fact786 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact788 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact789 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact788 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact790 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic27 _ _ _ fact789 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact791 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact751 fact790 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact792 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact793 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact792 fact731 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact794 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact751 fact793 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact795 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact764 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact796 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact795 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact797 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic26 _ _ _ fact796 fact760 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact798 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact797 fact705 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact799 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact751 fact798 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact800 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ _ fact689 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact801 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic40 _ _ _ fact751 fact800 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact802 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic42 _ _ fact751 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact803 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact804 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact759 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact805 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic36 _ _ _ fact804 fact742 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact806 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact751 fact805 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact807 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic21 _ _ _ fact806 fact780 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact808 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact807 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact809 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition810 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h1386 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h1386
theorem fact811 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h1387 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition810
  propLogic4 _ _ fact809 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact812 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact813 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact814 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact813 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact815 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact816 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic22 _ _ _ fact814 fact815 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact817 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic43 _ _ _ _ fact812 fact809 fact816 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact818 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic1 _ _ fact817 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact819 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic44 _ _ _ fact811 fact818 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact820 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact809 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact821 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact822 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact821 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact823 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact824 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact823 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact825 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic19 _ _ _ fact822 fact824 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact826 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic7 _ _ _ fact820 fact825 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact827 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic44 _ _ _ fact811 fact826 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact828 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact829 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic45 _ _ _ fact811 fact828 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact830 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic45 _ _ _ fact811 fact814 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact831 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic44 _ _ _ fact811 fact815 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact832 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact821 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact833 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic46 _ _ _ fact811 fact832 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact834 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic24 _ _ _ fact812 fact809 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact835 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic13 _ _ _ fact834 fact824 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact836 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic17 _ _ _ fact828 fact835 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact837 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact811 fact836 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact838 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact812 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact839 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic2 _ _ _ fact838 fact816 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact840 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact811 fact839 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact841 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic1 _ _ fact840 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact842 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact811 fact817 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact843 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact811 fact835 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact844 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact811 fact816 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact845 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact815 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact846 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact811 fact845 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact847 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact812 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact848 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic46 _ _ _ fact811 fact847 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact849 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic24 _ _ _ fact813 fact812 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact850 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic46 _ _ _ fact811 fact849 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact851 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic42 _ _ fact811 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact852 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic0 _ _ fact851 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact853 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact813 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact854 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic46 _ _ _ fact811 fact853 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact855 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic21 _ _ _ fact854 fact840 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact856 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic42 _ _ fact811 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact857 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic1 _ _ fact856 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact858 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic0 _ _ fact855 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact859 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic0 _ _ fact855 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact860 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic42 _ _ fact811 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact861 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact862 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact861 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact863 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact864 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact861 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact865 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact387 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact866 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact865 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact867 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact868 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact867 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact869 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact870 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic24 _ _ _ fact408 fact402 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact871 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact872 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact873 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact874 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact873 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact875 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact706 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact876 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact875 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact877 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact878 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic4 _ _ fact877 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact879 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact880 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact881 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic48 _ _ _ fact879 fact880 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact882 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact883 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact882 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact884 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact698 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact885 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact886 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact877 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact887 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact888 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact882 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact889 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic24 _ _ _ fact721 fact886 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact890 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact882 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact891 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ _ fact696 fact888 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact892 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact893 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact892 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact894 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact895 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact896 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact897 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic49 _ _ _ _ fact893 fact894 fact896 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact898 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact899 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1537 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1536 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact898 h1537
    exact h1536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact900 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1540 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1539 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic3 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact898 h1540
    exact h1539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact901 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1541 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1538 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact900 h1541
    exact h1538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact902 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1545 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1544 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic3 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact900 h1545
    exact h1544
theorem fact903 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact899 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact904 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic25 _ _ _ fact902 fact903 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact905 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic25 _ _ _ fact904 fact903 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact906 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact907 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact899 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact908 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact909 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ _ fact899 fact908 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact910 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact909 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact911 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition912 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1559 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1559
theorem fact913 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1560 : Nonempty TopologyByExample.LexicographicHilbertCube := condition912
  propLogic4 _ _ fact893 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact914 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact915 : ¬(IndiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact916 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact899 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact917 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact916 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact918 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic20 _ _ _ fact892 fact910 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact919 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact901 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact920 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact897 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact921 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic13 _ _ _ fact892 fact920 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact922 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ _ fact917 fact914 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact923 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact924 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact925 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1585 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1584 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic26 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact900 fact907 h1585
    exact h1584
theorem fact926 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact893 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact927 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ _ fact906 fact910 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact928 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact927 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact929 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic26 _ _ _ fact926 fact904 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact930 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ _ fact906 fact915 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact931 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact932 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ fact931 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact933 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact934 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact933 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact935 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact936 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact935 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact937 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic51 _ _ fact936 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact938 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact939 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1610 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1609 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact938 h1610
    exact h1609
theorem fact940 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact939 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition941 : Nonempty TopologyByExample.OmegaOne := by
  have h1612 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1612
theorem fact942 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1613 : Nonempty TopologyByExample.OmegaOne := condition941
  propLogic4 _ _ fact940 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact943 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact944 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic18 _ _ _ fact936 fact931 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact945 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ fact944 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact946 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact947 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1624 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1623 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic26 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact938 fact936 h1624
    exact h1623
theorem fact948 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic51 _ _ fact947 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact949 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact950 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ fact949 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact951 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact952 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic51 _ _ fact951 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact953 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ fact931 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact954 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic50 _ _ fact953 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact955 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact940 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition956 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := by
  have h1640 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1640
theorem fact957 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1641 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := condition956
  propLogic52 _ _ fact955 («conditional_rule.closed-extension-not-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact958 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact957 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition959 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h1646 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1646
theorem fact960 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1647 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition959
  propLogic14 _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact961 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact960 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact962 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact947 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact963 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact962 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact964 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic51 _ _ fact963 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact965 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact966 : ExtremallyDisconnected (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact967 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact968 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact967 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact969 : FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic51 _ _ fact968 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact970 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ fact944 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact971 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic50 _ _ fact970 («conditional_rule.closed-extension-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact972 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact973 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact974 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1674 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition959
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact975 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact974 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact976 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1678 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition959
  propLogic14 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact977 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact978 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact977 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact979 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact980 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ fact979 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact981 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic50 _ _ fact980 («conditional_rule.closed-extension-second-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact982 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact983 : SeqCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic51 _ _ fact962 («conditional_rule.closed-extension-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact984 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact931 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact985 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic50 _ _ fact984 («conditional_rule.closed-extension-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact986 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact987 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact986 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact988 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic15 _ _ fact987 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact989 : T0Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic51 _ _ fact988 («conditional_rule.closed-extension-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact990 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1703 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition959
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact991 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1706 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition959
  propLogic14 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact992 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1709 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition959
  propLogic14 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact993 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact974 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact994 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact931 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact995 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic50 _ _ fact994 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact996 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1718 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition959
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact997 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact998 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ _ fact234 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact999 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic12 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1000 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic12 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1001 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic11 _ _ fact236 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1002 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic11 _ _ fact237 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1003 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic12 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1004 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic11 _ _ fact241 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1005 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ _ fact242 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1006 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic12 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1007 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ _ fact244 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1008 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic12 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1009 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1010 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic11 _ _ fact262 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
theorem fact1011 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1749 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1012 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1013 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1014 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic55 _ _ fact253 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1015 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic11 _ _ fact257 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1016 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1017 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1018 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ _ fact275 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1019 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ _ fact276 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1020 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1768 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1021 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1022 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1023 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1775 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1024 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1778 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1025 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic11 _ _ fact258 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1026 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ _ fact280 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1027 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1028 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1029 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ _ fact263 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1030 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1791 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1031 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1794 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1032 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1797 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1033 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1800 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1034 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1803 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1035 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1036 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1808 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1037 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1038 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic11 _ _ fact1037 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1039 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h1813 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h1813
theorem fact1040 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1814 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1039
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1041 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1042 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1043 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ _ fact1042 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1044 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic12 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1045 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic12 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1046 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1047 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ _ fact1046 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1048 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1049 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic11 _ _ fact1048 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1050 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1829 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1039
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1051 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic12 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1052 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic12 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1053 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1836 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1039
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1054 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1839 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1039
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1055 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1056 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1055 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1057 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic11 _ _ fact1056 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1058 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic11 _ _ fact1055 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1059 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic12 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1060 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1061 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1060 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1062 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1061 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1063 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ _ fact1062 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1064 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1856 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1039
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1065 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1859 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1039
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1066 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1862 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1039
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1067 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1068 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1069 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact1068 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1070 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1069 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1071 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h1871 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h1871
theorem fact1072 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1872 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1073 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1074 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1075 : Nonempty TopologyByExample.LongRay := by
  have h1880 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1880
theorem fact1076 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1881 : Nonempty TopologyByExample.LongRay := condition1075
  propLogic53 _ _ fact711 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1077 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1076 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1078 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1079 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1080 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1081 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1080 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1082 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1081 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1083 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1084 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact1083 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1085 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1084 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1086 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ fact1082 fact1085 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1087 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ _ fact1086 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1088 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ fact1081 fact1084 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1089 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ _ fact1088 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1090 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1905 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1091 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1092 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1093 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1912 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1094 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1915 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1095 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1096 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1095 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1097 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1096 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1098 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1923 : Nonempty TopologyByExample.ContinuumCube := condition685
  propLogic53 _ _ fact1097 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1099 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1098 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1100 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1928 : Nonempty TopologyByExample.ContinuumCube := condition685
  propLogic53 _ _ fact1096 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1101 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic11 _ _ fact1100 («conditional_rule.open-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1102 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1103 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1104 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1105 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1940 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1939 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1104 h1940
    exact h1939
theorem fact1106 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1105 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1107 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1106 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1108 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact684 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1109 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ fact1107 fact1108 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1110 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ _ fact1109 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1111 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1948 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1112 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1951 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1113 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1954 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1114 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1957 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1115 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1960 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1116 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic12 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1117 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1965 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1071
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1118 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1119 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1120 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1121 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1968 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1967 : CompletelyNormalSpace ℝ := propLogic4 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact1120 h1968
    exact h1967
theorem fact1122 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact1123 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact1122 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact1124 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact1125 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact1124 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact1126 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic20 _ _ _ fact1122 fact1118 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact1127 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact1126 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact1128 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1129 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1130 : Nonempty ℝ := by
  have h1979 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1979
theorem fact1131 : ¬(Subsingleton ℝ) :=
  have _h1980 : Nonempty ℝ := condition1130
  propLogic0 _ _ fact1129 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact1132 : ¬(DiscreteTopology ℝ) :=
  propLogic9 _ _ _ fact1125 fact1131 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1133 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1134 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact1133 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1135 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact1134 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1136 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic3 _ _ fact1119 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1137 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic3 _ _ fact1136 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1138 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic4 _ _ fact1137 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1139 : T2Space ℝ :=
  propLogic3 _ _ fact1128 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1140 : T1Space ℝ :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1141 : TopologyByExample.HasClosedPoint ℝ :=
  have _h1998 : Nonempty ℝ := condition1130
  propLogic4 _ _ fact1140 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact1142 : ¬(IndiscreteTopology ℝ) :=
  propLogic0 _ _ fact1118 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact1143 : LindelofSpace ℝ :=
  propLogic4 _ _ fact1134 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1144 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1145 : LocallyConnectedSpace ℝ :=
  propLogic4 _ _ fact1144 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1146 : NormalSpace ℝ :=
  propLogic3 _ _ fact1121 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact1147 : PerfectlyNormalSpace ℝ :=
  propLogic3 _ _ fact1136 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact1148 : RegularSpace ℝ :=
  propLogic3 _ _ fact1123 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1149 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic3 _ _ fact1134 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact1150 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact1151 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact1150 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact1152 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic3 _ _ fact1134 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact1153 : T0Space ℝ :=
  propLogic4 _ _ fact1140 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1154 : T25Space ℝ :=
  propLogic3 _ _ fact1138 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1155 : WeaklyLocallyCompactSpace ℝ :=
  propLogic3 _ _ fact1150 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact1156 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic22 _ _ _ fact1125 fact1142 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact1157 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1158 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1157 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1159 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1160 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1159 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1161 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1162 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1163 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1162 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1164 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1165 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1164 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1166 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1167 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1157 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1168 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1169 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1170 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1169 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1171 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2039 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2039
theorem fact1172 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2040 : Nonempty TopologyByExample.RealsContinuumPower := condition1171
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1173 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1161 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1174 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic13 _ _ _ fact1173 fact1159 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1175 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1176 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1175 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1177 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1166 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1178 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1168 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1179 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic21 _ _ _ fact1169 fact1159 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1180 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1160 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1181 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1168 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1182 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1183 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic21 _ _ _ fact1169 fact1177 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1184 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1185 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic22 _ _ _ fact1163 fact1167 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1186 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1187 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic26 _ _ _ fact1184 fact1173 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1188 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic22 _ _ _ fact1176 fact1179 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1189 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2072 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2072
  have h2073 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2072
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2073
  have h2074 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2074
  have h2075 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2075
  have h2076 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2072
    let h_nonempty := h2073
    let h_no_bot := h2074
    let h_countable := h2075
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2072
    let h_nonempty := h2073
    let h_no_bot := h2074
    let h_countable := h2075
    let h_countable_coinitial := h2076
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1190 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1189 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1191 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1192 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1191 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1193 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1191 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1194 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1195 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2088 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2088
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2088
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1196 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ _ fact1194 fact1195 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1197 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ _ fact1193 fact1196 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1198 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1197 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1199 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2093 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2093
  (by
    let X := ℕᵒᵈ
    let h_countable := h2093
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1200 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2095 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2095
  have h2096 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2095
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2096
  have h2097 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2097
  have h2098 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2098
  have h2099 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2095
    let h_nonempty := h2096
    let h_no_bot := h2097
    let h_countable := h2098
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2095
    let h_nonempty := h2096
    let h_no_bot := h2097
    let h_countable := h2098
    let h_countable_coinitial := h2099
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1201 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact1200 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1202 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2103 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2103
  have h2104 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2103
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2103
    let h_countable_cofinal_below := h2104
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1203 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1191 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1204 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1203 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1205 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1192 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1206 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact1201 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1207 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic24 _ _ _ fact1199 fact1202 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1208 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1191 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1209 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1210 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ _ fact1204 fact1206 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1211 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1212 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1213 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic7 _ _ _ fact1211 fact1212 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1214 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1215 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1216 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1217 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1216 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1218 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic25 _ _ _ fact1215 fact1217 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1219 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1220 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1219 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1221 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1222 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1221 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1223 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1224 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic56 _ _ _ _ fact1223 fact1216 fact1222 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1225 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1216 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1226 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic16 _ _ _ fact1218 fact1225 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1227 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1218 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1228 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic24 _ _ _ fact1223 fact1227 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1229 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic0 _ _ fact1214 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1230 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic7 _ _ _ fact1228 fact1229 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1231 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic16 _ _ _ fact1223 fact1216 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1232 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1233 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1226 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1234 : Finite Prop := inferInstance
theorem fact1235 : AlexandrovDiscrete Prop :=
  propLogic4 _ _ fact1234 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1236 : CompactSpace Prop :=
  propLogic4 _ _ fact1234 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1237 : CompletelyNormalSpace Prop := inferInstance
theorem fact1238 : T0Space Prop := inferInstance
theorem fact1239 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1240 : ¬(R0Space Prop) :=
  propLogic6 _ _ _ fact1238 fact1239 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1241 : ¬(RegularSpace Prop) :=
  propLogic0 _ _ fact1240 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1242 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact1241 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1243 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1244 : PreconnectedSpace Prop :=
  propLogic4 _ _ fact1243 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1245 : CountablyCompactSpace Prop :=
  propLogic3 _ _ fact1236 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact1246 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic3 _ _ fact1245 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact1247 : SecondCountableTopology Prop :=
  propLogic3 _ _ fact1234 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1248 : FirstCountableTopology Prop :=
  propLogic4 _ _ fact1247 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1249 : LindelofSpace Prop :=
  propLogic4 _ _ fact1247 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact1250 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1251 : LocallyConnectedSpace Prop :=
  propLogic4 _ _ fact1250 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1252 : ¬(T2Space Prop) :=
  propLogic0 _ _ fact1239 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1253 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact1252 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1254 : NormalSpace Prop :=
  propLogic3 _ _ fact1237 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1255 : TopologyByExample.PSpace Prop :=
  propLogic3 _ _ fact1235 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact1256 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact1240 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1257 : TopologyByExample.ScatteredSpace Prop :=
  propLogic16 _ _ _ fact1234 fact1238 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact1258 : TopologicalSpace.SeparableSpace Prop :=
  propLogic3 _ _ fact1247 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact1259 : SeqCompactSpace Prop :=
  propLogic24 _ _ _ fact1236 fact1257 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Prop)))
theorem fact1260 : SigmaCompactSpace Prop :=
  propLogic3 _ _ fact1236 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact1261 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic0 _ _ fact1239 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1262 : ¬(TotallySeparatedSpace Prop) :=
  propLogic0 _ _ fact1252 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1263 : ¬(T25Space Prop) :=
  propLogic0 _ _ fact1252 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1264 : WeaklyLocallyCompactSpace Prop :=
  propLogic3 _ _ fact1236 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact1265 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic2 _ _ _ fact1238 fact1262 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1266 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact33 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1267 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ _ fact693 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1268 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact39 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1269 : ¬(PreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2211 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  have _h2212 : Nonempty TopologyByExample.ContinuumCube := condition685
  propLogic14 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1270 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact42 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1271 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact704 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1272 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic36 _ _ _ fact44 fact1271 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1273 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ _ fact711 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1274 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact703 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1275 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1274 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1276 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic36 _ _ _ fact51 fact1275 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1277 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact48 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1278 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact49 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1279 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic36 _ _ _ fact54 fact719 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1280 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2235 : Nonempty TopologyByExample.AttachedDispersionFan := condition104
  have _h2236 : Nonempty TopologyByExample.ContinuumCube := condition685
  propLogic14 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1281 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1282 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact38 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1283 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic29 _ _ _ fact727 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1284 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic36 _ _ _ fact57 fact730 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1285 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact58 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1286 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact32 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1287 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact63 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1288 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact1289 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1288 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1290 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic27 _ _ _ fact1289 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1291 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic29 _ _ _ fact1160 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1292 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1293 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1292 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1294 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1292 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1295 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic25 _ _ _ fact1293 fact1294 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1296 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact1297 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1296 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1298 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1297 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1299 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic25 _ _ _ fact1295 fact1298 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1300 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic36 _ _ _ fact1299 fact1161 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1301 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h2273 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h2273
theorem fact1302 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2274 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1301
  have _h2275 : Nonempty TopologyByExample.RealsContinuumPower := condition1171
  propLogic14 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1303 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1304 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1303 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1305 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact1304 fact1289 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1306 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic27 _ _ _ fact1305 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1307 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic29 _ _ _ fact1168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1308 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic29 _ _ _ fact1174 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1309 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact1310 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic36 _ _ _ fact1309 fact1176 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1311 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic19 _ _ _ fact1303 fact1288 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1312 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1311 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1313 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact1296 fact1312 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1314 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic27 _ _ _ fact1313 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1315 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic29 _ _ _ fact1159 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1316 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2300 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1301
  have _h2301 : Nonempty TopologyByExample.RealsContinuumPower := condition1171
  propLogic14 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1317 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic29 _ _ _ fact1180 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1318 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1292 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1319 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic36 _ _ _ fact1318 fact1173 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1320 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic29 _ _ _ fact1181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1321 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1303 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1322 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic36 _ _ _ fact1321 fact1182 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1323 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact1292 fact1289 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1324 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic27 _ _ _ fact1323 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1325 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic27 _ _ _ fact1288 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1326 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ _ fact1304 fact1288 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1327 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic27 _ _ _ fact1326 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1328 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1329 : ¬(Finite ℕ) :=
  have h2329 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2329
  (by
    let X := ℕ
    let h_infinite := h2329
    exact (Infinite.not_finite))
theorem fact1330 : ¬(CompactSpace ℕ) :=
  propLogic19 _ _ _ fact1328 fact1329 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact1331 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic57 _ _ _ fact1330 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1332 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1333 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h2334 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h2333 : CompletelyNormalSpace (ℕ → Bool) := propLogic4 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact1332 h2334
    exact h2333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1334 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2337 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h2336 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic3 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1328 h2337
    exact h2336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1335 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h2338 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h2335 : CompletelyNormalSpace ℕ := propLogic4 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1334 h2338
    exact h2335
theorem fact1336 : CompletelyNormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1333 fact1335 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1337 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact1338 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact1339 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact1338 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact1340 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1339 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact1341 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact1342 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact1341 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact1343 : CompletelyRegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1340 fact1342 («conditional_rule.sum-completely-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1344 : Nonempty (ℕ → Bool) := by
  have h2354 : Nonempty (ℕ → Bool) := inferInstance
  exact h2354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1345 : Nonempty ℕ := by
  have h2357 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2357
  have h2356 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2357
    exact (inferInstance))
  exact h2356
theorem fact1346 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2355 : Nonempty (ℕ → Bool) := condition1344
  have _h2358 : Nonempty ℕ := condition1345
  propLogic14 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1347 : Countable ℕ :=
  have h2364 : Countable ℕ := inferInstance
  let : Countable ℕ := h2364
  (by
    let X := ℕ
    let h_countable := h2364
    exact (inferInstance))
theorem fact1348 : LindelofSpace ℕ :=
  propLogic3 _ _ fact1347 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact1349 : ¬(CountablyCompactSpace ℕ) :=
  propLogic20 _ _ _ fact1348 fact1330 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact1350 : ¬(CountablyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic57 _ _ _ fact1349 («conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1351 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact1352 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact1351 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact1353 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact1352 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact1354 : FirstCountableTopology (ℕ → Bool) :=
  propLogic15 _ _ fact1353 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1355 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact1356 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact1355 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact1357 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact1356 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact1358 : FirstCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1354 fact1357 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1359 : Finite Bool :=
  have h2385 : Finite Bool := inferInstance
  let : Finite Bool := h2385
  (by
    let X := Bool
    let h_finite := h2385
    exact (inferInstance))
theorem fact1360 : CompactSpace Bool :=
  propLogic4 _ _ fact1359 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact1361 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact1362 : T0Space Bool :=
  propLogic3 _ _ fact1361 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1363 : Nonempty Bool := by
  have h2392 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2392
  have h2391 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h2392
    exact (inferInstance))
  exact h2391
theorem fact1364 : TopologyByExample.HasClosedPoint Bool :=
  have _h2393 : Nonempty Bool := condition1363
  propLogic16 _ _ _ fact1360 fact1362 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact1365 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic59 _ _ fact1364 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact1366 : TopologyByExample.HasClosedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic60 _ _ _ fact1365 («conditional_rule.sum-has-closed-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1367 : SecondCountableTopology (ℕ → Bool) :=
  propLogic15 _ _ fact1352 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact1368 : LindelofSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1367 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact1369 : LindelofSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1368 fact1348 («conditional_rule.sum-lindelof» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1370 : ¬(Subsingleton Bool) :=
  have h2407 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2407
  (by
    let X := Bool
    let h_nontrivial := h2407
    exact (not_subsingleton X))
theorem fact1371 : ¬(PreconnectedSpace Bool) :=
  propLogic19 _ _ _ fact1337 fact1370 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1372 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic61 _ _ _ fact1371 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1373 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic62 _ _ _ fact1372 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1374 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic0 _ _ fact1371 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1375 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic63 _ _ _ fact1374 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1376 : ¬(LocallyPathConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic62 _ _ _ fact1375 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1377 : NormalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1333 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact1378 : TopologyByExample.FullyT4Space ℕ :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact1379 : NormalSpace ℕ :=
  propLogic3 _ _ fact1378 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact1380 : NormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1377 fact1379 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1381 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1382 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1381 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact1383 : ParacompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1382 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact1384 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact1385 : ParacompactSpace ℕ :=
  propLogic3 _ _ fact1384 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact1386 : ParacompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1383 fact1385 («conditional_rule.sum-paracompact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1387 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2438 : Nonempty (ℕ → Bool) := condition1344
  have _h2439 : Nonempty ℕ := condition1345
  propLogic14 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1388 : RegularSpace Bool :=
  propLogic3 _ _ fact1381 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact1389 : RegularSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1388 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact1390 : RegularSpace ℕ :=
  propLogic3 _ _ fact1384 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact1391 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1389 fact1390 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1392 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1367 fact1356 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1393 : TopologicalSpace.SeparableSpace Bool :=
  propLogic3 _ _ fact1352 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact1394 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1393 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact1395 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact1347 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact1396 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1394 fact1395 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1397 : ¬(SeqCompactSpace ℕ) :=
  propLogic5 _ _ _ fact1384 fact1330 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact1398 : ¬(SeqCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic57 _ _ _ fact1397 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1399 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ fact1360 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact1400 : SigmaCompactSpace ℕ :=
  propLogic3 _ _ fact1347 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact1401 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1399 fact1400 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1402 : T0Space (ℕ → Bool) :=
  propLogic15 _ _ fact1362 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1403 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1404 : T0Space ℕ :=
  propLogic3 _ _ fact1403 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1405 : T0Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1402 fact1404 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1406 : T2Space Bool :=
  propLogic3 _ _ fact1381 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1407 : T1Space Bool :=
  propLogic4 _ _ fact1406 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact1408 : T1Space (ℕ → Bool) :=
  propLogic15 _ _ fact1407 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1409 : T2Space ℕ :=
  propLogic3 _ _ fact1384 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1410 : T1Space ℕ :=
  propLogic4 _ _ fact1409 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact1411 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1408 fact1410 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1412 : T2Space (ℕ → Bool) :=
  propLogic15 _ _ fact1406 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1413 : T2Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1412 fact1409 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1414 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact1337 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1415 : TotallyDisconnectedSpace Bool :=
  propLogic65 _ _ _ _ fact1360 fact1351 fact1414 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1416 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1415 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1417 : TotallySeparatedSpace ℕ :=
  propLogic10 _ _ _ fact1341 fact1404 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact1418 : TotallyDisconnectedSpace ℕ :=
  propLogic4 _ _ fact1417 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact1419 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1416 fact1418 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1420 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1421 : TotallySeparatedSpace Bool :=
  propLogic66 _ _ _ fact1420 fact1371 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1422 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1421 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact1423 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1422 fact1417 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1424 : T25Space Bool :=
  propLogic3 _ _ fact1421 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1425 : T25Space (ℕ → Bool) :=
  propLogic15 _ _ fact1424 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1426 : T25Space ℕ :=
  propLogic26 _ _ _ fact1404 fact1390 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact1427 : T25Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1425 fact1426 («conditional_rule.sum-urysohn» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1428 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ fact1360 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact1429 : WeaklyLocallyCompactSpace ℕ :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact1430 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1428 fact1429 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1431 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1338 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact1432 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic58 _ _ _ fact1431 fact1341 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1433 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1434 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1433 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1435 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1434 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1436 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1437 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1436 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1438 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic58 _ _ _ fact1435 fact1437 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1439 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1440 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1439 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1441 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1442 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1441 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1443 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic58 _ _ _ fact1440 fact1442 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1444 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1433 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1445 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1444 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1446 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1447 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic16 _ _ _ fact1441 fact1446 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1448 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic58 _ _ _ fact1445 fact1447 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1449 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1435 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1450 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1437 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1451 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic58 _ _ _ fact1449 fact1450 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1452 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1453 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact1452 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1454 : ¬(TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic57 _ _ _ fact1453 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1455 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1456 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic57 _ _ _ fact1455 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1457 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2570 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2570
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2570
    exact (not_subsingleton X))
theorem fact1458 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic22 _ _ _ fact1433 fact1457 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1459 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic62 _ _ _ fact1458 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1460 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1458 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1461 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic62 _ _ _ fact1460 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1462 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1433 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1463 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1464 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic19 _ _ _ fact1463 fact1457 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1465 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic18 _ _ _ fact1462 fact1464 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1466 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic62 _ _ _ fact1465 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1467 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1433 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1468 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1433 fact1457 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1469 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic22 _ _ _ fact1467 fact1468 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1470 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic62 _ _ _ fact1469 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1471 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1465 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1472 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic62 _ _ _ fact1471 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1473 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1465 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1474 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic62 _ _ _ fact1473 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1475 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic58 _ _ _ fact1434 fact1436 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1476 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact1477 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1476 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1478 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact1479 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact1480 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact1479 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1481 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic13 _ _ _ fact1478 fact1480 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1482 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact1481 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1483 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact1477 fact1482 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1484 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1483 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1485 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic53 _ _ fact1484 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1486 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact1478 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1487 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact1486 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1488 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic19 _ _ _ fact1477 fact1480 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1489 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic7 _ _ _ fact1487 fact1488 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1490 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic67 _ _ fact1489 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1491 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic12 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1492 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic4 _ _ fact1491 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))))
theorem fact1493 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact1494 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1493 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1495 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic15 _ _ fact1494 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1496 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact1497 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1496 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1498 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1497 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1499 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic11 _ _ fact1498 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1500 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic12 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1501 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1476 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1502 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic3 _ _ fact1501 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1503 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact1477 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1504 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ _ fact1503 fact1481 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1505 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic53 _ _ fact1504 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1506 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic53 _ _ fact1483 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1507 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact1508 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1507 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1509 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1508 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1510 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ _ fact1476 fact1509 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1511 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic53 _ _ fact1510 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1512 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact1513 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic15 _ _ fact1512 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1514 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic68 _ _ fact1487 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1515 : T1Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic68 _ _ fact1486 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1516 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ _ fact1476 fact1480 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1517 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic53 _ _ fact1516 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1518 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact1516 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1519 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic67 _ _ fact1518 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1520 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic68 _ _ fact1493 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1521 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic53 _ _ fact433 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1522 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic53 _ _ fact435 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1523 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic68 _ _ fact437 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1524 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic12 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact1525 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic4 _ _ fact1524 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))))
theorem fact1526 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact441 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1527 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic15 _ _ fact442 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Ellentuck)))
theorem fact1528 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic12 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Ellentuck)))
theorem fact1529 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact443 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact1530 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic53 _ _ fact445 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1531 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic53 _ _ fact446 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1532 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic53 _ _ fact434 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1533 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact444 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1534 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic3 _ _ fact447 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1535 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic53 _ _ fact449 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1536 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact448 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact1537 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic11 _ _ fact450 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1538 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic68 _ _ fact452 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact1539 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic68 _ _ fact451 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Ellentuck)))
theorem fact1540 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic3 _ _ fact454 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact1541 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic68 _ _ fact455 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact1542 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic67 _ _ fact433 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1543 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1544 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic69 _ _ _ fact1543 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1545 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic53 _ _ fact1544 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1546 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1547 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1548 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic31 _ _ _ fact1546 fact1547 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1549 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic28 _ _ fact1548 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1550 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic70 _ _ _ fact1549 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1551 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic53 _ _ fact1550 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1552 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1553 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact1552 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1554 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1555 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1554 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1556 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic71 _ _ _ fact1553 fact1555 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1557 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic15 _ _ fact1556 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1558 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact1559 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic70 _ _ _ fact1558 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1560 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic11 _ _ fact1559 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1561 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1562 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic18 _ _ _ fact1553 fact1543 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1563 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic69 _ _ _ fact1562 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1564 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic11 _ _ fact1563 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1565 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1566 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1567 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact1566 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1568 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1569 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic72 _ _ _ _ fact1565 fact1567 fact1568 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1570 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact1571 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ _ fact1569 fact1570 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1572 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic69 _ _ _ fact1571 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1573 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic53 _ _ fact1572 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1574 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact1567 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1575 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact1570 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1576 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact1575 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1577 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 _ _ _ fact1574 fact1576 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1578 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic69 _ _ _ fact1577 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1579 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic53 _ _ fact1578 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1580 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1581 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1582 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1583 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic73 _ _ _ _ fact1581 fact1582 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1584 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic71 _ _ _ fact1580 fact1583 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1585 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact1553 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1586 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact1555 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1587 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic71 _ _ _ fact1585 fact1586 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1588 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic74 _ _ _ fact1584 fact1587 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1589 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact1590 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact1589 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1591 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic69 _ _ _ fact1590 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1592 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic53 _ _ fact1591 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1593 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact1594 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic51 _ _ fact1546 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact1595 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic71 _ _ _ fact1593 fact1594 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1596 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic15 _ _ fact1595 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1597 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic71 _ _ _ fact1552 fact1554 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1598 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic15 _ _ fact1597 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1599 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact1562 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1600 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic69 _ _ _ fact1599 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1601 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic11 _ _ fact1600 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1602 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact1603 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact1602 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1604 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1605 : T0Space TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact1604 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1606 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic51 _ _ fact1605 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1607 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic71 _ _ _ fact1603 fact1606 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1608 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic68 _ _ fact1607 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1609 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic67 _ _ fact1544 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1610 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1611 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1610 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1612 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic53 _ _ fact1611 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1613 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1614 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1613 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1615 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1616 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1617 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact1615 fact1616 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1618 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ _ fact1617 fact1611 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1619 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic6 _ _ _ fact1614 fact1618 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1620 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1619 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1621 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic53 _ _ fact1620 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1622 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1623 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1622 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact1624 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1615 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1625 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact1624 fact1611 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1626 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic11 _ _ fact1625 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1627 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1628 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact1627 fact1616 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1629 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1610 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1630 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact1628 fact1629 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1631 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1630 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1632 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic11 _ _ fact1631 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1633 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ fact1624 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1634 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1613 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1635 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1634 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1636 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic24 _ _ _ fact1615 fact1616 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1637 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact1636 fact1629 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1638 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic53 _ _ fact1637 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1639 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic53 _ _ fact1619 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1640 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ _ fact1613 fact1625 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1641 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact1640 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1642 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic11 _ _ fact1641 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1643 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact1631 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1644 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic53 _ _ fact1643 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1645 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1615 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1646 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ fact1645 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1647 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1615 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1648 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ fact1647 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1649 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact1616 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1650 : T0Space (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic68 _ _ fact1649 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1651 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic67 _ _ fact1611 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1652 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic53 _ _ fact753 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1653 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic53 _ _ fact756 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1654 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic67 _ _ fact758 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1655 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic15 _ _ fact762 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1656 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic15 _ _ fact767 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1657 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact769 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1658 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact776 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1659 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ fact778 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1660 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic53 _ _ fact781 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1661 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic74 _ _ _ fact784 fact763 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1662 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact787 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1663 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic53 _ _ fact780 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1664 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic53 _ _ fact791 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1665 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic15 _ _ fact794 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1666 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic15 _ _ fact799 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1667 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic11 _ _ fact801 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1668 : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic67 _ _ fact802 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1669 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic67 _ _ fact803 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1670 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic53 _ _ fact807 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1671 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic67 _ _ fact808 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1672 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic67 _ _ fact753 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1673 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ _ _ fact1289 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1674 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ fact1673 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1675 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1292 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1676 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1677 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1675 fact1676 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1678 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic15 _ _ fact1677 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1679 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1678 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1680 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1676 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1681 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1680 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1682 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1683 : R0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1682 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1684 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic25 _ _ _ fact1681 fact1683 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1685 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1299 fact1684 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1686 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic68 _ _ fact1685 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1687 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic12 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1688 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1687 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1689 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ _ _ fact1305 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1690 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ fact1689 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1691 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1692 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic29 _ _ _ fact1691 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1693 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ fact1692 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1694 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1695 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1694 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1696 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1304 fact1695 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1697 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic15 _ _ fact1696 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1698 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1699 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1698 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1700 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1309 fact1699 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1701 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1700 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1702 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ _ _ fact1313 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1703 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ fact1702 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1704 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1295 fact1681 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1705 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1675 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1706 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1676 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1707 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1705 fact1706 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1708 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic74 _ _ _ fact1704 fact1707 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1709 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1684 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1710 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1318 fact1709 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1711 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1710 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1712 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact1691 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1713 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic29 _ _ _ fact1712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1714 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ fact1713 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1715 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1716 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic36 _ _ _ fact1321 fact1715 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1717 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic15 _ _ fact1716 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1718 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ _ _ fact1323 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1719 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ fact1718 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1720 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ _ _ fact1288 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1721 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ fact1720 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1722 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic67 _ _ fact1673 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1723 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1724 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic29 _ _ _ fact1723 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1725 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1724 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1726 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic27 _ _ _ fact1037 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1727 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1726 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1728 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1729 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1728 fact1060 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1730 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1729 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1731 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1732 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3044 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3043 : T2Space TopologyByExample.LongLine := propLogic3 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1731 h3044
    exact h3043
theorem fact1733 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1734 : RegularSpace TopologyByExample.LongLine :=
  propLogic25 _ _ _ fact1732 fact1733 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1735 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic25 _ _ _ fact1734 fact1733 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1736 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1730 fact1735 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1737 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic68 _ _ fact1736 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1738 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1728 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1739 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1740 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1739 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1741 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1738 fact1740 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1742 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic15 _ _ fact1741 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1743 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1744 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1042 fact1743 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1745 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic15 _ _ fact1744 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1746 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic18 _ _ _ fact1740 fact1723 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1747 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic29 _ _ _ fact1746 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1748 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1747 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1749 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1750 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1749 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1751 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1750 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1752 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1046 fact1751 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1753 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1752 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1754 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic27 _ _ _ fact1048 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1755 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1754 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1756 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact1037 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1757 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1756 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1758 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic27 _ _ _ fact1757 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1759 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1758 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1760 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1728 fact1060 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1761 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3093 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3092 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1731 h3093
    exact h3092
theorem fact1762 : NormalSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1761 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1763 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1760 fact1762 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1764 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1738 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1765 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1740 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1766 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1764 fact1765 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1767 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1763 fact1766 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1768 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic27 _ _ _ fact1756 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1769 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1768 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1770 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1728 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1771 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic25 _ _ _ fact1060 fact1770 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1772 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1771 fact1734 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1773 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1772 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1774 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic27 _ _ _ fact1056 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1775 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic53 _ _ fact1774 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1776 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic27 _ _ _ fact1055 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1777 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1776 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1778 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1042 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1779 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1778 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1780 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic26 _ _ _ fact1779 fact1738 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1781 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1780 fact1739 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1782 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic15 _ _ fact1781 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1783 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1746 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1784 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic29 _ _ _ fact1783 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1785 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact1784 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1786 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1732 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1787 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1786 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1788 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1062 fact1787 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1789 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic68 _ _ fact1788 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1790 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1061 fact1786 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1791 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic68 _ _ fact1790 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1792 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1060 fact1732 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1793 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1792 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1794 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic26 _ _ _ fact1062 fact1771 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1795 : T25Space TopologyByExample.LongLine :=
  propLogic26 _ _ _ fact1787 fact1734 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1796 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic36 _ _ _ fact1794 fact1795 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1797 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic68 _ _ fact1796 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1798 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic67 _ _ fact1724 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1799 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact690 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1800 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ fact1799 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1801 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h3176 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3176
  (by
    let X := ℕ
    let h_infinite := h3176
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1802 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1801 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1803 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h3180 : Countable ℕ := inferInstance
  let : Countable ℕ := h3180
  have h3181 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3181
  (by
    let X := ℕ
    let h_countable := h3180
    let h_infinite := h3181
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1804 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1803 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1805 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact1802 fact1804 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1806 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1805 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1807 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic11 _ _ fact1806 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1808 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic29 _ _ _ fact1807 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1809 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ fact1808 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1810 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact700 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1811 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ fact1810 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1812 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1813 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact706 fact1812 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1814 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic15 _ _ fact1813 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1815 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h3203 : Countable ℕ := inferInstance
  let : Countable ℕ := h3203
  (by
    let X := ℕ
    let h_countable := h3203
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1816 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1815 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1817 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1816 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1818 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact765 fact1817 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1819 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic15 _ _ fact1818 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1820 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact688 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1821 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1820 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1822 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1823 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1822 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1824 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact774 fact1823 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1825 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact1824 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1826 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h3224 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3224
  (by
    let X := ℕ
    let h_infinite := h3224
    exact (inferInstance))
theorem fact1827 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact1826 fact1803 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1828 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic11 _ _ fact1827 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1829 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic29 _ _ _ fact1828 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1830 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ fact1829 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1831 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact883 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1832 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ fact1831 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1833 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic12 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1834 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact721 fact1833 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1835 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic12 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1836 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact875 fact1835 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1837 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact1834 fact1836 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1838 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact884 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1839 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1838 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1840 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact699 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1841 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ fact1840 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1842 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact885 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1843 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ fact1842 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1844 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1845 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1844 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1846 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact731 fact1845 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1847 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic15 _ _ fact1846 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1848 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic12 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1849 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact705 fact1848 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1850 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic15 _ _ fact1849 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1851 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact689 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1852 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic11 _ _ fact1851 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1853 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1854 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1853 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1855 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ _ fact1854 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1856 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic36 _ _ _ fact696 fact1855 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1857 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic68 _ _ fact1856 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1858 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1859 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ fact1858 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1860 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact882 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1861 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ fact1860 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1862 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic27 _ _ _ fact890 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1863 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ fact1862 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1864 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ fact1799 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1865 : LindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact812 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1866 : SigmaCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact813 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1867 : Nonempty TopologyByExample.LongLine := by
  have h3301 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h3301
theorem fact1868 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3302 : Nonempty TopologyByExample.LongLine := condition1867
  propLogic4 _ _ fact1786 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1869 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ _ _ fact913 fact1868 fact1723 («conditional_rule.wedge-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1870 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact913 fact1868 fact901 fact1761 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1871 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact913 fact1868 fact905 fact1735 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1872 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1873 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1872 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1874 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact913 fact1868 fact906 fact1873 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1875 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact913 fact1868 fact907 fact1740 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1876 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact913 fact1868 fact911 fact1743 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1877 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic77 _ _ _ _ _ fact913 fact1868 fact1746 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1878 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact913 fact1868 fact894 fact1751 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1879 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ _ _ fact913 fact1868 fact918 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1880 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact913 fact1868 fact919 fact1762 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1881 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ _ _ fact913 fact1868 fact921 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1882 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ _ _ fact913 fact1868 fact922 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1883 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact913 fact1868 fact904 fact1734 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1884 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ _ _ fact913 fact1868 fact924 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1885 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ _ _ fact913 fact1868 fact923 («conditional_rule.wedge-separable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1886 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact913 fact1868 fact925 fact1739 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1887 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic77 _ _ _ _ _ fact913 fact1868 fact1783 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1888 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact913 fact1868 fact903 fact1733 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
