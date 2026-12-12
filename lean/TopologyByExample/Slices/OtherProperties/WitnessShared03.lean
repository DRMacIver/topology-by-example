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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.CofiniteReal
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
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.KhalimskyLine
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
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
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
public import TopologyByExample.Theorems.SpecializationPairs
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
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact2 : ¬(CompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic17 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
theorem fact5 : ¬(NormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic35 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact6 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic17 _ _ fact5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact7 : ¬(RegularSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_regularSpace
theorem fact8 : ¬(CompletelyRegularSpace TopologyByExample.AlexandroffPlank) :=
  propLogic17 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact9 : ¬(PreconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_preconnectedSpace
theorem fact10 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffPlank.not_countableChainCondition
theorem fact11 : ¬(CountablyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic17 _ _ fact4 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_firstCountableTopology
theorem fact13 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
theorem fact15 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic17 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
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
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact23 : T1Space TopologyByExample.AlexandroffPlank :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact24 : T0Space TopologyByExample.AlexandroffPlank :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact25 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic17 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact27 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact28 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic13 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact30 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact31 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact32 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact33 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic17 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact34 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact35 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact36 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact37 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic33 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact38 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact39 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic17 _ _ fact38 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact40 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact41 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact42 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic17 _ _ fact41 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact43 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact44 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact45 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact46 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact47 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact48 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact49 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact50 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic17 _ _ fact49 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact51 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact52 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact53 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic17 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact54 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact56 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic17 _ _ fact37 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact57 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact58 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact59 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact36 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact60 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact61 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact62 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact63 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact64 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic35 _ _ _ fact35 fact60 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact65 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact66 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact67 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact68 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact69 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact70 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact71 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic11 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact73 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact74 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact75 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic11 _ _ _ fact72 fact75 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact77 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact78 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact79 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact80 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact79 fact66 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact81 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ _ fact78 fact65 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact83 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact84 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact85 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact86 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition87 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h122 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h122
theorem fact88 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h123 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition87
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact89 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact90 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ fact89 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact91 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact92 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact93 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact73 fact83 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact94 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h133 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition87
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact95 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic30 _ _ _ fact73 fact94 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact96 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact97 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact98 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact67 fact66 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact99 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact100 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact101 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic36 _ _ _ fact77 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact102 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact103 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact104 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic36 _ _ _ fact79 fact65 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact105 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic36 _ _ _ fact77 fact91 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact106 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact107 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact108 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact109 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact110 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact111 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact112 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic17 _ _ fact111 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact113 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic17 _ _ fact112 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact114 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic6 _ _ _ fact110 fact113 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact115 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic17 _ _ fact114 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact116 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact117 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact118 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact119 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact120 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic12 _ _ _ fact119 fact108 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact121 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic17 _ _ fact120 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact122 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact123 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact124 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition125 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h181 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h181
theorem fact126 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h182 : Nonempty TopologyByExample.CircleTwoOrigins := condition125
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact127 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact128 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact129 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact130 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact131 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic17 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact132 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact133 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact134 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact135 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic16 _ _ _ fact134 fact118 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact136 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact137 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact138 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact139 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic6 _ _ _ fact138 fact112 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact140 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic36 _ _ _ fact117 fact121 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact141 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact142 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact143 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact33 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact144 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic29 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact145 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact50 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact146 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic30 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition147 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h224 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h224
theorem fact148 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h225 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  propLogic31 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact149 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic17 _ _ fact148 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact150 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact151 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact152 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact42 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact153 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact46 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact154 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact155 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact51 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact156 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact157 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact158 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h246 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact159 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic17 _ _ fact158 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact160 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact161 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact61 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact162 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic33 _ _ _ fact160 fact161 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact163 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h256 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  propLogic31 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact164 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact58 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact165 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact32 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact166 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact35 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact167 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h265 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact168 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h268 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  propLogic31 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact169 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h271 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  propLogic31 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact170 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic5 _ _ fact158 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact171 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact63 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact172 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h278 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition173 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h282 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h283 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h282
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h283
  have h281 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h282
    let h_nonempty := h283
    exact (inferInstance))
  exact h281
theorem fact174 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h284 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact175 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h288 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h288
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact176 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact175 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact177 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact178 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact177 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact179 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact178 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact180 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h297 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact181 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic17 _ _ fact180 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact182 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact183 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact184 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact185 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact184 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact186 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact187 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact188 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact187 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact189 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact190 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h316 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic22 _ _ _ fact175 fact189 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact191 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact192 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact193 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact194 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact193 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact195 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact196 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact197 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h331 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact198 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic17 _ _ fact197 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact199 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact200 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact199 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact201 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact202 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h341 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact203 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h346 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h346
  have h347 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h346
    let h_countable_bounded := h347
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact204 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic17 _ _ fact203 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact205 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact204 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact206 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact207 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic22 _ _ _ fact175 fact199 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact208 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact207 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact209 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact192 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact210 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact189 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact211 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h361 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact212 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h364 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact213 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h367 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact214 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact215 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact216 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact215 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact217 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h376 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition173
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact218 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact219 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact220 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact221 : R0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact222 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact223 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ fact222 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact224 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ fact223 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact225 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic6 _ _ _ fact221 fact224 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact226 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ fact225 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact227 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact228 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic24 _ _ _ fact227 fact220 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact229 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact230 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact231 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic18 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact232 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact233 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact234 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact235 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic12 _ _ _ fact233 fact219 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact236 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic6 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact237 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact238 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact239 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact231 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact240 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact241 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact235 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact242 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact243 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact235 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact244 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact245 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact246 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic6 _ _ _ fact245 fact223 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact247 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact246 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact248 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact246 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact249 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact250 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact251 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h429 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h429
  (by
    let X := ℕ
    let h_infinite := h429
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact252 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact253 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h433 : Countable ℕ := inferInstance
  let : Countable ℕ := h433
  have h434 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h434
  (by
    let X := ℕ
    let h_countable := h433
    let h_infinite := h434
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact254 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact255 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic33 _ _ _ fact252 fact254 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact256 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ fact255 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact257 : Countable (CofiniteTopology ℕ) :=
  have h440 : Countable ℕ := inferInstance
  let : Countable ℕ := h440
  (by
    let X := ℕ
    let h_countable := h440
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact258 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h443 : Countable ℕ := inferInstance
  let : Countable ℕ := h443
  (by
    let X := ℕ
    let h_countable := h443
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact259 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact260 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h446 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h446
  (by
    let X := ℕ
    let h_infinite := h446
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact261 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition262 : Nonempty (CofiniteTopology ℕ) := by
  have h448 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h448
  have h447 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h448
    exact (inferInstance))
  exact h447
theorem fact263 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h449 : Nonempty (CofiniteTopology ℕ) := condition262
  propLogic123 _ _ _ _ _ _ fact250 fact258 fact259 fact260 fact261 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact264 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ _ fact257 fact263 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact265 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h453 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h453
  (by
    let X := ℕ
    let h_infinite := h453
    exact (inferInstance))
theorem fact266 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact267 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact261 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact268 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact269 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h461 : Nonempty (CofiniteTopology ℕ) := condition262
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact270 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact271 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact272 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact265 fact253 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact273 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h470 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h470
  (by
    let X := ℕ
    let h_infinite := h470
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact274 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact275 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact276 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact277 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact278 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ _ fact276 fact277 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact279 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact280 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact281 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact282 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic36 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact283 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic24 _ _ _ fact257 fact259 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact284 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact285 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact286 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact287 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact288 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact289 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact290 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact291 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact292 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic30 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact293 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ fact292 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact294 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic33 _ _ _ fact289 fact293 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact295 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ fact294 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact296 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact297 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact298 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ _ fact289 fact291 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact299 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic18 _ _ _ fact297 fact298 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact300 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact301 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact302 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ fact301 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact303 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact304 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact305 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic13 _ _ _ fact303 fact302 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact306 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact307 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ fact306 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact308 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ fact307 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition309 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := by
  have h527 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  exact h527
theorem fact310 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h528 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := condition309
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact311 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ fact301 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact312 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ fact311 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact313 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact314 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact315 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact316 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic41 _ _ _ fact300 fact292 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact317 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic36 _ _ _ fact288 fact291 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact318 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ fact317 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact319 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic36 _ _ _ fact304 fact308 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact320 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic36 _ _ _ fact288 fact312 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact321 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact322 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic36 _ _ _ fact300 fact305 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact323 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact324 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact325 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact326 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic36 _ _ _ fact300 fact312 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact327 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact328 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
theorem fact329 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact330 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic22 _ _ _ fact327 fact329 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact331 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact330 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact332 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
theorem fact333 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact334 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact327 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact335 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact333 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
theorem fact336 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact337 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact338 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition339 : Nonempty TopologyByExample.ConcentricCircles := by
  have h573 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h573
theorem fact340 : TopologyByExample.HasClosedPoint TopologyByExample.ConcentricCircles :=
  have _h574 : Nonempty TopologyByExample.ConcentricCircles := condition339
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConcentricCircles)))
theorem fact341 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact333 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact342 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact327 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact343 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact344 : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
theorem fact345 : ¬(LocallyPathConnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact344 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact346 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic36 _ _ _ fact327 fact335 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)))
theorem fact347 : NormalSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConcentricCircles)))
theorem fact348 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact349 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic13 _ _ _ fact343 fact341 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact350 : WeaklyLocallyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact327 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact351 : RegularSpace TopologyByExample.ConcentricCircles :=
  propLogic11 _ _ _ fact329 fact350 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact352 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact333 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact353 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic17 _ _ fact352 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact354 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)))
