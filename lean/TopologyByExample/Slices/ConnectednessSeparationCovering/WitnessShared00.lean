/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InterlockingMetacompact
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
public import TopologyByExample.Theorems.MysiorMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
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
import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : T2Space TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.t2Space
theorem fact1 : PreconnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.preconnectedSpace
theorem fact2 : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
theorem fact3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact4 : TopologyByExample.ArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic1 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact5 : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) := TopologyByExample.BingHArcSpace.not_paracompactSpace
theorem fact6 : ¬(CompactSpace TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact7 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact8 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact9 : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.perfectlyNormalSpace
theorem fact10 : CompletelyNormalSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact11 : NormalSpace TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact12 : R0Space TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact13 : CompletelyRegularSpace TopologyByExample.BingHArcSpace :=
  propLogic5 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact14 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact15 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact16 : ¬(DiscreteTopology TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact17 : T1Space TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHArcSpace)))
theorem fact18 : T0Space TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact19 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ _ fact13 fact18 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition20 : Nonempty TopologyByExample.BingHArcSpace := by
  have h32 : Nonempty TopologyByExample.BingHArcSpace := inferInstance
  exact h32
theorem fact21 : TopologyByExample.HasClosedPoint TopologyByExample.BingHArcSpace :=
  have _h33 : Nonempty TopologyByExample.BingHArcSpace := condition20
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHArcSpace)))
theorem fact22 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic1 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact23 : LocallyConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact24 : RegularSpace TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact25 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHArcSpace) :=
  propLogic7 _ _ _ fact22 fact16 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact26 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic8 _ _ _ fact21 fact6 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact27 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic9 _ _ _ fact11 fact26 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact28 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic10 _ _ _ fact1 fact16 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact29 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic8 _ _ _ fact2 fact16 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact30 : ¬(TotallySeparatedSpace TopologyByExample.BingHArcSpace) :=
  propLogic11 _ _ fact28 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact31 : T25Space TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHArcSpace)))
theorem fact32 : ¬(ZeroDimensionalSpace TopologyByExample.BingHArcSpace) :=
  propLogic10 _ _ _ fact23 fact5 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact33 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem fact34 : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem fact35 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact36 : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact37 : ¬(Subsingleton TopologyByExample.BingHBernsteinSpace) :=
  propLogic11 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact38 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic12 _ _ _ fact33 fact37 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact39 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact40 : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact41 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact42 : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
theorem fact43 : CompletelyNormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact44 : NormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact45 : R0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact46 : CompletelyRegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic5 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact47 : PreconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.preconnectedSpace
theorem fact48 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact49 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact50 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem fact51 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact52 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact53 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic6 _ _ _ fact46 fact52 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition54 : Nonempty TopologyByExample.BingHBernsteinSpace := by
  have h90 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  exact h90
theorem fact55 : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h91 : Nonempty TopologyByExample.BingHBernsteinSpace := condition54
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact56 : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact57 : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic13 _ _ _ fact33 fact36 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact58 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHBernsteinSpace) :=
  propLogic14 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact59 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact60 : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact61 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic10 _ _ _ fact47 fact36 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact62 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic14 _ _ _ fact51 fact61 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact63 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic8 _ _ _ fact55 fact40 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact64 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic9 _ _ _ fact44 fact63 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact65 : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic11 _ _ fact61 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact66 : T25Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact67 : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic10 _ _ _ fact56 fact34 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact68 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact69 : ¬(Subsingleton Bool) :=
  have h121 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h121
  (by
    let X := Bool
    let h_nontrivial := h121
    exact (not_subsingleton X))
theorem fact70 : ¬(PreconnectedSpace Bool) :=
  propLogic15 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic11 _ _ fact70 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ fact71 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact73 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact74 : Finite Bool :=
  have h129 : Finite Bool := inferInstance
  let : Finite Bool := h129
  (by
    let X := Bool
    let h_finite := h129
    exact (inferInstance))
theorem fact75 : CompactSpace Bool :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact76 : CompactSpace (ℕ → Bool) :=
  propLogic17 _ _ fact75 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact77 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact78 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h133 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h132 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact77 h133
    exact h132
theorem fact79 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact80 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact81 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic17 _ _ fact80 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact82 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ fact70 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact83 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic18 _ _ fact75 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact84 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact85 : T2Space Bool :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact86 : T2Space (ℕ → Bool) :=
  propLogic17 _ _ fact85 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact87 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic5 _ _ _ fact83 fact86 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact88 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact89 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic19 _ _ fact69 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact90 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact91 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact92 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact93 : FirstCountableTopology (ℕ → Bool) :=
  propLogic17 _ _ fact92 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact94 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact95 : TotallySeparatedSpace Bool :=
  propLogic20 _ _ _ fact94 fact70 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact96 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact97 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic17 _ _ fact96 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact98 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact99 : T0Space Bool :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition100 : Nonempty Bool := by
  have h175 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h175
  have h174 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h175
    exact (inferInstance))
  exact h174
theorem fact101 : TopologyByExample.HasClosedPoint Bool :=
  have _h176 : Nonempty Bool := condition100
  propLogic6 _ _ _ fact75 fact99 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact102 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic21 _ _ fact101 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact103 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic9 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact104 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic22 _ _ fact103 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact105 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic23 _ _ _ fact71 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact106 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact107 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic24 _ _ _ fact70 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact108 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic17 _ _ fact84 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact109 : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact110 : ParacompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact111 : RegularSpace Bool :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact112 : RegularSpace (ℕ → Bool) :=
  propLogic17 _ _ fact111 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact113 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic19 _ _ fact69 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact114 : SecondCountableTopology (ℕ → Bool) :=
  propLogic17 _ _ fact91 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact115 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic11 _ _ fact70 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact116 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ fact115 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact117 : T0Space (ℕ → Bool) :=
  propLogic17 _ _ fact99 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact118 : T1Space Bool :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact119 : T1Space (ℕ → Bool) :=
  propLogic17 _ _ fact118 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact120 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact121 : TotallyDisconnectedSpace Bool :=
  propLogic25 _ _ _ _ fact75 fact90 fact120 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact122 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic17 _ _ fact121 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact123 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact124 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic17 _ _ fact123 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact125 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic17 _ _ fact95 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact126 : T25Space Bool :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact127 : T25Space (ℕ → Bool) :=
  propLogic17 _ _ fact126 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact128 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact129 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic17 _ _ fact128 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition130 : Nonempty TopologyByExample.LongLine := by
  have h234 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h234
theorem fact131 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h235 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact132 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact133 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic27 _ _ fact132 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem fact134 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h242 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem fact135 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact134 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact136 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact137 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact138 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h250 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h249 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact137 h250
    exact h249
theorem fact139 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition140 : Nontrivial TopologyByExample.LongLine := by
  have h252 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h252
theorem fact141 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h253 : Nontrivial TopologyByExample.LongLine := condition140
  propLogic28 _ _ fact139 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact142 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact143 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h258 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem fact144 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact145 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact146 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact147 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact148 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact149 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic30 _ _ fact148 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact150 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact151 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact152 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h275 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact153 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact154 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic11 _ _ fact134 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact155 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact156 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h284 : Nonempty TopologyByExample.LongLine := condition130
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact157 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact158 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic29 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact159 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h290 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact160 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic8 _ _ _ fact149 fact133 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact161 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h295 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact162 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact163 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact164 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact165 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact166 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ _ fact162 fact165 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact167 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic27 _ _ fact166 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem fact168 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact169 : T0Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact170 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic30 _ _ fact169 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem fact171 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h312 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact172 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h315 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact173 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic11 _ _ fact171 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact174 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h320 : Nonempty TopologyByExample.LongLine := condition130
  propLogic26 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
theorem fact175 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact176 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact177 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact178 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact179 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic31 _ _ fact178 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact180 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact181 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact182 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact183 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h334 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h333 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact182 h334
    exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact184 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h336 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h335 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact182 h336
    exact h335
theorem fact185 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact186 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ _ _ fact183 fact184 fact185 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact187 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ _ _ fact184 fact185 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact188 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact189 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact190 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact191 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic34 _ _ _ fact188 fact190 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact192 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact193 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact194 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact195 : ¬(DiscreteTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic22 _ _ fact188 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.LongRay)))
theorem fact196 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact197 : T0Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact198 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic30 _ _ fact197 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact199 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact187 fact198 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition200 : Nonempty TopologyByExample.LongRay := by
  have h362 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h362
theorem fact201 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h363 : Nonempty TopologyByExample.LongRay := condition200
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact202 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ fact201 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact203 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic30 _ _ fact196 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact204 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_openOrbits
theorem fact205 : ¬(Subsingleton TopologyByExample.LongRay) :=
  propLogic11 _ _ fact204 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (TopologyByExample.LongRay)))
theorem fact206 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic36 _ _ _ fact189 fact205 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem fact207 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic31 _ _ fact206 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact208 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.LongRay)) :=
  propLogic15 _ _ _ fact203 fact207 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact209 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact210 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic37 _ _ _ fact184 fact185 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact211 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic38 _ _ _ _ fact191 fact210 fact176 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact212 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h381 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h380 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic39 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact209 fact191 h381
    exact h380
theorem fact213 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ _ fact191 fact175 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact214 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ _ _ fact184 fact185 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact215 : ParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact216 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ _ _ fact184 fact185 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact217 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact190 fact205 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem fact218 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic14 _ _ _ fact196 fact217 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact219 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic27 _ _ fact218 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
theorem fact220 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic11 _ _ fact175 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact221 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ _ fact214 fact220 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact222 : ¬(Subsingleton (OnePoint TopologyByExample.LongRay)) :=
  propLogic11 _ _ fact195 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact223 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic31 _ _ fact217 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact224 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ fact217 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact225 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic31 _ _ fact224 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact226 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic40 _ _ _ fact184 fact185 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact227 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact228 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact190 fact227 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact229 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic31 _ _ fact228 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact230 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact231 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition232 : Nonempty ℝ := by
  have h417 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition233 : Nonempty (WithTopology Bool ⊤) := by
  have h420 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h420
  have h419 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h420
    exact (inferInstance))
  exact h419
theorem fact234 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h418 : Nonempty ℝ := condition232
  have _h421 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic41 _ _ _ fact231 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact235 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact236 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact237 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h429 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h429
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h429
    exact (not_subsingleton X))
theorem fact238 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact239 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact240 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact235 fact239 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact241 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h433 : Nonempty ℝ := condition232
  have _h434 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact240 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact242 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact243 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h438 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h437 : CompletelyNormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact242 h438
    exact h437