theorem fact355 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic16 _ _ _ fact354 fact334 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact356 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact357 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
theorem fact358 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic17 _ _ fact357 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact359 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact360 : T25Space TopologyByExample.ConcentricCircles :=
  propLogic16 _ _ _ fact356 fact351 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact361 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic35 _ _ _ fact356 fact359 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
theorem fact362 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact363 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact364 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic18 _ _ _ fact362 fact363 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact365 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic17 _ _ fact363 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact366 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact367 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact368 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic24 _ _ _ fact366 fact367 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact369 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact370 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic5 _ _ fact369 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact371 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic17 _ _ fact370 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact372 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic18 _ _ _ fact368 fact371 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact373 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact374 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact375 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic11 _ _ _ fact362 fact374 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact376 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic30 _ _ _ fact375 fact363 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact377 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact378 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ _ fact374 fact369 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact379 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic18 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact380 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact381 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic5 _ _ fact372 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact382 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic5 _ _ fact369 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact383 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic5 _ _ fact373 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact384 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact385 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic5 _ _ fact376 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact386 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact387 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic15 _ _ _ fact377 fact386 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact388 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic16 _ _ _ fact386 fact375 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact389 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact390 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h655 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h655
  have h656 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h655
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h656
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h655
    let h_infinite := h656
    exact (Infinite.not_finite))
theorem fact391 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact389 fact390 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact392 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact393 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact394 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact390 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact395 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact389 fact394 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact396 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h667 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h667
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h667
    exact (not_countable))
theorem fact397 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact389 fact396 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact398 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic8 _ _ _ fact389 fact396 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact399 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact400 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact399 fact391 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact401 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact402 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact403 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ fact398 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact404 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact398 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact405 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact406 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact407 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact408 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact409 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact395 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact410 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact411 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact412 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ _ fact411 fact396 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact413 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact414 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact401 fact391 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact415 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact416 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact411 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact417 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact418 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact417 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact419 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic15 _ _ _ fact392 fact416 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact420 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact421 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact422 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic16 _ _ _ fact416 fact410 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact423 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition424 : Nonempty (WithDiscreteTopology ℝ) := by
  have h724 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h724
  have h725 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h724
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h725
  have h723 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h724
    let h_infinite := h725
    exact (inferInstance))
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition425 : Nonempty (WithTopology Bool ⊤) := by
  have h728 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h728
  have h727 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h728
    exact (inferInstance))
  exact h727