theorem fact244 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h439 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic43 _ _ _ fact236 fact243 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact245 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact246 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact247 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact248 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact249 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic39 _ _ _ fact246 fact248 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact250 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact251 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact252 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact253 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic39 _ _ _ fact251 fact252 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact254 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact255 : PerfectlyNormalSpace ℝ :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (ℝ)))
theorem fact256 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact257 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact258 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact259 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic44 _ _ _ _ _ fact257 fact258 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact260 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact261 : ¬(Subsingleton ℝ) :=
  have _h467 : Nonempty ℝ := condition232
  propLogic11 _ _ fact260 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact262 : ¬(DiscreteTopology ℝ) :=
  propLogic45 _ _ _ fact251 fact261 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact263 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h470 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic22 _ _ fact262 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact264 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact265 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact266 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact265 fact237 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact267 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h479 : Nonempty ℝ := condition232
  have _h480 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact266 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact268 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact269 : BaireSpace ℝ :=
  propLogic3 _ _ fact268 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact270 : T2Space ℝ :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact271 : T1Space ℝ :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact272 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact273 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact274 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic13 _ _ _ fact273 fact262 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact275 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact276 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact252 fact275 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact277 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h499 : Nonempty ℝ := condition232
  have _h500 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic46 _ _ _ _ _ _ _ _ _ _ _ _ _ fact269 fact271 fact274 fact276 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact278 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact279 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact280 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact281 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact282 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact283 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic39 _ _ _ fact280 fact282 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact284 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact285 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact286 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact235 fact237 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact287 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact288 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact289 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h521 : Nonempty ℝ := condition232
  have _h522 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact288 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact290 : NormalSpace ℝ :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact291 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact292 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact293 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic47 _ _ _ _ _ _ _ _ _ _ _ fact290 fact256 fact258 fact291 fact292 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact294 : ParacompactSpace ℝ :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (ℝ)))
theorem fact295 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic48 _ _ _ fact294 fact258 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact296 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact297 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h538 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic49 _ _ _ fact236 fact255 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact298 : RegularSpace ℝ :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact299 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic39 _ _ _ fact298 fact291 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact300 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h545 : Nonempty ℝ := condition232
  have _h546 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact239 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact301 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact302 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact303 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic39 _ _ _ fact302 fact292 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact304 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact305 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic13 _ _ _ fact304 fact231 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact306 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic11 _ _ fact305 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact307 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h557 : Nonempty ℝ := condition232
  have _h558 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic41 _ _ _ fact306 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact308 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact263 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact309 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h563 : Nonempty ℝ := condition232
  have _h564 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact238 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact310 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact238 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact311 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h569 : Nonempty ℝ := condition232
  have _h570 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact310 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact312 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h573 : Nonempty ℝ := condition232
  have _h574 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact287 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact313 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h577 : Nonempty ℝ := condition232
  have _h578 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact276 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact281 fact275 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact315 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h583 : Nonempty ℝ := condition232
  have _h584 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact314 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact316 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact317 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h589 : Nonempty ℝ := condition232
  have _h590 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact316 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact318 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact287 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact319 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h595 : Nonempty ℝ := condition232
  have _h596 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic42 _ _ _ fact318 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact320 : ¬(IndiscreteTopology ℝ) :=
  propLogic11 _ _ fact231 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact321 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic10 _ _ _ fact251 fact320 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact322 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h603 : Nonempty ℝ := condition232
  have _h604 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic41 _ _ _ fact321 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact323 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact324 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h610 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h609 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic4 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact68 h610
    exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact325 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h611 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h608 : CompletelyNormalSpace Bool := propLogic3 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact324 h611
    exact h608
theorem fact326 : TopologyByExample.FullyT4Space Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact327 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact328 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact329 : ExtremallyDisconnected Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact330 : ¬(PreirreducibleSpace Bool) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact331 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact332 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact333 : LocallyPathConnectedSpace Bool :=
  propLogic4 _ _ fact331 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact334 : NormalSpace Bool :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact335 : ParacompactSpace Bool :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact336 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic11 _ _ fact71 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact337 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact338 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition339 : Nonempty TopologyByExample.IntegerBroom := by
  have h636 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h636
theorem fact340 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h637 : Nonempty TopologyByExample.IntegerBroom := condition339
  propLogic6 _ _ _ fact337 fact338 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact341 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic28 _ _ fact340 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact342 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic50 _ _ _ fact340 fact337 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact343 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact344 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic51 _ _ _ fact340 fact343 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact345 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact346 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact347 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact348 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic51 _ _ _ fact340 fact347 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact349 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact350 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact351 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact352 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic50 _ _ _ fact340 fact351 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact353 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact354 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact355 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact356 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic50 _ _ _ fact340 fact355 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact357 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact358 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic52 _ _ _ fact340 fact357 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact359 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic53 _ _ _ fact340 fact346 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact360 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic54 _ _ _ fact358 fact359 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact361 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic11 _ _ fact360 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact362 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact363 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic29 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact364 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic11 _ _ fact341 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact365 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact366 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic53 _ _ _ fact340 fact365 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact367 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact368 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic52 _ _ _ fact340 fact367 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact369 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact370 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic52 _ _ _ fact340 fact369 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact371 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic55 _ _ fact340 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact372 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic11 _ _ fact371 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact373 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact374 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact375 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact376 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition377 : Nonempty TopologyByExample.WarsawCircle := by
  have h702 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h702
theorem fact378 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h703 : Nonempty TopologyByExample.WarsawCircle := condition377
  propLogic3 _ _ fact376 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact379 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic28 _ _ fact378 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact380 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact381 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact380 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact382 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact383 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact384 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact383 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact385 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact386 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact387 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact388 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact387 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact389 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact390 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact391 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact390 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact392 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact393 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact394 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact395 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact394 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact396 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic55 _ _ fact378 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact397 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact398 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact397 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact399 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact398 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact400 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact401 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact379 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact402 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact403 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic53 _ _ _ fact378 fact402 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact404 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ _ fact380 fact375 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact405 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic52 _ _ _ fact378 fact404 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact406 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact407 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic52 _ _ _ fact378 fact406 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact408 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic52 _ _ _ fact378 fact385 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact409 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact410 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact411 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact412 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact413 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact414 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact413 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact415 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact416 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact415 fact286 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact417 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact415 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact418 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact419 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact383 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact420 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact387 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact421 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact390 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact422 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact378 fact394 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact423 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic29 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact424 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic53 _ _ _ fact378 fact402 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact425 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic52 _ _ _ fact378 fact404 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact426 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic52 _ _ _ fact378 fact406 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact427 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact428 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact429 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic52 _ _ _ fact378 fact428 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact430 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic52 _ _ _ fact378 fact385 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact431 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact432 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact433 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact432 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact434 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic15 _ _ _ fact431 fact433 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact435 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) := TopologyByExample.IntegerBroom.not_not_isMeagre_univ
theorem fact436 : ¬(BaireSpace TopologyByExample.IntegerBroom) :=
  have _h805 : Nonempty TopologyByExample.IntegerBroom := condition339
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.IntegerBroom)))
theorem fact437 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact436 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact438 : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact365 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact439 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact440 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) :=
  propLogic15 _ _ _ fact439 fact433 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact441 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact432 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact442 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact365 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact443 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact444 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact445 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact343 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact446 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact436 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact447 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic56 _ _ _ _ fact431 fact367 fact445 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact448 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic54 _ _ _ fact357 fact346 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact449 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact447 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact450 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic36 _ _ _ fact350 fact433 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact451 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact448 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact452 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact448 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact453 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact347 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact454 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact455 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact456 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact457 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact458 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact459 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact460 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact461 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic12 _ _ _ fact458 fact460 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact462 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact458 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact463 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact464 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic12 _ _ _ fact462 fact463 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact465 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact466 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact467 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact468 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact469 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic54 _ _ _ fact458 fact456 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact470 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact471 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact458 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact472 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact470 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact473 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic36 _ _ _ fact468 fact469 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact474 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact469 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact475 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact476 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact475 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact477 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact455 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact478 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact479 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact478 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact480 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact478 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact481 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact464 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact482 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
theorem fact483 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact484 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) := TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
theorem fact485 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact484 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact486 : ¬(DiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact487 : ¬(Subsingleton TopologyByExample.KnasterBingHBouquet) :=
  propLogic11 _ _ fact486 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact488 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic15 _ _ _ fact483 fact487 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact489 : ¬(CompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact484 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact490 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact491 : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
theorem fact492 : CompletelyNormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact491 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact493 : NormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact494 : R0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact495 : CompletelyRegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic5 _ _ _ fact493 fact494 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact496 : PreconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact483 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact497 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact491 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact498 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact499 : T2Space TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.t2Space
theorem fact500 : T1Space TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact499 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact501 : T0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact500 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact502 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic6 _ _ _ fact495 fact501 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterBingHBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition503 : Nonempty TopologyByExample.KnasterBingHBouquet := by
  have h916 : Nonempty TopologyByExample.KnasterBingHBouquet := inferInstance
  exact h916
theorem fact504 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterBingHBouquet :=
  have _h917 : Nonempty TopologyByExample.KnasterBingHBouquet := condition503
  propLogic3 _ _ fact500 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact505 : ¬(IndiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic11 _ _ fact489 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact506 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic10 _ _ _ fact483 fact486 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact507 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic39 _ _ _ fact500 fact483 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact508 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic13 _ _ _ fact507 fact486 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact509 : ¬(LocallyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic9 _ _ _ fact482 fact508 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact510 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic8 _ _ _ fact482 fact489 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact511 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic9 _ _ _ fact493 fact510 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact512 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic9 _ _ _ fact483 fact511 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact513 : RegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact514 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic10 _ _ _ fact496 fact486 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact515 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic14 _ _ _ fact500 fact514 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact516 : ¬(TotallySeparatedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic11 _ _ fact514 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact517 : T25Space TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact502 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact518 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic10 _ _ _ fact496 fact505 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact519 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
theorem fact520 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact521 : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact522 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := by
  have h953 : (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
  have h952 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := propLogic11 (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) fact521 h953
  exact h952
theorem fact523 : ¬(DiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact524 : ¬(Subsingleton TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ fact523 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact525 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic15 _ _ _ fact520 fact524 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact526 : T2Space TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.t2Space
theorem fact527 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
theorem fact528 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ fact527 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact529 : ¬(SigmaCompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic54 _ _ _ fact526 fact528 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact530 : ¬(CompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic2 _ _ fact529 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact531 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ fact521 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact532 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic2 _ _ fact531 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact533 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic2 _ _ fact532 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact534 : NormalSpace TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.normalSpace
theorem fact535 : T1Space TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact536 : R0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact537 : CompletelyRegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic5 _ _ _ fact534 fact536 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact538 : PreconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic4 _ _ fact520 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact539 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ fact527 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact540 : T0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact541 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic6 _ _ _ fact537 fact540 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterRudinBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition542 : Nonempty TopologyByExample.KnasterRudinBouquet := by
  have h984 : Nonempty TopologyByExample.KnasterRudinBouquet := inferInstance
  exact h984
theorem fact543 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterRudinBouquet :=
  have _h985 : Nonempty TopologyByExample.KnasterRudinBouquet := condition542
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact544 : ¬(IndiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic2 _ _ fact531 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact545 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic10 _ _ _ fact520 fact523 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact546 : ¬(LocallyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic57 _ _ _ _ _ fact540 fact534 fact519 fact521 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact547 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic39 _ _ _ fact535 fact520 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact548 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic13 _ _ _ fact547 fact523 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact549 : ¬(ParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ fact539 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact550 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic8 _ _ _ fact536 fact544 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact551 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic58 _ _ _ _ fact519 fact548 fact550 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)) (h3 := h3))
theorem fact552 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic10 _ _ _ fact538 fact523 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact553 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic14 _ _ _ fact535 fact552 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact554 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic9 _ _ _ fact534 fact550 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact555 : ¬(TotallySeparatedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ fact552 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact556 : T25Space TopologyByExample.KnasterRudinBouquet :=
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact557 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic10 _ _ _ fact538 fact544 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact558 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact559 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact560 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact561 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact562 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ _ fact560 fact561 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact563 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact564 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1021 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1020 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact563 h1021
    exact h1020
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact565 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1023 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1022 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact563 h1023
    exact h1022
theorem fact566 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact567 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ _ fact564 fact565 fact566 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact568 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ _ fact565 fact566 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact569 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact570 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact569 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact571 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact572 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact573 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ fact570 fact572 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact574 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact559 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact575 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact574 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact576 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact575 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact577 : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic22 _ _ fact570 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact578 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact565 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact579 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact580 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ fact579 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact581 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact568 fact580 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition582 : Nonempty TopologyByExample.OpenLongRay := by
  have h1051 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h1051
theorem fact583 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h1052 : Nonempty TopologyByExample.OpenLongRay := condition582
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact584 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ fact583 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact585 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ _ fact560 fact561 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact586 : ¬(IndiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact561 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact587 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact561 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact588 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact589 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ fact588 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact590 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact591 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ _ fact565 fact566 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact592 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact559 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact593 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact558 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact594 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ _ fact565 fact566 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact595 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact596 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact597 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact596 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact598 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ _ fact595 fact597 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact599 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ _ fact598 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact600 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ _ fact568 fact586 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact601 : ¬(Subsingleton (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic11 _ _ fact577 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact602 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ fact578 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact603 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic37 _ _ _ fact565 fact566 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact604 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact572 fact597 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact605 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ fact604 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact606 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact595 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact607 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact606 fact597 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact608 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ fact607 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact609 : TopologyByExample.HomogeneousSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_homogeneous
theorem fact610 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenProblemSpaceProperties.openLongRay_not_bihomogeneous
theorem fact611 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ fact610 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.OpenLongRay)))
theorem fact612 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ _ fact609 fact611 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.OpenLongRay)))
theorem fact613 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ fact612 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
theorem fact614 : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ fact565 fact566 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact615 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact588 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact616 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact572 fact615 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact617 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ fact616 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact618 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact619 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ _ fact138 fact618 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact620 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLine) :=
  propLogic59 _ _ _ fact162 fact165 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact621 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact622 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1118 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h1117 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact137 h1118
    exact h1117
theorem fact623 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact624 : RegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact138 fact623 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact625 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact624 fact623 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact626 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact618 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact627 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact628 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact627 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact629 : ¬(Finite TopologyByExample.LongLine) :=
  propLogic11 _ _ fact132 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact630 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic6 _ _ _ fact625 fact169 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact631 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LongLine) :=
  propLogic11 _ _ fact620 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LongLine)))
theorem fact632 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact633 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact634 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact633 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact635 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact622 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact636 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact148 fact132 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact637 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic36 _ _ _ fact625 fact632 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact638 : ¬(Subsingleton TopologyByExample.LongLine) :=
  propLogic11 _ _ fact629 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.LongLine)))