theorem fact426 : ¬(CompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h726 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h729 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic78 _ _ _ fact391 («conditional_rule.product-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact427 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact428 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact429 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact428 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact430 : CompletelyRegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic11 _ _ _ fact393 fact429 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact431 : ¬(PreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h739 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h740 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic78 _ _ _ fact395 («conditional_rule.product-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact432 : ¬(CountablyCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h743 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic49 _ _ fact400 («conditional_rule.product-countably-compact-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact433 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact434 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact435 : FirstCountableTopology TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic11 _ _ _ fact402 fact434 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact436 : ¬(LindelofSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h751 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic49 _ _ fact404 («conditional_rule.product-lindelof-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact437 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact438 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact437 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact439 : LocallyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic11 _ _ _ fact406 fact438 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact440 : LocallyPathConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic11 _ _ _ fact407 fact437 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact441 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact442 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact443 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h768 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h768
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h768
    exact (not_subsingleton X))
theorem fact444 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ _ fact442 fact443 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact445 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact441 fact444 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact446 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact445 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact447 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h772 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h773 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic79 _ _ _ fact446 («conditional_rule.product-metrizable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact448 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact449 : ParacompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic110 _ _ _ fact408 fact448 («conditional_rule.product-paracompact-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact450 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h779 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h780 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic78 _ _ _ fact409 («conditional_rule.product-path-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact451 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact452 : RegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic11 _ _ _ fact410 fact451 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact453 : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h787 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic49 _ _ fact412 («conditional_rule.product-second-countable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact454 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h790 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic49 _ _ fact413 («conditional_rule.product-separable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact455 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h793 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h794 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic78 _ _ _ fact415 («conditional_rule.product-sigma-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact456 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic36 _ _ _ fact427 fact443 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact457 : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h799 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h800 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic79 _ _ _ fact456 («conditional_rule.product-t0» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact458 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact456 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact459 : ¬(T1Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h805 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h806 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic79 _ _ _ fact458 («conditional_rule.product-t1» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact460 : ¬(T2Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h809 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h810 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic79 _ _ _ fact445 («conditional_rule.product-t2» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact461 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact462 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic33 _ _ _ fact427 fact443 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact463 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic36 _ _ _ fact461 fact462 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact464 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h819 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h820 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic79 _ _ _ fact463 («conditional_rule.product-totally-disconnected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact465 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact445 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact466 : ¬(TotallySeparatedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h825 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h826 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic79 _ _ _ fact465 («conditional_rule.product-totally-separated» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact467 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact445 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact468 : ¬(T25Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h831 : Nonempty (WithDiscreteTopology ℝ) := condition424
  have _h832 : Nonempty (WithTopology Bool ⊤) := condition425
  propLogic79 _ _ _ fact467 («conditional_rule.product-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact469 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact470 : WeaklyLocallyCompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic11 _ _ _ fact423 fact469 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact471 : ZeroDimensionalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic11 _ _ _ fact392 fact428 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact472 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact473 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic17 _ _ fact472 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact474 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact475 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic17 _ _ fact474 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact476 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact477 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact476 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact478 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact479 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact480 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact481 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic17 _ _ fact480 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact482 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact483 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic5 _ _ fact479 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact484 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic5 _ _ fact480 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact485 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic18 _ _ _ fact476 fact484 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact486 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic5 _ _ fact485 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact487 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact488 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic5 _ _ fact478 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact489 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic17 _ _ fact488 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact490 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic5 _ _ fact483 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact491 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact492 : T0Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact493 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic15 _ _ _ fact476 fact492 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact494 : T2Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact493 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact495 : T25Space TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact493 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact496 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact497 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h874 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h874
  have h875 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h874
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h875
  have h876 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h874
    let h_nontrivial := h875
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h876
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h874
    let h_nontrivial := h875
    let h_nonempty := h876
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
  propLogic17 _ _ fact501 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact503 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact500 fact502 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact504 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h886 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h886
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h886
    exact (not_countable))
theorem fact505 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ _ fact497 fact504 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact506 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact507 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact508 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic19 _ _ fact497 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact509 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact496 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact510 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition511 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h898 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h898
theorem fact512 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h899 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition511
  propLogic22 _ _ _ fact498 fact510 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact513 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact514 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact513 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact515 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact496 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact516 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact515 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact517 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact497 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact518 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic55 _ _ _ _ _ fact498 fact517 fact509 fact504 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact519 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ fact518 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact520 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact521 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact499 fact502 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact522 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ fact521 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact523 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact524 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact523 fact503 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact525 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact517 fact504 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact526 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact505 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact527 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact498 fact499 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact528 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic36 _ _ _ fact496 fact508 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact529 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact528 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact530 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact518 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact531 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact518 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact532 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact503 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact533 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition534 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h942 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h942
theorem fact535 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h943 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition534
  propLogic17 _ _ fact533 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact536 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact537 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
theorem fact538 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic18 _ _ _ fact536 fact537 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact539 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact540 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact541 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact540 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact542 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic5 _ _ fact539 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact543 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic17 _ _ fact542 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact544 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic18 _ _ _ fact540 fact543 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact545 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact546 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact547 : LindelofSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact546 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact548 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ _ fact547 fact538 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact549 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact550 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic17 _ _ fact549 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact551 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic17 _ _ fact550 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact552 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic18 _ _ _ fact540 fact542 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact553 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic5 _ _ fact552 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact554 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact555 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic17 _ _ fact554 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact556 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic5 _ _ fact544 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact557 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic2 _ _ fact541 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact558 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic5 _ _ fact545 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact559 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic17 _ _ fact558 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact560 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact561 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact560 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact562 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic15 _ _ _ fact540 fact561 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact563 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact562 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact564 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic16 _ _ _ fact561 fact557 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact565 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ _ fact557 fact535 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact566 : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.arcConnectedSpace
theorem fact567 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) := TopologyByExample.FiniteSupportSequences.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition568 : Nonempty TopologyByExample.FiniteSupportSequences := by
  have h990 : Nonempty TopologyByExample.FiniteSupportSequences := inferInstance
  exact h990
theorem fact569 : ¬(BaireSpace TopologyByExample.FiniteSupportSequences) :=
  have _h991 : Nonempty TopologyByExample.FiniteSupportSequences := condition568
  propLogic17 _ _ fact567 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact570 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.metrizableSpace
theorem fact571 : RegularSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact572 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic6 _ _ _ fact571 fact569 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact573 : ¬(CompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic17 _ _ fact572 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact574 : PerfectlyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact575 : CompletelyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact574 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact576 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact566 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact577 : PreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact576 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact578 : FirstCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact579 : T2Space TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact580 : T1Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact581 : TopologyByExample.HasClosedPoint TopologyByExample.FiniteSupportSequences :=
  have _h1014 : Nonempty TopologyByExample.FiniteSupportSequences := condition568
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact582 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteSupportSequences) :=
  propLogic17 _ _ fact567 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact583 : SigmaCompactSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
theorem fact584 : LindelofSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact583 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact585 : ParacompactSpace TopologyByExample.FiniteSupportSequences :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact586 : NormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic11 _ _ _ fact585 fact579 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact587 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportSequences :=
  propLogic16 _ _ _ fact570 fact584 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact588 : SecondCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic22 _ _ _ fact570 fact587 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact589 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ fact572 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact590 : ¬(Subsingleton TopologyByExample.FiniteSupportSequences) :=
  have _h1031 : Nonempty TopologyByExample.FiniteSupportSequences := condition568
  propLogic5 _ _ fact582 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact591 : T0Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact592 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic36 _ _ _ fact577 fact590 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact593 : ¬(TotallySeparatedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ fact592 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact594 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic13 _ _ _ fact571 fact569 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact595 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic35 _ _ _ fact591 fact593 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact596 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact597 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact598 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic18 _ _ _ fact596 fact597 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact599 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic17 _ _ fact597 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact600 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact601 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact600 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact602 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact603 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact602 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact604 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact605 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact606 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact596 fact605 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact607 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic30 _ _ _ fact606 fact597 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact608 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic8 _ _ _ fact605 fact604 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact609 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic18 _ _ _ fact600 fact608 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact610 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact609 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact611 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact604 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact612 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact613 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact604 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact614 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact615 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact607 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact616 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact612 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact617 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact596 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact618 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ fact612 fact617 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact619 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic15 _ _ _ fact600 fact616 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact620 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic16 _ _ _ fact616 fact606 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact621 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact622 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact621 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact623 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic17 _ _ fact622 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact624 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic17 _ _ fact623 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact625 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact626 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact627 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic17 _ _ fact626 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact628 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic30 _ _ _ fact625 fact627 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact629 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact630 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic17 _ _ fact626 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact631 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic30 _ _ _ fact629 fact630 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact632 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact633 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact634 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact633 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact635 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact636 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact637 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic17 _ _ fact636 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact638 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact639 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact638 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
theorem fact640 : LindelofSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact638 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Gao.Space)))
theorem fact641 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
theorem fact642 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact643 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact621 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact644 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact635 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact645 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic13 _ _ _ fact644 fact643 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact646 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic17 _ _ fact645 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact647 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact632 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact648 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact622 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact649 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact638 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact650 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact649 fact622 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact651 : TopologicalSpace.SeparableSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact638 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Gao.Space)))
theorem fact652 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact653 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact635 fact643 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact654 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic13 _ _ _ fact642 fact637 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact655 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact645 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact656 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact645 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact657 : WeaklyLocallyCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact641 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact658 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact642 fact626 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact659 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact660 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact661 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact662 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact661 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact663 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact664 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact663 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact665 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic11 _ _ _ fact662 fact664 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact666 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact667 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact666 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact668 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact669 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact670 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact661 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact671 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact672 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact661 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact673 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact672 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact674 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact661 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact675 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact674 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition676 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1156 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1156
theorem fact677 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1157 : Nonempty (Set.Ico (0 : ℝ) 1) := condition676
  propLogic4 _ _ fact675 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact678 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact660 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact679 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact680 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact668 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact681 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact679 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact682 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact669 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact683 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact682 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact684 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact663 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact685 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact661 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact686 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1174 : Nonempty (Set.Ico (0 : ℝ) 1) := condition676
  propLogic5 _ _ fact671 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact687 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact675 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact688 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35 _ _ _ fact666 fact686 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact689 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic17 _ _ fact688 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact690 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact689 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact691 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact673 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact692 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic36 _ _ _ fact667 fact678 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact693 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact694 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact695 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact696 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact697 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ fact696 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact698 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact695 fact697 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact699 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic33 _ _ _ fact693 fact698 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact700 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ fact699 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact701 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic30 _ _ _ fact693 fact697 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact702 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact703 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ _ fact693 fact702 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact704 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact705 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact704 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition706 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1205 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1205
theorem fact707 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1206 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition706
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact708 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic30 _ _ _ fact694 fact699 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact709 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact710 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact703 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact711 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ fact710 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact712 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact713 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact700 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact714 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic143 _ _ _ _ fact694 fact704 fact711 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact715 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact716 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic35 _ _ _ fact712 fact702 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact717 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ fact716 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact718 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact703 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact719 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic13 _ _ _ fact694 fact701 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact720 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic36 _ _ _ fact709 fact696 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact721 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact722 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact721 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition723 : Nonempty TopologyByExample.ContinuumCube := by
  have h1235 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1235
theorem fact724 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1236 : Nonempty TopologyByExample.ContinuumCube := condition723
  propLogic4 _ _ fact722 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact725 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic84 _ _ _ fact724 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact726 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact727 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact726 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact728 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic17 _ _ fact727 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact729 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact728 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact730 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic138 _ _ _ fact725 fact729 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact731 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact732 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact731 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact733 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic138 _ _ _ fact725 fact732 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact734 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact735 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact736 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic33 _ _ _ fact734 fact735 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact737 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact736 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact738 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic17 _ _ fact737 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact739 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact738 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact740 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic138 _ _ _ fact725 fact739 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact741 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact742 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact743 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact744 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact745 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact742 fact744 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact746 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic135 _ _ _ fact725 fact745 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact747 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact748 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic72 _ _ fact747 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact749 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic73 _ _ _ _ fact741 fact722 fact748 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact750 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact749 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact751 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic138 _ _ _ fact725 fact750 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact752 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact726 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact753 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact725 fact752 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact754 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact737 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact755 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact725 fact754 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact756 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact755 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact757 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic22 _ _ _ fact741 fact721 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact758 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact759 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact758 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact760 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact757 fact759 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact761 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact725 fact760 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact762 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact731 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact763 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact762 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact764 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact725 fact763 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact765 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact749 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact766 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact765 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact767 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact725 fact766 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact768 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact769 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact770 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact768 fact769 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact771 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact725 fact770 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact772 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact773 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact772 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact774 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact725 fact773 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact775 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact727 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact776 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact725 fact775 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact777 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic60 _ _ fact725 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact778 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact777 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact779 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact780 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact781 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact779 fact780 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact782 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact725 fact781 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact783 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic6 _ _ _ fact782 fact755 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact784 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact783 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact785 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact786 : T1Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact785 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition787 : Nonempty TopologyByExample.Helly.Space := by
  have h1337 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1337
theorem fact788 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1338 : Nonempty TopologyByExample.Helly.Space := condition787
  propLogic4 _ _ fact786 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact789 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic84 _ _ _ fact788 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact790 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact728 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact791 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic138 _ _ _ fact789 fact790 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact792 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact793 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact792 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact794 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic138 _ _ _ fact789 fact793 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact795 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact738 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact796 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic138 _ _ _ fact789 fact795 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact797 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact798 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact797 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact799 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact798 fact744 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact800 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic135 _ _ _ fact789 fact799 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact801 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact802 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact803 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact804 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact802 fact803 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact805 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic135 _ _ _ fact789 fact804 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact806 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact726 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact807 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact789 fact806 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact808 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact809 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact808 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact810 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact809 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact811 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact812 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact811 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact813 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact810 fact812 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact814 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact789 fact813 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact815 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact809 fact811 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact816 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact789 fact815 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact817 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact737 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact818 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact789 fact817 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact819 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic17 _ _ fact818 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact820 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic22 _ _ _ fact797 fact785 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact821 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact820 fact759 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact822 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact789 fact821 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact823 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic5 _ _ fact792 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact824 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact823 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact825 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact789 fact824 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact826 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact827 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic5 _ _ fact826 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact828 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic78 _ _ _ fact827 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact829 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact789 fact828 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact830 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact831 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact830 fact769 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact832 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact789 fact831 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact833 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact802 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact834 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact833 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact835 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic16 _ _ _ fact834 fact798 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact836 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact835 fact743 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact837 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact789 fact836 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact838 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact727 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact839 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic139 _ _ _ fact789 fact838 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact840 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic60 _ _ fact789 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact841 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact840 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact842 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact797 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact843 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic77 _ _ _ fact842 fact780 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact844 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic136 _ _ _ fact789 fact843 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact845 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic6 _ _ _ fact844 fact818 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact846 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact845 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact847 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition848 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h1440 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h1440
theorem fact849 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h1441 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition848
  propLogic4 _ _ fact847 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact850 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact851 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact852 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact851 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact853 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact854 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic36 _ _ _ fact852 fact853 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact855 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic106 _ _ _ _ fact850 fact847 fact854 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact856 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic17 _ _ fact855 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact857 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic57 _ _ _ fact849 fact856 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact858 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact847 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact859 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact860 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact859 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact861 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact862 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic5 _ _ fact861 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact863 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ _ fact860 fact862 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact864 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic18 _ _ _ fact858 fact863 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact865 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic57 _ _ _ fact849 fact864 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact866 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact867 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic56 _ _ _ fact849 fact866 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact868 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic56 _ _ _ fact849 fact852 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact869 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic57 _ _ _ fact849 fact853 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact870 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact859 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact871 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic58 _ _ _ fact849 fact870 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact872 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic24 _ _ _ fact850 fact847 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact873 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic30 _ _ _ fact872 fact862 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact874 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic41 _ _ _ fact866 fact873 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact875 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact849 fact874 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact876 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact850 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact877 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic35 _ _ _ fact876 fact854 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact878 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact849 fact877 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact879 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic17 _ _ fact878 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact880 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact849 fact855 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact881 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact849 fact873 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact882 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact849 fact854 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact883 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic5 _ _ fact853 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact884 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact849 fact883 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact885 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact850 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact886 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic58 _ _ _ fact849 fact885 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact887 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic24 _ _ _ fact851 fact850 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact888 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic58 _ _ _ fact849 fact887 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact889 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ fact849 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact890 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact891 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact851 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact892 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic58 _ _ _ fact849 fact891 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact893 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic6 _ _ _ fact892 fact878 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact894 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ fact849 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact895 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic17 _ _ fact894 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact896 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic5 _ _ fact893 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact897 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic5 _ _ fact893 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact898 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ fact849 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact899 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact900 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact899 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact901 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact902 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact899 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact903 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact904 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact903 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact905 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact906 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact905 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact907 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact908 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic24 _ _ _ fact448 fact442 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact909 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact910 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact911 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact912 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact913 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ fact912 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact914 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ fact913 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact915 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact916 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact917 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic24 _ _ _ fact915 fact916 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact918 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact919 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic33 _ _ _ fact917 fact918 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact920 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ fact919 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact921 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact922 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact921 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact923 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact911 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact924 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ _ fact917 fact923 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact925 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ _ fact922 fact924 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact926 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact927 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact928 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact929 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact930 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact931 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact932 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact933 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact932 fact919 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact934 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ fact933 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact935 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic24 _ _ _ fact915 fact930 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact936 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact920 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact937 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic35 _ _ _ fact929 fact919 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact938 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact939 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact913 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact940 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact941 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic36 _ _ _ fact915 fact923 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact942 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic41 _ _ _ fact921 fact941 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact943 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact941 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact944 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact933 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact945 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact931 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact946 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic36 _ _ _ fact915 fact928 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact947 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact948 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact947 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact949 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact950 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact949 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact951 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact952 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact951 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact953 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic32 _ _ fact952 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact954 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact955 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1622 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1621 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact954 h1622
    exact h1621
theorem fact956 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact955 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition957 : Nonempty TopologyByExample.OmegaOne := by
  have h1624 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1624
theorem fact958 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1625 : Nonempty TopologyByExample.OmegaOne := condition957
  propLogic4 _ _ fact956 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact959 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact960 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ _ fact952 fact947 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact961 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact960 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact962 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact963 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1636 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1635 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic16 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact954 fact952 h1636
    exact h1635
theorem fact964 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic32 _ _ fact963 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact965 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact960 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact966 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact965 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact967 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact968 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic32 _ _ fact967 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact969 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact947 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact970 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact969 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact971 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact956 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition972 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := by
  have h1652 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1652
theorem fact973 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1653 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := condition972
  propLogic112 _ _ fact971 («conditional_rule.closed-extension-not-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact974 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic17 _ _ fact973 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition975 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h1658 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1658
theorem fact976 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1659 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition975
  propLogic31 _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact977 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic17 _ _ fact976 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact978 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact963 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact979 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact978 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact980 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ fact979 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact981 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact982 : ExtremallyDisconnected (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact981 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact983 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact984 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact983 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact985 : FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ fact984 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact986 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact960 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact987 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact986 («conditional_rule.closed-extension-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact988 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact989 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact988 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact990 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1686 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition975
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact991 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic17 _ _ fact990 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact992 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1690 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition975
  propLogic31 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact993 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact994 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact993 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact995 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic17 _ _ fact994 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact996 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact995 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact997 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact996 («conditional_rule.closed-extension-second-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact998 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.closed-extension-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact999 : SeqCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ fact978 («conditional_rule.closed-extension-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1000 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact947 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1001 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact1000 («conditional_rule.closed-extension-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1002 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1003 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1002 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1004 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1003 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1005 : T0Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ fact1004 («conditional_rule.closed-extension-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1006 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1715 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition975
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1007 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1718 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition975
  propLogic31 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1008 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1721 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition975
  propLogic31 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1009 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic5 _ _ fact990 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1010 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact947 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1011 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact1010 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1012 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1730 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition975
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1013 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1014 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic3 _ _ fact234 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1015 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1016 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1017 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic1 _ _ fact236 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1018 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic1 _ _ fact237 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1019 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1020 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic1 _ _ fact241 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1021 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic3 _ _ fact242 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1022 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1023 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic3 _ _ fact244 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1024 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1025 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1026 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact1027 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1026 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact1028 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1029 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact1028 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact1030 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1031 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1032 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact1031 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1033 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1772 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1773 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1772
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1773
  (by
    let X := ℝ
    let h_continuum := h1772
    let h_uncountable := h1773
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1034 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic36 _ _ _ fact1032 fact1033 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1035 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic43 _ _ _ _ _ fact1027 fact1029 fact1030 fact1034 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact1036 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic17 _ _ fact1035 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact1037 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic1 _ _ fact1036 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1038 : Nonempty (CofiniteTopology ℝ) := by
  have h1780 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1781 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1780
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1781
  have h1782 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1780
    let h_uncountable := h1781
    exact (inferInstance))
  let : Infinite ℝ := h1782
  have h1779 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1780
    let h_uncountable := h1781
    let h_infinite := h1782
    exact (inferInstance))
  exact h1779
theorem fact1039 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1783 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1040 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1041 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1042 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h1791 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1792 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1791
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1792
  have h1793 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1791
    let h_uncountable := h1792
    exact (inferInstance))
  let : Infinite ℝ := h1793
  (by
    let X := ℝ
    let h_continuum := h1791
    let h_uncountable := h1792
    let h_infinite := h1793
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1043 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic144 _ _ fact1042 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1044 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic1 _ _ fact1033 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1045 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1046 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1047 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1048 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1047 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1049 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h1807 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1807
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact1050 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact1049 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1051 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1050 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1052 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1811 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1053 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1054 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1055 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1818 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1056 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1821 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1057 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact1033 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1058 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic1 _ _ fact1057 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1059 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1028 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1060 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1061 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1062 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1030 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1063 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1062 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1064 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1838 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1065 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1841 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1066 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1844 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1067 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1847 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1068 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1850 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1069 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1070 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1855 : Nonempty (CofiniteTopology ℝ) := condition1038
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1071 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1072 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1071 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1073 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h1860 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h1860
theorem fact1074 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1861 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1073
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1075 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1076 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1077 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic3 _ _ fact1076 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1078 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1079 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1080 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1081 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic3 _ _ fact1080 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1082 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1083 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1082 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1084 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1876 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1073
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1085 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1086 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1087 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1883 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1073
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1088 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1886 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1073
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1089 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1090 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic17 _ _ fact1089 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1091 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1090 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1092 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1089 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1093 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1094 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1095 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1096 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1097 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic3 _ _ fact1096 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1098 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1903 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1073
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1099 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1906 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1073
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1100 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1909 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1073
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1101 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1102 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1103 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic17 _ _ fact1102 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1104 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1103 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1105 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h1918 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h1918
theorem fact1106 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1919 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1107 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1108 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1109 : Nonempty TopologyByExample.LongRay := by
  have h1927 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1927
theorem fact1110 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1928 : Nonempty TopologyByExample.LongRay := condition1109
  propLogic7 _ _ fact749 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1111 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1110 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1112 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1113 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1114 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1115 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1114 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1116 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1115 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1117 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1118 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1117 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1119 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1118 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1120 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1116 fact1119 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1121 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1120 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1122 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1115 fact1118 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1123 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1122 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1124 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1952 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1125 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1126 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1127 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1959 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1128 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1962 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1129 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1130 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact1129 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1131 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic17 _ _ fact1130 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1132 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1970 : Nonempty TopologyByExample.ContinuumCube := condition723
  propLogic7 _ _ fact1131 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1133 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1132 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1134 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1975 : Nonempty TopologyByExample.ContinuumCube := condition723
  propLogic7 _ _ fact1130 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1135 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1134 («conditional_rule.open-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1136 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1137 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1138 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1139 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1987 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1986 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1138 h1987
    exact h1986
theorem fact1140 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1141 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1140 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1142 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact722 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1143 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact1141 fact1142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1144 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1143 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1145 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1995 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1146 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1998 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1147 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2001 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1148 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2004 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1149 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2007 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1150 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1151 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2012 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1105
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1152 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1153 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1154 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1155 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1154 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1156 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic33 _ _ _ fact1153 fact1155 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1157 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1158 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1159 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1160 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1161 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1160 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1162 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1159 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1163 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic35 _ _ _ fact1161 fact1162 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1164 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic17 _ _ fact1163 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1165 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1166 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1165 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1167 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1166 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1168 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1158 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1169 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1168 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1170 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1152 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1171 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1153 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1172 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2039 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2039
theorem fact1173 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2040 : Nonempty TopologyByExample.PosetTwoZeros := condition1172
  propLogic22 _ _ _ fact1158 fact1171 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1174 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1157 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1175 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1160 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1176 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1165 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1177 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1152 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1178 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic17 _ _ fact1162 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1179 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1180 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic24 _ _ _ fact1179 fact1166 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1181 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1180 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1182 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic24 _ _ _ fact1160 fact1170 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1183 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1160 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1184 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic24 _ _ _ fact1158 fact1153 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1185 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1158 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1186 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic61 _ _ _ _ fact1160 fact1179 fact1162 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1187 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1174 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1188 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1187 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1189 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1158 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1190 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic36 _ _ _ fact1176 fact1162 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1191 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1192 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic17 _ _ fact1191 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1193 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1194 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic17 _ _ fact1193 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1195 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1196 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1197 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1196 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1198 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1199 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic17 _ _ fact1198 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1200 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1201 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic17 _ _ fact1191 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1202 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1203 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1204 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1203 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1205 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2087 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2087
theorem fact1206 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2088 : Nonempty TopologyByExample.RealsContinuumPower := condition1205
  propLogic4 _ _ fact1204 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1207 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1195 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1208 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic30 _ _ _ fact1207 fact1193 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1209 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1210 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1209 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1211 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1200 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1212 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1202 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1213 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic6 _ _ _ fact1203 fact1193 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1214 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1194 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1215 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1202 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1216 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1217 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic6 _ _ _ fact1203 fact1211 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1218 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1204 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1219 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic36 _ _ _ fact1197 fact1201 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1220 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic5 _ _ fact1219 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1221 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic16 _ _ _ fact1218 fact1207 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1222 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic36 _ _ _ fact1210 fact1213 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1223 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2120 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2120
  have h2121 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2120
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2121
  have h2122 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2122
  have h2123 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2123
  have h2124 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2120
    let h_nonempty := h2121
    let h_no_bot := h2122
    let h_countable := h2123
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2120
    let h_nonempty := h2121
    let h_no_bot := h2122
    let h_countable := h2123
    let h_countable_coinitial := h2124
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1224 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic17 _ _ fact1223 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1225 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1226 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1225 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1227 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1225 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1228 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1229 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2136 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2136
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2136
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1230 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic18 _ _ _ fact1228 fact1229 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1231 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic36 _ _ _ fact1227 fact1230 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1232 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic17 _ _ fact1231 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1233 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2141 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2141
  (by
    let X := ℕᵒᵈ
    let h_countable := h2141
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1234 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2143 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2143
  have h2144 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2143
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2144
  have h2145 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2145
  have h2146 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2146
  have h2147 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2143
    let h_nonempty := h2144
    let h_no_bot := h2145
    let h_countable := h2146
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2143
    let h_nonempty := h2144
    let h_no_bot := h2145
    let h_countable := h2146
    let h_countable_coinitial := h2147
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1235 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1234 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1236 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2151 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2151
  have h2152 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2151
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2151
    let h_countable_cofinal_below := h2152
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1237 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1225 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1238 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1237 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1239 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1226 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1240 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1235 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1241 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic24 _ _ _ fact1233 fact1236 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1242 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1225 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1243 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1244 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic36 _ _ _ fact1238 fact1240 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1245 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1246 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1247 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic18 _ _ _ fact1245 fact1246 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1248 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1249 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1250 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1245 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1251 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1250 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1252 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic11 _ _ _ fact1249 fact1251 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1253 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1254 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic17 _ _ fact1253 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1255 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1256 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic17 _ _ fact1255 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1257 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1258 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic145 _ _ _ _ fact1257 fact1250 fact1256 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1259 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1250 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1260 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic22 _ _ _ fact1252 fact1259 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1261 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1252 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1262 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic24 _ _ _ fact1257 fact1261 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1263 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact1248 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1264 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic18 _ _ _ fact1262 fact1263 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1265 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic22 _ _ _ fact1257 fact1250 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1266 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1265 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1267 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1260 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1268 : Finite Prop := inferInstance
theorem fact1269 : AlexandrovDiscrete Prop :=
  propLogic4 _ _ fact1268 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1270 : CompactSpace Prop :=
  propLogic4 _ _ fact1268 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1271 : CompletelyNormalSpace Prop := inferInstance
theorem fact1272 : T0Space Prop := inferInstance
theorem fact1273 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1274 : ¬(R0Space Prop) :=
  propLogic33 _ _ _ fact1272 fact1273 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1275 : ¬(RegularSpace Prop) :=
  propLogic5 _ _ fact1274 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1276 : ¬(CompletelyRegularSpace Prop) :=
  propLogic17 _ _ fact1275 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1277 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1278 : PreconnectedSpace Prop :=
  propLogic4 _ _ fact1277 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1279 : CountablyCompactSpace Prop :=
  propLogic2 _ _ fact1270 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact1280 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic2 _ _ fact1279 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact1281 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact1268 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1282 : FirstCountableTopology Prop :=
  propLogic4 _ _ fact1281 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1283 : LindelofSpace Prop :=
  propLogic4 _ _ fact1281 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact1284 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1285 : LocallyConnectedSpace Prop :=
  propLogic4 _ _ fact1284 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1286 : ¬(T2Space Prop) :=
  propLogic5 _ _ fact1273 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1287 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic17 _ _ fact1286 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1288 : NormalSpace Prop :=
  propLogic2 _ _ fact1271 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1289 : TopologyByExample.PSpace Prop :=
  propLogic2 _ _ fact1269 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact1290 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic17 _ _ fact1274 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1291 : TopologyByExample.ScatteredSpace Prop :=
  propLogic22 _ _ _ fact1268 fact1272 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact1292 : TopologicalSpace.SeparableSpace Prop :=
  propLogic2 _ _ fact1281 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact1293 : SeqCompactSpace Prop :=
  propLogic24 _ _ _ fact1270 fact1291 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Prop)))
theorem fact1294 : SigmaCompactSpace Prop :=
  propLogic2 _ _ fact1270 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact1295 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic5 _ _ fact1273 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1296 : ¬(TotallySeparatedSpace Prop) :=
  propLogic5 _ _ fact1286 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1297 : ¬(T25Space Prop) :=
  propLogic5 _ _ fact1286 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1298 : WeaklyLocallyCompactSpace Prop :=
  propLogic2 _ _ fact1270 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact1299 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic35 _ _ _ fact1272 fact1296 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1300 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact33 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1301 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact731 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1302 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact39 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1303 : ¬(PreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2259 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  have _h2260 : Nonempty TopologyByExample.ContinuumCube := condition723
  propLogic31 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1304 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact42 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1305 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact742 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1306 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic77 _ _ _ fact44 fact1305 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1307 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact749 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1308 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1309 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1308 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1310 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic77 _ _ _ fact51 fact1309 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1311 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact48 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1312 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact49 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1313 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic77 _ _ _ fact54 fact757 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1314 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2283 : Nonempty TopologyByExample.AttachedDispersionFan := condition147
  have _h2284 : Nonempty TopologyByExample.ContinuumCube := condition723
  propLogic31 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1315 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1316 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact38 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1317 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact765 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1318 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic77 _ _ _ fact57 fact768 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1319 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact58 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1320 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact32 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1321 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ fact63 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1322 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic78 _ _ _ fact66 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1323 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic79 _ _ _ fact1194 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1324 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic77 _ _ _ fact76 fact1195 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1325 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2307 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition87
  have _h2308 : Nonempty TopologyByExample.RealsContinuumPower := condition1205
  propLogic31 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1326 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic78 _ _ _ fact80 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1327 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic79 _ _ _ fact1202 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1328 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic79 _ _ _ fact1208 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1329 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic77 _ _ _ fact92 fact1210 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1330 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic78 _ _ _ fact93 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1331 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic79 _ _ _ fact1193 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1332 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2323 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition87
  have _h2324 : Nonempty TopologyByExample.RealsContinuumPower := condition1205
  propLogic31 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1333 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic79 _ _ _ fact1214 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1334 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic77 _ _ _ fact96 fact1207 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1335 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic79 _ _ _ fact1215 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1336 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic77 _ _ _ fact97 fact1216 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1337 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic78 _ _ _ fact98 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1338 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic78 _ _ _ fact65 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1339 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic78 _ _ _ fact104 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1340 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1341 : ¬(Finite ℕ) :=
  have h2344 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2344
  (by
    let X := ℕ
    let h_infinite := h2344
    exact (Infinite.not_finite))
theorem fact1342 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact1340 fact1341 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact1343 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact1342 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1344 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1345 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h2349 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h2348 : CompletelyNormalSpace (ℕ → Bool) := propLogic4 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact1344 h2349
    exact h2348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1346 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2352 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h2351 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1340 h2352
    exact h2351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1347 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h2353 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h2350 : CompletelyNormalSpace ℕ := propLogic4 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1346 h2353
    exact h2350
theorem fact1348 : CompletelyNormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1345 fact1347 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1349 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact1350 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact1349 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact1351 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact1350 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact1352 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1351 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact1353 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact1354 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact1353 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact1355 : CompletelyRegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1352 fact1354 («conditional_rule.sum-completely-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1356 : Nonempty (ℕ → Bool) := by
  have h2369 : Nonempty (ℕ → Bool) := inferInstance
  exact h2369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1357 : Nonempty ℕ := by
  have h2372 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2372
  have h2371 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2372
    exact (inferInstance))
  exact h2371
theorem fact1358 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2370 : Nonempty (ℕ → Bool) := condition1356
  have _h2373 : Nonempty ℕ := condition1357
  propLogic31 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1359 : Countable ℕ :=
  have h2379 : Countable ℕ := inferInstance
  let : Countable ℕ := h2379
  (by
    let X := ℕ
    let h_countable := h2379
    exact (inferInstance))
theorem fact1360 : LindelofSpace ℕ :=
  propLogic2 _ _ fact1359 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact1361 : ¬(CountablyCompactSpace ℕ) :=
  propLogic8 _ _ _ fact1360 fact1342 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact1362 : ¬(CountablyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact1361 («conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1363 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact1364 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact1363 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact1365 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact1364 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact1366 : FirstCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact1365 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1367 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact1368 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact1367 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact1369 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact1368 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact1370 : FirstCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1366 fact1369 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1371 : Finite Bool :=
  have h2400 : Finite Bool := inferInstance
  let : Finite Bool := h2400
  (by
    let X := Bool
    let h_finite := h2400
    exact (inferInstance))
theorem fact1372 : CompactSpace Bool :=
  propLogic4 _ _ fact1371 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact1373 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact1349 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact1374 : T0Space Bool :=
  propLogic2 _ _ fact1373 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1375 : Nonempty Bool := by
  have h2407 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2407
  have h2406 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h2407
    exact (inferInstance))
  exact h2406
theorem fact1376 : TopologyByExample.HasClosedPoint Bool :=
  have _h2408 : Nonempty Bool := condition1375
  propLogic22 _ _ _ fact1372 fact1374 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact1377 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic23 _ _ fact1376 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact1378 : TopologyByExample.HasClosedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic146 _ _ _ fact1377 («conditional_rule.sum-has-closed-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1379 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact1364 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact1380 : LindelofSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1379 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact1381 : LindelofSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1380 fact1360 («conditional_rule.sum-lindelof» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1382 : ¬(Subsingleton Bool) :=
  have h2422 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2422
  (by
    let X := Bool
    let h_nontrivial := h2422
    exact (not_subsingleton X))
theorem fact1383 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact1349 fact1382 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1384 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ fact1383 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1385 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic47 _ _ _ fact1384 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1386 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact1383 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1387 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic10 _ _ _ fact1386 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1388 : ¬(LocallyPathConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic47 _ _ _ fact1387 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1389 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact1345 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact1390 : TopologyByExample.FullyT4Space ℕ :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact1391 : NormalSpace ℕ :=
  propLogic2 _ _ fact1390 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact1392 : NormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1389 fact1391 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1393 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact1349 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1394 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1393 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact1395 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact1394 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact1396 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact1397 : ParacompactSpace ℕ :=
  propLogic2 _ _ fact1396 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact1398 : ParacompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1395 fact1397 («conditional_rule.sum-paracompact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1399 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2453 : Nonempty (ℕ → Bool) := condition1356
  have _h2454 : Nonempty ℕ := condition1357
  propLogic31 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1400 : RegularSpace Bool :=
  propLogic2 _ _ fact1393 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact1401 : RegularSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1400 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact1402 : RegularSpace ℕ :=
  propLogic2 _ _ fact1396 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact1403 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1401 fact1402 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1404 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1379 fact1368 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1405 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact1364 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact1406 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1405 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact1407 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact1359 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact1408 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1406 fact1407 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1409 : ¬(SeqCompactSpace ℕ) :=
  propLogic13 _ _ _ fact1396 fact1342 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact1410 : ¬(SeqCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact1409 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1411 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic25 _ _ fact1372 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact1412 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact1359 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact1413 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1411 fact1412 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1414 : T0Space (ℕ → Bool) :=
  propLogic3 _ _ fact1374 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1415 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1416 : T0Space ℕ :=
  propLogic2 _ _ fact1415 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1417 : T0Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1414 fact1416 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1418 : T2Space Bool :=
  propLogic2 _ _ fact1393 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1419 : T1Space Bool :=
  propLogic4 _ _ fact1418 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact1420 : T1Space (ℕ → Bool) :=
  propLogic3 _ _ fact1419 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1421 : T2Space ℕ :=
  propLogic2 _ _ fact1396 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1422 : T1Space ℕ :=
  propLogic4 _ _ fact1421 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact1423 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1420 fact1422 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1424 : T2Space (ℕ → Bool) :=
  propLogic3 _ _ fact1418 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1425 : T2Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1424 fact1421 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1426 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact1349 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1427 : TotallyDisconnectedSpace Bool :=
  propLogic26 _ _ _ _ fact1372 fact1363 fact1426 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1428 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1427 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1429 : TotallySeparatedSpace ℕ :=
  propLogic15 _ _ _ fact1353 fact1416 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact1430 : TotallyDisconnectedSpace ℕ :=
  propLogic4 _ _ fact1429 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact1431 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1428 fact1430 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1432 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact1349 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1433 : TotallySeparatedSpace Bool :=
  propLogic27 _ _ _ fact1432 fact1383 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1434 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1433 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact1435 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1434 fact1429 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1436 : T25Space Bool :=
  propLogic2 _ _ fact1433 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1437 : T25Space (ℕ → Bool) :=
  propLogic3 _ _ fact1436 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1438 : T25Space ℕ :=
  propLogic16 _ _ _ fact1416 fact1402 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact1439 : T25Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1437 fact1438 («conditional_rule.sum-urysohn» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1440 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic25 _ _ fact1372 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact1441 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact1442 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1440 fact1441 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1443 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact1350 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact1444 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic85 _ _ _ fact1443 fact1353 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1445 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1446 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1445 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1447 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1446 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1448 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1449 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1448 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1450 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic85 _ _ _ fact1447 fact1449 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1451 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1452 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1451 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1453 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1454 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact1453 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1455 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic85 _ _ _ fact1452 fact1454 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1456 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1445 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1457 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1456 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1458 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1459 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic22 _ _ _ fact1453 fact1458 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1460 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic85 _ _ _ fact1457 fact1459 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1461 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1447 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1462 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic2 _ _ fact1449 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1463 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic85 _ _ _ fact1461 fact1462 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1464 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1465 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic5 _ _ fact1464 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1466 : ¬(TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic50 _ _ _ fact1465 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1467 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1468 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic50 _ _ _ fact1467 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1469 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2585 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2585
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2585
    exact (not_subsingleton X))
theorem fact1470 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic36 _ _ _ fact1445 fact1469 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1471 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic47 _ _ _ fact1470 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1472 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic5 _ _ fact1470 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1473 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic47 _ _ _ fact1472 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1474 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1445 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1475 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1476 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ _ fact1475 fact1469 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1477 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic12 _ _ _ fact1474 fact1476 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1478 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic47 _ _ _ fact1477 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1479 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1445 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1480 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic33 _ _ _ fact1445 fact1469 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1481 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic36 _ _ _ fact1479 fact1480 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1482 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic47 _ _ _ fact1481 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1483 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic5 _ _ fact1477 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1484 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic47 _ _ _ fact1483 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1485 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic5 _ _ fact1477 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1486 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic47 _ _ _ fact1485 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1487 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic85 _ _ _ fact1446 fact1448 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1488 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact295 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1489 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic87 _ _ fact299 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1490 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic29 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1491 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic4 _ _ fact1490 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))))
theorem fact1492 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic3 _ _ fact304 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1493 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic1 _ _ fact308 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1494 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic29 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1495 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic2 _ _ fact315 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1496 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact316 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1497 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact294 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1498 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact320 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1499 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic3 _ _ fact321 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1500 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic86 _ _ fact297 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1501 : T1Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic86 _ _ fact296 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1502 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact317 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1503 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic87 _ _ fact324 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1504 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic86 _ _ fact287 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1505 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic7 _ _ fact473 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1506 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic7 _ _ fact475 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1507 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic86 _ _ fact477 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1508 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic29 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact1509 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic4 _ _ fact1508 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))))
theorem fact1510 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic1 _ _ fact481 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1511 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic3 _ _ fact482 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Ellentuck)))
theorem fact1512 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic29 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Ellentuck)))
theorem fact1513 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic1 _ _ fact483 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact1514 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic7 _ _ fact485 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1515 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic7 _ _ fact486 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1516 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic7 _ _ fact474 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1517 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic1 _ _ fact484 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1518 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic2 _ _ fact487 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1519 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic7 _ _ fact489 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1520 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic1 _ _ fact488 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact1521 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic1 _ _ fact490 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1522 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic86 _ _ fact492 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact1523 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic86 _ _ fact491 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Ellentuck)))
theorem fact1524 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic2 _ _ fact494 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact1525 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic86 _ _ fact495 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact1526 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic87 _ _ fact473 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1527 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1528 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact1527 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1529 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic7 _ _ fact1528 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1530 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1531 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1532 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic51 _ _ _ fact1530 fact1531 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1533 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic49 _ _ fact1532 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1534 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ _ fact1533 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1535 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic7 _ _ fact1534 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1536 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1537 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact1536 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1538 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1539 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1538 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1540 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ fact1537 fact1539 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1541 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic3 _ _ fact1540 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1542 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact1543 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ _ fact1542 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1544 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic1 _ _ fact1543 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1545 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic29 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1546 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic12 _ _ _ fact1537 fact1527 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1547 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact1546 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1548 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic1 _ _ fact1547 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1549 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1550 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1551 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact1550 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1552 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1553 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic82 _ _ _ _ fact1549 fact1551 fact1552 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1554 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact1555 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic18 _ _ _ fact1553 fact1554 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1556 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact1555 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1557 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic7 _ _ fact1556 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1558 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1551 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1559 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic17 _ _ fact1554 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1560 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic17 _ _ fact1559 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1561 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ _ fact1558 fact1560 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1562 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact1561 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1563 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic7 _ _ fact1562 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1564 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1565 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1566 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1567 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic66 _ _ _ _ fact1565 fact1566 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1568 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ fact1564 fact1567 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1569 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1537 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1570 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact1539 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1571 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ fact1569 fact1570 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1572 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic88 _ _ _ fact1568 fact1571 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1573 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact1574 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ fact1573 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1575 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact1574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1576 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic7 _ _ fact1575 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1577 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact1578 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic32 _ _ fact1530 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact1579 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ fact1577 fact1578 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1580 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic3 _ _ fact1579 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1581 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ fact1536 fact1538 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1582 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic3 _ _ fact1581 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1583 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ fact1546 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1584 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic53 _ _ _ fact1583 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1585 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic1 _ _ fact1584 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1586 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact1587 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1586 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1588 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1589 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact1588 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1590 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic32 _ _ fact1589 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1591 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ fact1587 fact1590 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1592 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic86 _ _ fact1591 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1593 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic87 _ _ fact1528 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1594 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1595 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ fact1594 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1596 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact1595 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1597 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1598 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1597 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1599 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1600 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1601 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic22 _ _ _ fact1599 fact1600 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1602 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact1601 fact1595 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1603 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic33 _ _ _ fact1598 fact1602 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1604 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ fact1603 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1605 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact1604 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1606 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic29 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1607 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1606 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact1608 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1599 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1609 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact1608 fact1595 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1610 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact1609 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1611 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1612 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic22 _ _ _ fact1611 fact1600 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1613 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ fact1594 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1614 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact1612 fact1613 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1615 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ fact1614 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1616 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact1615 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1617 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1608 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1618 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1597 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1619 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1618 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1620 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic24 _ _ _ fact1599 fact1600 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1621 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact1620 fact1613 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1622 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact1621 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1623 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact1603 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1624 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic6 _ _ _ fact1597 fact1609 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1625 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic5 _ _ fact1624 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1626 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact1625 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1627 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic5 _ _ fact1615 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1628 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact1627 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1629 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1599 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1630 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1629 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1631 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1599 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1632 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1631 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1633 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact1600 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1634 : T0Space (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic86 _ _ fact1633 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1635 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic87 _ _ fact1595 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1636 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact791 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1637 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact794 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1638 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic87 _ _ fact796 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1639 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact800 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1640 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact805 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1641 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic1 _ _ fact807 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1642 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic2 _ _ fact814 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1643 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact816 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1644 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact819 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1645 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic88 _ _ _ fact822 fact801 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1646 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic1 _ _ fact825 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1647 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact818 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1648 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact829 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1649 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact832 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1650 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact837 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1651 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic1 _ _ fact839 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1652 : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic87 _ _ fact840 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1653 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic87 _ _ fact841 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1654 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact845 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1655 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic87 _ _ fact846 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1656 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic87 _ _ fact791 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1657 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic78 _ _ _ fact66 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1658 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic7 _ _ fact1657 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1659 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1660 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact68 fact1659 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1661 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1660 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1662 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1661 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1663 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1659 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1664 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1663 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1665 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1666 : R0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1665 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1667 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic11 _ _ _ fact1664 fact1666 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1668 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact76 fact1667 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1669 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ fact1668 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1670 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic29 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1671 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1670 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1672 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic78 _ _ _ fact80 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1673 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact1672 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1674 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1675 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic79 _ _ _ fact1674 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1676 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact1675 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1677 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1678 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1677 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1679 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact79 fact1678 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1680 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1679 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1681 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1682 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1681 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1683 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact92 fact1682 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1684 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic2 _ _ fact1683 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1685 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic78 _ _ _ fact93 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1686 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic7 _ _ fact1685 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1687 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact72 fact1664 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1688 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1659 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1689 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact81 fact1688 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1690 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic88 _ _ _ fact1687 fact1689 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1691 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1667 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1692 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact96 fact1691 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1693 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic2 _ _ fact1692 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1694 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic5 _ _ fact1674 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1695 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic79 _ _ _ fact1694 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1696 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic7 _ _ fact1695 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1697 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1698 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ fact97 fact1697 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1699 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1698 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1700 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic78 _ _ _ fact98 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1701 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact1700 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1702 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic78 _ _ _ fact65 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1703 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact1702 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1704 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic87 _ _ fact1657 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1705 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1706 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ fact1705 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1707 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1706 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1708 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic78 _ _ _ fact1071 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1709 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1708 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1710 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1711 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic22 _ _ _ fact1710 fact1094 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1712 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1711 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1713 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1714 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3013 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3012 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1713 h3013
    exact h3012
theorem fact1715 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1716 : RegularSpace TopologyByExample.LongLine :=
  propLogic11 _ _ _ fact1714 fact1715 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1717 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic11 _ _ _ fact1716 fact1715 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1718 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1712 fact1717 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1719 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic86 _ _ fact1718 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1720 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1710 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1721 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1722 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1721 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1723 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1720 fact1722 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1724 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1723 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1725 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1726 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1076 fact1725 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1727 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1726 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1728 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact1722 fact1705 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1729 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ fact1728 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1730 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1729 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1731 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1732 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1731 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1733 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1732 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1734 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1080 fact1733 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1735 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1734 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1736 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic78 _ _ _ fact1082 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1737 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1736 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1738 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic5 _ _ fact1071 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1739 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic17 _ _ fact1738 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1740 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic78 _ _ _ fact1739 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1741 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1740 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1742 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic22 _ _ _ fact1710 fact1094 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1743 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3062 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3061 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1713 h3062
    exact h3061
theorem fact1744 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1743 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1745 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1742 fact1744 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1746 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1720 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1747 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1722 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1748 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1746 fact1747 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1749 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic88 _ _ _ fact1745 fact1748 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1750 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic78 _ _ _ fact1738 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1751 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1750 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1752 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1710 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1753 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 _ _ _ fact1094 fact1752 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1754 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1753 fact1716 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1755 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1754 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1756 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic78 _ _ _ fact1090 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1757 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1756 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1758 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic78 _ _ _ fact1089 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1759 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1758 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1760 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1076 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1761 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1760 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1762 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1761 fact1720 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1763 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1762 fact1721 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1764 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1763 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1765 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic5 _ _ fact1728 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1766 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ fact1765 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1767 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1766 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1768 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1714 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1769 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1768 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1770 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1096 fact1769 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1771 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic86 _ _ fact1770 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1772 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1095 fact1768 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1773 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic86 _ _ fact1772 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1774 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1094 fact1714 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1775 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1774 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1776 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1096 fact1753 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1777 : T25Space TopologyByExample.LongLine :=
  propLogic16 _ _ _ fact1769 fact1716 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1778 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic77 _ _ _ fact1776 fact1777 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1779 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic86 _ _ fact1778 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1780 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ fact1706 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1781 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact728 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1782 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1781 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1783 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact256 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1784 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact1783 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1785 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1784 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1786 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact738 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1787 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ fact1786 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1788 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1789 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact744 fact1788 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1790 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact1789 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1791 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact268 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1792 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact803 fact1791 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1793 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact1792 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1794 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact726 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1795 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic1 _ _ fact1794 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1796 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact271 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1797 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact812 fact1796 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1798 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic2 _ _ fact1797 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1799 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact272 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1800 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact1799 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1801 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1800 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1802 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact735 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1803 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic17 _ _ fact1802 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1804 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact1803 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1805 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1804 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1806 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1807 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact759 fact1806 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1808 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1809 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1810 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact1808 fact1809 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1811 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic88 _ _ _ fact1807 fact1810 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1812 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic17 _ _ fact736 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1813 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact1812 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1814 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic1 _ _ fact1813 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1815 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact737 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1816 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1815 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1817 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact726 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1818 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact1817 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1819 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1818 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1820 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact279 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1821 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact769 fact1820 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1822 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact1821 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1823 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1824 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact743 fact1823 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1825 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact1824 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1826 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact727 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1827 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic1 _ _ fact1826 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1828 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact276 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1829 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic77 _ _ _ fact734 fact1828 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1830 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ fact1829 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1831 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact735 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1832 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ fact1831 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1833 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact1802 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1834 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1833 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1835 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact1802 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1836 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic78 _ _ _ fact1835 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1837 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ fact1836 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1838 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ fact1781 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1839 : LindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact850 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1840 : SigmaCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact851 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1841 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1842 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1841 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1843 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h3258 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h3258
theorem fact1844 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h3259 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1843
  propLogic4 _ _ fact1842 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1845 : Nonempty TopologyByExample.LongLine := by
  have h3262 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h3262
theorem fact1846 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3263 : Nonempty TopologyByExample.LongLine := condition1845
  propLogic4 _ _ fact1768 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1847 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic126 _ _ _ _ _ fact1844 fact1846 fact1705 («conditional_rule.wedge-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1848 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1849 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3269 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h3268 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1848 h3269
    exact h3268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1850 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3270 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h3267 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1849 h3270
    exact h3267
theorem fact1851 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact1844 fact1846 fact1850 fact1743 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1852 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3276 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h3275 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1849 h3276
    exact h3275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1853 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3279 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h3278 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1848 h3279
    exact h3278
theorem fact1854 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1853 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1855 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 _ _ _ fact1852 fact1854 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1856 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 _ _ _ fact1855 fact1854 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1857 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact1844 fact1846 fact1856 fact1717 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1858 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1859 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1860 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1859 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1861 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact1844 fact1846 fact1858 fact1860 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1862 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1853 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1863 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact1844 fact1846 fact1862 fact1722 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1864 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact1865 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact1844 fact1846 fact1864 fact1725 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1866 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic128 _ _ _ _ _ fact1844 fact1846 fact1728 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1867 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1868 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic127 _ _ _ _ _ fact1844 fact1846 fact1867 fact1733 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1869 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1870 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1869 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1871 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic36 _ _ _ fact1853 fact1870 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1872 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic17 _ _ fact1871 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1873 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ _ fact1841 fact1872 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1874 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic129 _ _ _ _ _ fact1844 fact1846 fact1873 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1875 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1850 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1876 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic127 _ _ _ _ _ fact1844 fact1846 fact1875 fact1744 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1877 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1869 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1878 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic64 _ _ _ _ fact1842 fact1867 fact1877 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1879 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1878 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1880 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic30 _ _ _ fact1841 fact1879 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1881 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic129 _ _ _ _ _ fact1844 fact1846 fact1880 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1882 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1853 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1883 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1882 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1884 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1869 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1885 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic13 _ _ _ fact1883 fact1884 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1886 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic129 _ _ _ _ _ fact1844 fact1846 fact1885 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1887 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic127 _ _ _ _ _ fact1844 fact1846 fact1855 fact1716 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1888 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1869 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1889 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic17 _ _ fact1888 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1890 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic129 _ _ _ _ _ fact1844 fact1846 fact1889 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1891 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic129 _ _ _ _ _ fact1844 fact1846 fact1888 («conditional_rule.wedge-separable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1892 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3344 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h3343 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic16 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1849 fact1862 h3344
    exact h3343
theorem fact1893 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic127 _ _ _ _ _ fact1844 fact1846 fact1892 fact1721 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1894 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic128 _ _ _ _ _ fact1844 fact1846 fact1765 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1895 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic127 _ _ _ _ _ fact1844 fact1846 fact1854 fact1715 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