theorem fact639 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact626 fact165 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact640 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact633 fact165 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact641 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic11 _ _ fact639 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact642 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact156 fact132 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact643 : T25Space TopologyByExample.LongLine :=
  propLogic39 _ _ _ fact169 fact624 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact644 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact626 fact632 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact645 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact646 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic2 _ _ fact645 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact647 : ¬(FirstCountableTopology TopologyByExample.Mysior) := TopologyByExample.Mysior.not_firstCountableTopology
theorem fact648 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact647 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Mysior)))
theorem fact649 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Mysior) :=
  propLogic2 _ _ fact648 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Mysior)))
theorem fact650 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact651 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact650 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact652 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact653 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic36 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact654 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic2 _ _ fact653 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact655 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact656 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact657 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact656 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact658 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic2 _ _ fact645 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact659 : ¬(PreconnectedSpace TopologyByExample.Mysior) :=
  propLogic59 _ _ _ fact657 fact658 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact660 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact656 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact661 : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem fact662 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic54 _ _ _ fact661 fact658 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact663 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic54 _ _ _ fact657 fact658 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact664 : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact663 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact665 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact652 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact666 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact667 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact666 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem fact668 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogic14 _ _ _ fact661 fact667 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem fact669 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact652 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact670 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact671 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact672 : T0Space TopologyByExample.Mysior :=
  propLogic3 _ _ fact671 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact673 : T2Space TopologyByExample.Mysior :=
  propLogic3 _ _ fact656 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem fact674 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic4 _ _ fact657 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact675 : T25Space TopologyByExample.Mysior :=
  propLogic4 _ _ fact656 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact676 : ¬(ZeroDimensionalSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact655 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Mysior)))
theorem fact677 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact678 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact679 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact680 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact681 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact680 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact682 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact683 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact682 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact684 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic8 _ _ _ fact681 fact683 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact685 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic14 _ _ _ fact679 fact684 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact686 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic31 _ _ fact685 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact687 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact688 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic3 _ _ fact687 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact689 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact690 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact689 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact691 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic3 _ _ fact690 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact692 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact693 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact692 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition694 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1229 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1229
theorem fact695 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1230 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition694
  propLogic3 _ _ fact693 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact696 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic21 _ _ fact695 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact697 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact698 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic22 _ _ fact682 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact699 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact679 fact683 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact700 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ _ fact680 fact699 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact701 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic60 _ _ _ _ fact693 fact700 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact702 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact703 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact677 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact704 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic60 _ _ _ _ fact693 fact700 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact705 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact706 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic27 _ _ fact315 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact707 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic61 _ _ _ fact705 fact706 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact708 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact299 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact709 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact303 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact710 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact711 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic62 _ _ _ fact708 fact710 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact712 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact711 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact713 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic30 _ _ fact712 («conditional_rule.open-extension-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact714 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact715 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact716 : NormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact717 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact718 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic27 _ _ fact309 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact719 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) :=
  propLogic27 _ _ fact718 («conditional_rule.open-extension-t0» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact720 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic61 _ _ _ fact230 fact315 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact721 : CompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition722 : Nonempty (ℝ × WithTopology Bool ⊤) := by
  have h1283 : Nonempty ℝ := condition232
  let : Nonempty ℝ := h1283
  have h1284 : Nonempty (WithTopology Bool ⊤) := condition233
  let : Nonempty (WithTopology Bool ⊤) := h1284
  have h1282 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  exact h1282
theorem fact723 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1285 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact724 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact244 («conditional_rule.open-extension-completely-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact725 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1290 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact726 : PreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact727 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact728 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact727 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))))
theorem fact729 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1299 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact730 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1302 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact731 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact732 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic63 _ _ fact313 («conditional_rule.open-extension-dispersion-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact733 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic64 _ _ _ fact278 fact720 («conditional_rule.open-extension-locally-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact734 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact283 («conditional_rule.open-extension-locally-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact735 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact284 («conditional_rule.open-extension-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact736 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1315 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact737 : NormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact738 : ParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact739 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact740 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1324 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact741 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1327 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact742 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic27 _ _ fact300 («conditional_rule.open-extension-scattered» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact743 : ¬(T0Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic27 _ _ fact309 («conditional_rule.open-extension-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact744 : ¬(T1Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1334 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact745 : ¬(T2Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1337 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact746 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1340 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact747 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1343 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact748 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1346 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact749 : ¬(T25Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1349 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-urysohn» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact750 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1352 : Nonempty (ℝ × WithTopology Bool ⊤) := condition722
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact751 : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact235 («conditional_rule.open-extension-countable» (X := (WithTopology Bool ⊤)))
theorem fact752 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1359 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-discrete» (X := (WithTopology Bool ⊤)))
theorem fact753 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic11 _ _ fact752 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact754 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic15 _ _ _ fact751 fact753 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact755 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1364 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact756 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact411 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact757 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1369 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact758 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact759 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact760 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact759 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact761 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1378 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (WithTopology Bool ⊤)))
theorem fact762 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact763 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic65 _ _ _ fact416 («conditional_rule.open-extension-locally-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact764 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact282 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact765 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic30 _ _ fact281 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact766 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1389 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact767 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact768 : ParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact769 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact770 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1398 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact771 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1401 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact772 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic27 _ _ fact238 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact773 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1406 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact774 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1409 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact775 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1412 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact776 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1415 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact777 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1418 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact778 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1421 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact779 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1424 : Nonempty (WithTopology Bool ⊤) := condition233
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact780 : Countable ℚ := inferInstance
theorem fact781 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact782 : T2Space ℚ :=
  propLogic4 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact783 : T1Space ℚ :=
  propLogic3 _ _ fact782 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact784 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic0 _ _ _ fact780 fact783 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition785 : Nonempty ℚ := by
  have h1433 : Nonempty ℚ := inferInstance
  exact h1433
theorem fact786 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1434 : Nonempty ℚ := condition785
  propLogic28 _ _ fact784 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (ℚ)))
theorem fact787 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1437 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℚ)))
theorem fact788 : PerfectlyNormalSpace ℚ :=
  propLogic4 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact789 : CompletelyNormalSpace ℚ :=
  propLogic3 _ _ fact788 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact790 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic30 _ _ fact789 («conditional_rule.open-extension-completely-normal» (X := (ℚ)))
theorem fact791 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1446 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem fact792 : PreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
theorem fact793 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1451 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem fact794 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1454 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℚ)))
theorem fact795 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (ℚ)))
theorem fact796 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact797 : CompletelyRegularSpace ℚ :=
  propLogic4 _ _ fact796 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact798 : ZeroDimensionalSpace ℚ :=
  propLogic39 _ _ _ fact780 fact797 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact799 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact800 : SecondCountableTopology ℚ :=
  propLogic0 _ _ _ fact780 fact799 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact801 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic66 _ _ _ _ fact798 fact800 fact783 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem fact802 : TotallyDisconnectedSpace ℚ :=
  propLogic6 _ _ _ fact801 fact784 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem fact803 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic67 _ _ fact802 («conditional_rule.open-extension-dispersion-point» (X := (ℚ)))
theorem fact804 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic3 _ _ fact780 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact805 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact806 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact807 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic36 _ _ _ fact804 fact806 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact808 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic65 _ _ _ fact807 («conditional_rule.open-extension-locally-arc-connected» (X := (ℚ)))
theorem fact809 : ¬(LocallyCompactSpace ℚ) :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact810 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic2 _ _ fact809 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact811 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic54 _ _ _ fact798 fact810 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem fact812 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic27 _ _ fact811 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem fact813 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic13 _ _ _ fact782 fact807 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact814 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic27 _ _ fact813 («conditional_rule.open-extension-locally-path-connected» (X := (ℚ)))
theorem fact815 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1493 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem fact816 : NormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (ℚ)))
theorem fact817 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (ℚ)))
theorem fact818 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1500 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℚ)))
theorem fact819 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1503 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (ℚ)))
theorem fact820 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact821 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic68 _ _ _ fact820 fact796 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact822 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic27 _ _ fact821 («conditional_rule.open-extension-scattered» (X := (ℚ)))
theorem fact823 : T0Space ℚ :=
  propLogic3 _ _ fact783 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact824 : T0Space (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic30 _ _ fact823 («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem fact825 : ¬(T1Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1514 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact826 : ¬(T2Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1517 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem fact827 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1520 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
theorem fact828 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1523 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem fact829 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1526 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
theorem fact830 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic29 _ («conditional_rule.open-extension-ultraconnected» (X := (ℚ)))
theorem fact831 : ¬(T25Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1531 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-urysohn» (X := (ℚ)))
theorem fact832 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1534 : Nonempty ℚ := condition785
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
theorem fact833 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact834 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact835 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic12 _ _ _ fact270 fact834 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
theorem fact836 : ¬(CountablyCompactSpace ℝ) :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact837 : FirstCountableTopology ℝ :=
  propLogic3 _ _ fact302 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact838 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact839 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic4 _ _ fact838 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact840 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic3 _ _ fact839 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact841 : TopologyByExample.HasClosedPoint ℝ :=
  have _h1549 : Nonempty ℝ := condition232
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact842 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic11 _ _ fact835 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
theorem fact843 : ¬(PreirreducibleSpace ℝ) :=
  propLogic59 _ _ _ fact270 fact261 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (ℝ)))
theorem fact844 : ¬(TopologyByExample.HereditarilyConnectedSpace ℝ) :=
  propLogic2 _ _ fact843 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℝ)))
theorem fact845 : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
theorem fact846 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic9 _ _ _ fact833 fact261 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact847 : T0Space ℝ :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact848 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic11 _ _ fact834 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact849 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic36 _ _ _ fact250 fact261 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact850 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic11 _ _ fact848 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact851 : ¬(TopologyByExample.UltraconnectedSpace ℝ) :=
  propLogic11 _ _ fact306 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (ℝ)))
theorem fact852 : T25Space ℝ :=
  propLogic4 _ _ fact840 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact853 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact854 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h1573 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1573
  have h1574 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1573
    exact (inferInstance))
  let : Nonempty ℝ := h1574
  have h1575 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1575
  have h1576 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1577 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1573
    let h_nonempty := h1574
    let h_no_bot := h1575
    let h_embeds_in_reals := h1576
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1573
    let h_nonempty := h1574
    let h_no_bot := h1575
    let h_embeds_in_reals := h1576
    let h_countable_coinitial := h1577
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact855 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact854 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact856 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact857 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact858 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem fact859 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact853 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact860 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact859 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact861 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h1587 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1587
  have h1588 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1587
    exact (inferInstance))
  let : Nonempty ℝ := h1588
  have h1589 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1589
  have h1590 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1591 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1587
    let h_nonempty := h1588
    let h_no_bot := h1589
    let h_embeds_in_reals := h1590
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1587
    let h_nonempty := h1588
    let h_no_bot := h1589
    let h_embeds_in_reals := h1590
    let h_countable_coinitial := h1591
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact862 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact861 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact863 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact856 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact864 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact857 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact865 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact857 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact866 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact867 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact868 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact867 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact869 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact868 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem fact870 : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem fact871 : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact862 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact872 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact864 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℝ)))
theorem fact873 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h1613 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1613
  (by
    let X := ℝ
    let h_nontrivial := h1613
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact874 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact875 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact866 fact854 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact876 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact868 fact863 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact877 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1621 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1621
  have h1622 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1621
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1622
  have h1623 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1623
  have h1624 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1624
  have h1625 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1621
    let h_nonempty := h1622
    let h_no_bot := h1623
    let h_countable := h1624
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1621
    let h_nonempty := h1622
    let h_no_bot := h1623
    let h_countable := h1624
    let h_countable_coinitial := h1625
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact878 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact877 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact879 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact880 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact879 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact881 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact882 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact883 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1637 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1637
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1637
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact884 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic59 _ _ _ fact882 fact883 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact885 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic10 _ _ _ fact881 fact884 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact886 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact885 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact887 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact888 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact887 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact889 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact888 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact890 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1648 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1648
  have h1649 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1648
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1649
  have h1650 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1650
  have h1651 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1651
  have h1652 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1648
    let h_nonempty := h1649
    let h_no_bot := h1650
    let h_countable := h1651
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1648
    let h_nonempty := h1649
    let h_no_bot := h1650
    let h_countable := h1651
    let h_countable_coinitial := h1652
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact891 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact890 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact892 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact893 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic69 _ _ _ fact892 fact883 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact894 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic14 _ _ _ fact893 fact883 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact895 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact896 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact895 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact897 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact880 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact898 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact891 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact899 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact891 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact900 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h1670 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h1670
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h1670
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact901 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact881 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact902 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic10 _ _ _ fact896 fact899 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact903 : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem fact904 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact903 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact905 : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact906 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
theorem fact907 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RoyLattice.Space) :=
  propLogic68 _ _ _ fact906 fact903 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.RoyLattice.Space)) (h2 := h2))
theorem fact908 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic14 _ _ _ fact905 fact907 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact909 : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact905 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact910 : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem fact911 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact910 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition912 : Nonempty TopologyByExample.RoyLattice.Space := by
  have h1688 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  exact h1688
theorem fact913 : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h1689 : Nonempty TopologyByExample.RoyLattice.Space := condition912
  propLogic11 _ _ fact906 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact914 : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic70 _ _ _ _ _ fact909 fact911 fact904 fact913 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact915 : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic2 _ _ fact914 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact916 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem fact917 : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact918 : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic2 _ _ fact917 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact919 : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact904 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact920 : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic5 _ _ _ fact909 fact911 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact921 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact922 : ¬(DiscreteTopology TopologyByExample.RoyLattice.Space) :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact923 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ _ fact919 fact905 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact924 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogic15 _ _ _ fact923 fact913 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact925 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic2 _ _ fact917 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact926 : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic54 _ _ _ fact911 fact914 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact927 : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic11 _ _ fact915 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact928 : T1Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact911 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact929 : T0Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact928 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact930 : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic10 _ _ _ fact919 fact922 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact931 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ _ fact904 fact911 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact932 : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic11 _ _ fact930 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact933 : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic11 _ _ fact918 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact934 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact935 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact936 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact935 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact937 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic54 _ _ _ fact934 fact936 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact938 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact937 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact939 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact940 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact939 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact941 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact940 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact942 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact941 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact943 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact944 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact934 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact945 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact944 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact946 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic5 _ _ _ fact943 fact945 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact947 : PreconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact948 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact935 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact949 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact950 : ¬(∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) := by
  have h1751 : (∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace)
  have h1750 : ¬(∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) := propLogic11 (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) (∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) fact939 h1751
  exact h1750
theorem fact951 : ¬(DiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact950 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact952 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact944 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact953 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic6 _ _ _ fact946 fact952 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition954 : Nonempty TopologyByExample.RudinBernsteinSpace := by
  have h1758 : Nonempty TopologyByExample.RudinBernsteinSpace := inferInstance
  exact h1758
theorem fact955 : TopologyByExample.HasClosedPoint TopologyByExample.RudinBernsteinSpace :=
  have _h1759 : Nonempty TopologyByExample.RudinBernsteinSpace := condition954
  propLogic3 _ _ fact944 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact956 : ¬(IndiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact940 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact957 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic13 _ _ _ fact944 fact949 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact958 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact959 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic13 _ _ _ fact958 fact951 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact960 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact959 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact961 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact962 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact948 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact963 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ _ fact943 fact957 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact964 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact946 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact965 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic10 _ _ _ fact947 fact951 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact966 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic14 _ _ _ fact944 fact965 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact967 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic8 _ _ _ fact945 fact956 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact968 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic9 _ _ _ fact943 fact967 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact969 : ¬(TotallySeparatedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact965 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact970 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact953 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact971 : ¬(ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic10 _ _ _ fact961 fact940 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact972 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
theorem fact973 : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem fact974 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact975 : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact976 : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact973 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact977 : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact976 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact978 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact977 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact979 : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem fact980 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact981 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact982 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact981 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact983 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact973 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact984 : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem fact985 : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
theorem fact986 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact987 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact988 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact989 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact990 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ fact402 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact991 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h1813 : Nonempty TopologyByExample.WarsawCircle := condition377
  propLogic10 _ _ _ fact380 fact986 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact992 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic71 _ _ _ _ fact428 fact990 fact991 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
theorem fact993 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic2 _ _ fact990 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact994 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic2 _ _ fact990 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact995 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1822 : Nonempty TopologyByExample.WarsawCircle := condition377
  propLogic11 _ _ fact986 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact996 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact427 fact995 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact997 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact404 fact991 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact998 : T0Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact376 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact999 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic10 _ _ _ fact390 fact987 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1000 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic36 _ _ _ fact428 fact995 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1001 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ fact999 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1002 : T25Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact989 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact1003 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic10 _ _ _ fact390 fact993 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1004 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1005 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1004 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1006 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h1843 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h1843
theorem fact1007 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h1844 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1006
  propLogic3 _ _ fact1005 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1008 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact1009 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1008 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1010 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1009 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1011 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h1851 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h1851
theorem fact1012 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h1852 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition1011
  propLogic3 _ _ fact1010 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1013 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1014 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1013 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1015 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1016 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic1 _ _ _ fact1004 fact1015 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1017 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic72 _ _ _ _ fact1014 fact1016 fact1004 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1018 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact1019 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1018 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1020 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact1021 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ _ fact1019 fact1020 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1022 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic1 _ _ _ fact1009 fact1021 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1023 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic73 _ _ _ _ _ fact1007 fact1012 fact1017 fact1022 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1024 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic73 _ _ _ _ _ fact1007 fact1012 fact1014 fact1019 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1025 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1026 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space))) :=
  propLogic74 _ _ _ _ _ fact1007 fact1012 fact1025 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1027 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic29 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1028 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1015 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1029 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1020 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1030 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1007 fact1012 fact1028 fact1029 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1031 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ _ fact1014 fact1015 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1032 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1007 fact1012 fact1031 fact1021 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1033 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1007 fact1012 fact1013 fact1018 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1034 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1005 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1035 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1010 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1036 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1007 fact1012 fact1034 fact1035 («conditional_rule.wedge-t0» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1037 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1007 fact1012 fact1005 fact1010 («conditional_rule.wedge-t1» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1038 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1007 fact1012 fact1004 fact1009 («conditional_rule.wedge-t2» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1039 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact584 fact156 fact558 fact619 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1040 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic77 _ _ _ _ _ fact584 fact156 fact132 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1041 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact584 fact156 fact567 fact622 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1042 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact584 fact156 fact573 fact626 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1043 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic76 _ _ _ _ _ fact584 fact156 fact576 fact628 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1044 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic29 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1045 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact584 fact156 fact560 fact634 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1046 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ _ _ fact584 fact156 fact561 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1047 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact584 fact156 fact591 fact635 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1048 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic80 _ _ _ _ _ fact584 fact156 fact636 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1049 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ fact584 fact156 fact593 fact618 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1050 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ _ _ fact584 fact156 fact589 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1051 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic81 _ _ _ _ _ fact715 fact156 fact707 fact619 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1052 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic81 _ _ _ _ _ fact715 fact156 fact713 fact622 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1053 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic81 _ _ _ _ _ fact715 fact156 fact714 fact626 («conditional_rule.wedge-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1054 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic29 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1055 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic82 _ _ _ _ _ fact715 fact156 fact716 fact635 («conditional_rule.wedge-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1056 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic82 _ _ _ _ _ fact715 fact156 fact717 fact618 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1057 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine))) :=
  propLogic83 _ _ _ _ _ fact715 fact156 fact719 («conditional_rule.wedge-t0» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
