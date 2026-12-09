/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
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
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InterlockingMetacompact
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem fact1 : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact2 : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic20 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact4 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic31 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact6 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact7 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ _ fact0 fact6 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact8 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact10 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact11 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact12 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact13 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact14 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact15 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact16 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic8 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact17 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic21 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact18 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact19 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact20 : T0Space TopologyByExample.Balogh.Arcs :=
  propLogic8 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact21 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogic17 _ _ _ fact17 fact20 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition22 : Nonempty TopologyByExample.Balogh.Arcs := by
  have h36 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  exact h36
theorem fact23 : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h37 : Nonempty TopologyByExample.Balogh.Arcs := condition22
  propLogic8 _ _ fact15 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact24 : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact25 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic31 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact26 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact27 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact28 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact29 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic32 _ _ _ fact25 fact19 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact30 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic33 _ _ _ fact17 fact24 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact31 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic19 _ _ _ fact1 fact19 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact32 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic26 _ _ _ fact2 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact33 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact34 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact35 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic19 _ _ _ fact26 fact10 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact36 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact37 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact38 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic8 _ _ fact37 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact39 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact40 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact41 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact42 : T0Space TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact43 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic17 _ _ _ fact38 fact42 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact44 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact45 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact46 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact47 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact48 : T1Space TopologyByExample.Balogh.Space :=
  propLogic8 _ _ fact47 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact49 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic20 _ _ _ fact41 fact48 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact50 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact51 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic24 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact52 : T25Space TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact53 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact54 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact55 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition56 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h92 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h92
theorem fact57 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h93 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition56
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact58 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ _ fact53 fact57 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact59 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact60 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h98 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition56
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact61 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact62 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact63 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact60 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact64 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact65 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact66 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact65 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact67 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact68 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact69 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic21 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact70 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact53 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact71 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic21 _ _ _ fact69 fact71 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact73 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact74 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact65 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact75 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact74 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact77 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact76 fact61 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact78 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact80 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact79 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact81 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h133 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition56
  propLogic8 _ _ fact70 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact83 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact84 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic106 _ _ _ _ _ fact82 fact69 fact83 fact77 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact85 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact86 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ fact76 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact87 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact53 fact78 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact88 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact89 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact90 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ _ fact80 fact57 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact91 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic19 _ _ _ fact73 fact78 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact92 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact93 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact94 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic19 _ _ _ fact86 fact61 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact95 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic19 _ _ _ fact73 fact85 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact96 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact97 : ¬(Subsingleton Bool) :=
  have h167 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h167
  (by
    let X := Bool
    let h_nontrivial := h167
    exact (not_subsingleton X))
theorem fact98 : ¬(PreconnectedSpace Bool) :=
  propLogic16 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact99 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact100 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic30 _ _ fact99 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact101 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact102 : Finite Bool :=
  have h175 : Finite Bool := inferInstance
  let : Finite Bool := h175
  (by
    let X := Bool
    let h_finite := h175
    exact (inferInstance))
theorem fact103 : CompactSpace Bool :=
  propLogic8 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact104 : CompactSpace (ℕ → Bool) :=
  propLogic63 _ _ fact103 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact105 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact106 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h179 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h178 : CompletelyNormalSpace (ℕ → Bool) := propLogic8 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact105 h179
    exact h178
theorem fact107 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact108 : CompletelyRegularSpace Bool :=
  propLogic8 _ _ fact107 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact109 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic63 _ _ fact108 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact110 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic30 _ _ fact98 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact111 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic107 _ _ fact103 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact112 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact113 : T2Space Bool :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact114 : T2Space (ℕ → Bool) :=
  propLogic63 _ _ fact113 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact115 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic21 _ _ _ fact111 fact114 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact116 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic8 _ _ fact115 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact117 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic108 _ _ fact97 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact118 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact119 : FirstCountableTopology Bool :=
  propLogic8 _ _ fact118 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact120 : FirstCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ fact119 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact121 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact122 : TotallySeparatedSpace Bool :=
  propLogic109 _ _ _ fact121 fact98 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact123 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic8 _ _ fact122 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact124 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic63 _ _ fact123 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact125 : T1Space Bool :=
  propLogic8 _ _ fact113 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact126 : T1Space (ℕ → Bool) :=
  propLogic63 _ _ fact125 («conditional_rule.countable-power-t1» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition127 : Nonempty (ℕ → Bool) := by
  have h221 : Nonempty (ℕ → Bool) := inferInstance
  exact h221
theorem fact128 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  have _h222 : Nonempty (ℕ → Bool) := condition127
  propLogic8 _ _ fact126 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → Bool)))
theorem fact129 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic110 _ _ _ fact99 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact130 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact131 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic111 _ _ _ fact98 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact132 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ fact112 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact133 : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact106 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact134 : ParacompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact135 : RegularSpace Bool :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact136 : RegularSpace (ℕ → Bool) :=
  propLogic63 _ _ fact135 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact137 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic108 _ _ fact97 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact138 : SecondCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ fact118 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact139 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact140 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic30 _ _ fact139 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact141 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact142 : T0Space Bool :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact143 : T0Space (ℕ → Bool) :=
  propLogic63 _ _ fact142 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact144 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact145 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic8 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact146 : TotallyDisconnectedSpace Bool :=
  propLogic112 _ _ _ _ fact103 fact144 fact145 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact147 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ fact146 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact148 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact149 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ fact148 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact150 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic63 _ _ fact122 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact151 : T25Space Bool :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact152 : T25Space (ℕ → Bool) :=
  propLogic63 _ _ fact151 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact153 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic63 _ _ fact107 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact154 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact155 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact156 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact157 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact158 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic8 _ _ fact157 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact159 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact160 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact156 fact155 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact161 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact159 fact160 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact162 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact158 fact161 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact163 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic32 _ _ _ fact156 fact162 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact164 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact165 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact166 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact167 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic8 _ _ fact156 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact168 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic113 _ _ _ _ fact158 fact167 fact160 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact169 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic8 _ _ fact157 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact170 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic8 _ _ fact167 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact171 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact172 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic19 _ _ _ fact169 fact171 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact173 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact174 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact175 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact176 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic16 _ _ _ fact157 fact175 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition177 : Nonempty TopologyByExample.CofiniteRealChain := by
  have h309 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h309
theorem fact178 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h310 : Nonempty TopologyByExample.CofiniteRealChain := condition177
  propLogic8 _ _ fact159 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact179 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact180 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic32 _ _ _ fact167 fact160 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact181 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic8 _ _ fact156 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact182 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic26 _ _ _ fact181 fact155 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact183 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic114 _ _ _ _ fact179 fact180 fact182 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact184 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact185 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact186 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic8 _ _ fact185 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact187 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact166 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact188 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic32 _ _ _ fact156 fact162 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact189 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic13 _ _ _ fact154 fact175 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact190 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic8 _ _ fact159 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact191 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic19 _ _ _ fact169 fact175 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact192 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic33 _ _ _ fact179 fact175 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact193 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact191 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact194 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact163 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact195 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem fact196 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem fact197 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem fact198 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact199 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact200 : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact201 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ _ fact196 fact200 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact202 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact203 : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact204 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact205 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact206 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact207 : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact208 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact209 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic8 _ _ fact208 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact210 : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem fact211 : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact210 fact202 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem fact212 : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic11 _ _ _ fact209 fact211 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact213 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact214 : ¬(IndiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact215 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ _ fact208 fact214 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact216 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact217 : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic8 _ _ fact216 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact218 : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact200 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact219 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic16 _ _ _ fact208 fact218 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition220 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := by
  have h383 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  exact h383
theorem fact221 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h384 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := condition220
  propLogic8 _ _ fact210 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact222 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact201 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact223 : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact224 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact225 : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact226 : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic19 _ _ _ fact207 fact214 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact227 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic32 _ _ _ fact196 fact200 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact228 : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic19 _ _ _ fact207 fact218 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact229 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic19 _ _ _ fact217 fact200 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact230 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic26 _ _ _ fact224 fact200 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact231 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact229 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact232 : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact233 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic19 _ _ _ fact223 fact204 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact234 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact235 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition236 : Nonempty ℝ := by
  have h411 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition237 : Nonempty (WithTopology Bool ⊤) := by
  have h414 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h414
  have h413 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h414
    exact (inferInstance))
  exact h413
theorem fact238 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h412 : Nonempty ℝ := condition236
  have _h415 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic92 _ _ _ fact235 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact239 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact240 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact241 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h423 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h423
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h423
    exact (not_subsingleton X))
theorem fact242 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact243 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact244 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact239 fact243 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact245 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h427 : Nonempty ℝ := condition236
  have _h428 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact244 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact246 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact247 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h432 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h431 : CompletelyNormalSpace ℝ := propLogic8 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact246 h432
    exact h431
theorem fact248 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h433 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic39 _ _ _ fact240 fact247 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact249 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact250 : CompletelyRegularSpace ℝ :=
  propLogic8 _ _ fact249 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact251 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact252 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact251 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact253 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact250 fact252 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact254 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact255 : PreconnectedSpace ℝ :=
  propLogic8 _ _ fact254 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact256 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact240 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact257 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact255 fact256 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact258 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact259 : SigmaCompactSpace ℝ :=
  propLogic8 _ _ fact258 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact260 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h455 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h454 : T2Space ℝ := propLogic4 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact246 h455
    exact h454
theorem fact261 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic21 _ _ _ fact259 fact260 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact262 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic8 _ _ fact261 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact263 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact264 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic93 _ _ _ _ _ fact262 fact263 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact265 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact266 : ¬(Subsingleton ℝ) :=
  have _h463 : Nonempty ℝ := condition236
  propLogic5 _ _ fact265 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact267 : ¬(DiscreteTopology ℝ) :=
  propLogic22 _ _ _ fact255 fact266 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact268 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h466 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic78 _ _ fact267 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact269 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact240 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact270 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact271 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact270 fact241 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact272 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h475 : Nonempty ℝ := condition236
  have _h476 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact271 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact273 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact274 : BaireSpace ℝ :=
  propLogic8 _ _ fact273 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact275 : T1Space ℝ :=
  propLogic8 _ _ fact260 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact276 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact277 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact278 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact279 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic9 _ _ _ fact278 fact267 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact280 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact281 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact256 fact280 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact282 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h493 : Nonempty ℝ := condition236
  have _h494 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ fact274 fact275 fact279 fact281 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact283 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact284 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact285 : LocallyConnectedSpace ℝ :=
  propLogic8 _ _ fact284 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact286 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact287 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact286 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact288 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact285 fact287 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact289 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact290 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact291 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact239 fact241 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact292 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact293 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact294 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h515 : Nonempty ℝ := condition236
  have _h516 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact293 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact295 : NormalSpace ℝ :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact296 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact273 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact297 : PerfectlyNormalSpace ℝ :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact298 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic8 _ _ fact297 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact299 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact300 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact301 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ fact295 fact298 fact263 fact299 fact300 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact302 : ParacompactSpace ℝ :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact303 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic80 _ _ _ fact302 fact263 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact304 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact305 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h538 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic44 _ _ _ fact240 fact297 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact306 : RegularSpace ℝ :=
  propLogic4 _ _ fact250 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact307 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact306 fact299 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact308 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h545 : Nonempty ℝ := condition236
  have _h546 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact243 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact309 : LindelofSpace ℝ :=
  propLogic8 _ _ fact259 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact310 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic23 _ _ _ fact296 fact309 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact311 : SecondCountableTopology ℝ :=
  propLogic17 _ _ _ fact296 fact310 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact312 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact311 fact300 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact313 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact249 fact235 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact314 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic5 _ _ fact313 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact315 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h561 : Nonempty ℝ := condition236
  have _h562 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic92 _ _ _ fact314 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact316 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact268 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact317 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h567 : Nonempty ℝ := condition236
  have _h568 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact242 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact318 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact242 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact319 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h573 : Nonempty ℝ := condition236
  have _h574 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact318 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact320 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h577 : Nonempty ℝ := condition236
  have _h578 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact292 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact321 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h581 : Nonempty ℝ := condition236
  have _h582 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact281 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact322 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact286 fact280 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact323 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h587 : Nonempty ℝ := condition236
  have _h588 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact322 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact324 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact292 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact325 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h593 : Nonempty ℝ := condition236
  have _h594 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact324 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact326 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact292 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact327 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h599 : Nonempty ℝ := condition236
  have _h600 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic25 _ _ _ fact326 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact328 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact235 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact329 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic19 _ _ _ fact255 fact328 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact330 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h607 : Nonempty ℝ := condition236
  have _h608 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic92 _ _ _ fact329 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact331 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
theorem fact332 : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic55 _ _ fact331 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1))
theorem fact333 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact334 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact335 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact336 : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ fact335 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact337 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact338 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact339 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic21 _ _ _ fact337 fact338 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact340 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact341 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ fact340 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact342 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ fact341 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact343 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic21 _ _ _ fact339 fact342 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact344 : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact345 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ fact335 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact346 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ fact345 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact347 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact348 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ fact347 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact349 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact350 : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
theorem fact351 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) :=
  propLogic9 _ _ _ fact350 fact344 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact352 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ fact341 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact353 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact340 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact354 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact355 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic23 _ _ _ fact352 fact349 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact356 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic33 _ _ _ fact352 fact354 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic8 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact358 : PerfectlyNormalSpace Bool :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact359 : CompletelyNormalSpace Bool :=
  propLogic8 _ _ fact358 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact360 : TopologyByExample.FullyT4Space Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact361 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic8 _ _ fact360 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact362 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic8 _ _ fact361 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact363 : ExtremallyDisconnected Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact364 : ¬(PreirreducibleSpace Bool) :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact365 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact366 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact367 : LocallyPathConnectedSpace Bool :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact368 : NormalSpace Bool :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact369 : ParacompactSpace Bool :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact370 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact371 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition372 : Nonempty TopologyByExample.Gao.Space := by
  have h681 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h681
theorem fact373 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h682 : Nonempty TopologyByExample.Gao.Space := condition372
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact374 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem fact375 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact376 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact375 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact377 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact378 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact379 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact380 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact381 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact382 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic12 _ _ _ fact380 fact381 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact383 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact384 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact379 fact383 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact385 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact386 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact387 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact388 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact389 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic8 _ _ fact388 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact390 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic8 _ _ fact389 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact391 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact392 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact393 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact394 : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact374 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem fact395 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogic16 _ _ _ fact385 fact394 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact396 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact397 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact375 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact398 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact399 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic32 _ _ _ fact398 fact397 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact400 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact401 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic8 _ _ fact388 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact402 : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact376 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact403 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact376 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact404 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact405 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact406 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact405 fact376 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact407 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact373 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem fact408 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact409 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic19 _ _ _ fact391 fact397 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact410 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic32 _ _ _ fact380 fact393 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact411 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic33 _ _ _ fact389 fact394 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact412 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact399 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact413 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact399 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact414 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic19 _ _ _ fact380 fact381 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact415 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact416 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact417 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic31 _ _ _ fact415 fact416 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact418 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact419 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact420 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact421 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact422 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ _ fact419 fact421 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact423 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic32 _ _ _ fact418 fact422 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact424 : ¬(CompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact423 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact425 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact426 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact425 fact420 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact427 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic8 _ _ fact418 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact428 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic26 _ _ _ fact427 fact421 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact429 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact419 fact428 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact430 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact431 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic8 _ _ fact416 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact432 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
theorem fact433 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic19 _ _ _ fact425 fact420 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact434 : ¬(DiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact435 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact436 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic16 _ _ _ fact419 fact435 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact437 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic8 _ _ fact415 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition438 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h779 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h779
theorem fact439 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h780 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition438
  propLogic8 _ _ fact437 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact440 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact425 fact420 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact441 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact442 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact436 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact443 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact444 : ¬(ParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic11 _ _ _ fact415 fact429 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact445 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact430 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact446 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic13 _ _ _ fact417 fact435 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact447 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic8 _ _ fact437 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact448 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic33 _ _ _ fact416 fact435 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact449 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact450 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact436 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact451 : T25Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic23 _ _ _ fact447 fact418 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact452 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact453 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition454 : Nonempty TopologyByExample.IntegerBroom := by
  have h808 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h808
theorem fact455 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h809 : Nonempty TopologyByExample.IntegerBroom := condition454
  propLogic17 _ _ _ fact452 fact453 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact456 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic37 _ _ fact455 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact457 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic48 _ _ _ fact455 fact452 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact458 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact459 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic46 _ _ _ fact455 fact458 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact460 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact461 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact460 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact462 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact463 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic46 _ _ _ fact455 fact462 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact464 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact465 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic8 _ _ fact464 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact466 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic8 _ _ fact465 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact467 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic48 _ _ _ fact455 fact466 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact468 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact469 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact468 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact470 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic8 _ _ fact469 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact471 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic48 _ _ _ fact455 fact470 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact472 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact473 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic49 _ _ _ fact455 fact472 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact474 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic47 _ _ _ fact455 fact461 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact475 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic11 _ _ _ fact473 fact474 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact476 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic5 _ _ fact475 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact477 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact478 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic3 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact479 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic5 _ _ fact456 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact480 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact481 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic47 _ _ _ fact455 fact480 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact482 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic8 _ _ fact464 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact483 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic49 _ _ _ fact455 fact482 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact484 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact485 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic49 _ _ _ fact455 fact484 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact486 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic42 _ _ fact455 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact487 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic5 _ _ fact486 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact488 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact489 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ fact488 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition490 : Nonempty TopologyByExample.RudinArcSpace := by
  have h870 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h870
theorem fact491 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h871 : Nonempty TopologyByExample.RudinArcSpace := condition490
  propLogic8 _ _ fact489 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact492 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact493 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact494 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic20 _ _ _ fact492 fact493 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact495 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic31 _ _ _ fact488 fact494 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact496 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic48 _ _ _ fact491 fact495 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact497 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic37 _ _ fact491 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact498 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact499 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact500 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact488 fact499 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact501 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact500 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact502 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ _ fact491 fact501 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact503 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact504 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact503 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact505 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ _ fact491 fact504 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact506 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact505 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact507 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact506 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact508 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ _ fact491 fact503 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact509 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact510 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ fact489 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact511 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic21 _ _ _ fact509 fact510 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact512 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic48 _ _ _ fact491 fact511 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact513 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic48 _ _ _ fact491 fact492 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact514 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ _ fact491 fact498 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact515 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ fact491 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact516 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact515 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact517 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic49 _ _ _ fact491 fact493 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact518 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ fact491 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact519 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic26 _ _ _ fact517 fact518 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact520 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact521 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact520 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact522 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic3 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact523 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact497 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact524 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ fact493 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact525 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic49 _ _ _ fact491 fact524 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact526 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic49 _ _ _ fact491 fact509 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact527 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact498 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact528 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact527 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact529 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ _ fact491 fact528 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact530 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic49 _ _ _ fact491 fact494 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact531 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact511 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact532 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic49 _ _ _ fact491 fact531 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact533 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ fact491 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact534 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact535 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ fact491 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact536 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact533 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact537 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ fact491 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact538 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact537 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact539 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact540 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact535 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact541 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact542 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact543 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact544 : T1Space TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact543 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition545 : Nonempty TopologyByExample.WarsawCircle := by
  have h968 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h968
theorem fact546 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h969 : Nonempty TopologyByExample.WarsawCircle := condition545
  propLogic8 _ _ fact544 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact547 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact548 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact547 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact549 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact546 fact548 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact550 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact551 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact552 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact551 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact553 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic21 _ _ _ fact550 fact552 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact554 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact546 fact553 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact555 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact556 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact555 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact557 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact546 fact556 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact558 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact551 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact559 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact558 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact560 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ fact559 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact561 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic48 _ _ _ fact546 fact560 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact562 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic3 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact563 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact564 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic47 _ _ _ fact546 fact563 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact565 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic17 _ _ _ fact551 fact543 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact566 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact546 fact565 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact567 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact551 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact568 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact546 fact567 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact569 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact570 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact571 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact546 fact570 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact572 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic49 _ _ _ fact546 fact550 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact573 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact574 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact575 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact576 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact575 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact577 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact578 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact579 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact578 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact580 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ _ fact577 fact579 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact581 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact577 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact582 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact578 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact583 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ _ fact581 fact582 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact584 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact573 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact585 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic8 _ _ fact584 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact586 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact587 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic8 _ _ fact586 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact588 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ _ fact577 fact575 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact589 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact590 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact577 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact591 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact589 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact592 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic33 _ _ _ fact587 fact588 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact593 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact588 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact594 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact595 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact594 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact596 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact574 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact597 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact594 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact598 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact597 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact599 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact597 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact600 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact583 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact601 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact602 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition603 : Nonempty TopologyByExample.KirchSpace := by
  have h1056 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1056
theorem fact604 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1057 : Nonempty TopologyByExample.KirchSpace := condition603
  propLogic5 _ _ fact602 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact605 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic16 _ _ _ fact601 fact604 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact606 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact607 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact608 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic68 _ _ _ _ fact606 fact607 fact604 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact609 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic8 _ _ fact601 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact610 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact611 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact612 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact611 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact613 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic117 _ _ _ _ fact610 fact606 fact612 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact614 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact613 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact615 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact612 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact616 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact615 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact617 : T1Space TopologyByExample.KirchSpace :=
  propLogic8 _ _ fact606 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact618 : R0Space TopologyByExample.KirchSpace :=
  propLogic8 _ _ fact617 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact619 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact612 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact620 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact618 fact619 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact621 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact620 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact622 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact623 : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogic17 _ _ _ fact601 fact617 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact624 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogic8 _ _ fact623 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact625 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic22 _ _ _ fact622 fact604 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact626 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact627 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact626 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact628 : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h1093 : Nonempty TopologyByExample.KirchSpace := condition603
  propLogic8 _ _ fact617 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact629 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact608 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact630 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic33 _ _ _ fact609 fact625 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact631 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic20 _ _ _ fact601 fact617 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact632 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact631 fact625 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact633 : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact606 fact620 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact634 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact606 fact605 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact635 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact621 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact636 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic18 _ _ _ fact602 fact604 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact637 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogic20 _ _ _ fact622 fact601 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact638 : T0Space TopologyByExample.KirchSpace :=
  propLogic8 _ _ fact617 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact639 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic19 _ _ _ fact622 fact604 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact640 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact626 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact641 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact619 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact642 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact643 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1124 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1123 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic8 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact642 h1124
    exact h1123
theorem fact644 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact645 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1129 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1128 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact642 h1129
    exact h1128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact646 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1130 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1127 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact645 h1130
    exact h1127
theorem fact647 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact648 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic21 _ _ _ fact646 fact647 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact649 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic21 _ _ _ fact644 fact648 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact650 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact651 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ fact650 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact652 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact653 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact654 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact653 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact655 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic83 _ _ _ _ fact651 fact652 fact654 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact656 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1142 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1141 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic8 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact645 h1142
    exact h1141
theorem fact657 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic21 _ _ _ fact648 fact647 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact658 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact659 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact644 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact660 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ fact659 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact661 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact653 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact662 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic19 _ _ _ fact643 fact661 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact663 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic2 _ _ fact662 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact664 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact665 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ fact651 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact666 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic17 _ _ _ fact657 fact665 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition667 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1160 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1160
theorem fact668 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1161 : Nonempty TopologyByExample.LexicographicHilbertCube := condition667
  propLogic8 _ _ fact651 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact669 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact655 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact670 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact655 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact671 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic91 _ _ _ _ fact658 fact651 fact670 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact672 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact653 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact673 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact674 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ fact673 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact675 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact656 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact676 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic32 _ _ _ fact674 fact672 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact677 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic19 _ _ _ fact658 fact663 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact678 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact665 fact648 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact679 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact680 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact681 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact682 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact683 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic12 _ _ _ fact681 fact682 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact684 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact685 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1189 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1188 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic8 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact684 h1189
    exact h1188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact686 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1191 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1190 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact684 h1191
    exact h1190
theorem fact687 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact688 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ _ fact685 fact686 fact687 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact689 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact686 fact687 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact690 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact691 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact690 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact692 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact693 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic8 _ _ fact692 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact694 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic41 _ _ _ fact691 fact693 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact695 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact696 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact695 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact697 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact696 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact698 : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic78 _ _ fact691 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact699 : T1Space TopologyByExample.OpenLongRay :=
  propLogic8 _ _ fact686 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact700 : T0Space TopologyByExample.OpenLongRay :=
  propLogic8 _ _ fact699 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact701 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic14 _ _ fact700 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact702 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic17 _ _ _ fact689 fact701 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact703 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic14 _ _ fact699 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition704 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h1220 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1220
theorem fact705 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h1221 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic8 _ _ fact703 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact706 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic12 _ _ _ fact681 fact682 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact707 : ¬(IndiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact682 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact708 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact682 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact709 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact710 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ fact709 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact711 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact712 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact686 fact687 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact713 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact714 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact679 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact715 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact686 fact687 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact716 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact717 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact718 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact719 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ fact716 fact718 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact720 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ fact719 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact721 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ _ fact689 fact707 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact722 : ¬(Subsingleton (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic5 _ _ fact698 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact723 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic75 _ _ _ fact686 fact687 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact724 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic19 _ _ _ fact693 fact718 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact725 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ fact724 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact726 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact716 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact727 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ fact726 fact718 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact728 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ fact727 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact729 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact724 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact730 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ fact729 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
theorem fact731 : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ fact686 fact687 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact732 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact709 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact733 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic19 _ _ _ fact693 fact732 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact734 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic45 _ _ fact733 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact735 : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact736 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem fact737 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact736 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact738 : ¬(CountablyCompactSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact737 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact739 : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact738 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MixedRay)))
theorem fact740 : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem fact741 : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact740 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact742 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact743 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact742 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact744 : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem fact745 : T0Space TopologyByExample.MixedRay := inferInstance
theorem fact746 : ¬(R0Space TopologyByExample.MixedRay) :=
  propLogic12 _ _ _ fact745 fact740 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact747 : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact746 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.MixedRay)))
theorem fact748 : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem fact749 : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact735 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact750 : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogic8 _ _ fact749 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem fact751 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact742 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact752 : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact741 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact753 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact752 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem fact754 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem fact755 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact756 : LocallyPathConnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact755 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact757 : LocallyConnectedSpace TopologyByExample.MixedRay :=
  propLogic8 _ _ fact756 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MixedRay)))
theorem fact758 : NormalSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact744 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem fact759 : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact737 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact760 : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact737 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact761 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogic32 _ _ _ fact755 fact751 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MixedRay)))
theorem fact762 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogic26 _ _ _ fact754 fact739 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.MixedRay)))
theorem fact763 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogic13 _ _ _ fact758 fact762 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem fact764 : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact740 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact765 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact740 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact766 : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogic5 _ _ fact741 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact767 : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogic33 _ _ _ fact745 fact766 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MixedRay)))
theorem fact768 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact769 : Cardinal.mk (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic8 _ _ fact768 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact770 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1332 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1332
  have h1333 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1332
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1333
  have h1334 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1334
  have h1335 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1335
  have h1336 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1332
    let h_nonempty := h1333
    let h_no_bot := h1334
    let h_countable := h1335
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1332
    let h_nonempty := h1333
    let h_no_bot := h1334
    let h_countable := h1335
    let h_countable_coinitial := h1336
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact771 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition772 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h1339 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1339
  have h1340 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1339
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1340
  have h1338 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1339
    let h_nonempty := h1340
    exact (inferInstance))
  exact h1338
theorem fact773 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1341 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1342 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic118 _ _ _ fact771 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact774 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1345 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1346 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact244 («conditional_rule.product-completely-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact775 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact776 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact775 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact777 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1352 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic39 _ _ _ fact240 fact776 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact778 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact779 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact780 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1362 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1362
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1362
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact781 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ _ fact779 fact780 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact782 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic19 _ _ _ fact778 fact781 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact783 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact782 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact784 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1366 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1367 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic118 _ _ _ fact783 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact785 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact786 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact785 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact787 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact786 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact788 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact787 fact256 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact789 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1379 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1379
  have h1380 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1379
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1380
  have h1381 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1381
  have h1382 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1382
  have h1383 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1379
    let h_nonempty := h1380
    let h_no_bot := h1381
    let h_countable := h1382
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1379
    let h_nonempty := h1380
    let h_no_bot := h1381
    let h_countable := h1382
    let h_countable_coinitial := h1383
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact790 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1384 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic78 _ _ fact789 («conditional_rule.product-countably-metacompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact791 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact792 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic120 _ _ _ fact791 fact780 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact793 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ _ fact792 fact780 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact794 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1391 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic78 _ _ fact793 («conditional_rule.product-discrete-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact795 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1394 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1395 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact271 («conditional_rule.product-functionally-hausdorff» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact796 : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic33 _ _ _ fact769 fact794 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact797 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact798 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact797 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact799 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact798 fact287 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact800 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact797 fact286 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact801 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1408 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1409 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact293 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact802 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact776 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact803 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1414 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic44 _ _ _ fact240 fact802 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact804 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact789 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact805 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact804 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact806 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1421 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic78 _ _ fact805 («conditional_rule.product-paracompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact807 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact786 fact290 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact808 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact804 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact809 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1428 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic78 _ _ fact808 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact810 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1431 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1432 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic118 _ _ _ fact782 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact811 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1435 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1436 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact243 («conditional_rule.product-scattered» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact812 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact778 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact813 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact812 fact270 (fun _ _ ↦ «conditional_rule.product-strongly-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact814 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact794 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact815 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1445 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1446 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact242 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact816 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1449 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1450 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact318 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact817 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1453 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1454 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact292 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact818 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1457 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1458 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact281 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact819 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1461 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1462 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact322 («conditional_rule.product-totally-path-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact820 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1465 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1466 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact324 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact821 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1469 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1470 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic119 _ _ _ fact326 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact822 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic19 _ _ _ fact798 fact808 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact823 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1475 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition772
  have _h1476 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic118 _ _ _ fact822 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact824 : CompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic3 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact825 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact826 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic5 _ _ fact825 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact827 : ¬(PerfectlyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic45 _ _ fact826 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact828 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic2 _ _ fact827 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact829 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact830 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact831 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic33 _ _ _ fact830 fact825 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact832 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic45 _ _ fact831 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact833 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact834 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact835 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic40 _ _ _ _ fact833 fact834 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact836 : CountablyCompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ fact824 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact837 : TopologyByExample.CountablyParacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ fact836 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact838 : TopologyByExample.CountablyMetacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic8 _ _ fact837 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact839 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact840 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ fact839 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact841 : ¬(DiscreteTopology (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic78 _ _ fact840 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact842 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact843 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact844 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic14 _ _ fact843 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact845 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic17 _ _ _ fact835 fact844 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact846 : ¬(IndiscreteTopology (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic2 _ _ fact827 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact847 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact848 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ _ fact847 fact826 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact849 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic5 _ _ fact848 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact850 : ¬(LocallyPathConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic45 _ _ fact849 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact851 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic2 _ _ fact850 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact852 : ¬(LocallyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic45 _ _ fact848 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact853 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic40 _ _ _ _ fact833 fact834 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact854 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic40 _ _ _ _ fact833 fact834 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact855 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic14 _ _ fact842 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact856 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic33 _ _ _ fact835 fact846 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact857 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic8 _ _ fact833 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact858 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic14 _ _ fact857 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact859 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic75 _ _ _ fact833 fact834 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact860 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic20 _ _ _ fact855 fact858 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact861 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact862 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic76 _ _ _ fact847 fact834 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact863 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic24 _ _ _ fact862 fact844 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact864 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic29 _ _ _ fact833 fact834 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact865 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.arcConnectedSpace
theorem fact866 : CompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic3 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact867 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact868 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact869 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic8 _ _ fact868 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact870 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact871 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic5 _ _ fact870 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact872 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact871 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact873 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic26 _ _ _ fact869 fact872 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact874 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic12 _ _ _ fact867 fact873 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact875 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic45 _ _ fact874 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact876 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.stronglyConnectedSpace
theorem fact877 : PreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic8 _ _ fact876 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact878 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact879 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact878 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact880 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic8 _ _ fact879 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact881 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact882 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic8 _ _ fact881 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact883 : T1Space TopologyByExample.OpcHewittCondensedComb :=
  propLogic63 _ _ fact882 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition884 : Nonempty TopologyByExample.OpcHewittCondensedComb := by
  have h1573 : Nonempty TopologyByExample.OpcHewittCondensedComb := inferInstance
  exact h1573
theorem fact885 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedComb :=
  have _h1574 : Nonempty TopologyByExample.OpcHewittCondensedComb := condition884
  propLogic8 _ _ fact883 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact886 : ¬(LocallyConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic78 _ _ fact870 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact887 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic78 _ _ fact871 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact888 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic8 _ _ fact882 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact889 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact890 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic16 _ _ _ fact867 fact889 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact891 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ _ fact888 fact890 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact892 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic32 _ _ _ fact868 fact891 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact893 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic121 _ _ _ _ fact882 fact892 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact894 : ParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact895 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact865 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact896 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem fact897 : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic3 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact898 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact899 : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic122 _ _ _ fact898 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact900 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic2 _ _ fact899 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact901 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic2 _ _ fact900 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact902 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact903 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition904 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h1606 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1606
theorem fact905 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h1607 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition904
  propLogic8 _ _ fact903 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact906 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact907 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact908 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic26 _ _ _ fact905 fact907 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact909 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact902 fact908 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact910 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic45 _ _ fact909 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact911 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact912 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact913 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic22 _ _ _ fact911 fact912 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact914 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ _ fact902 fact913 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact915 : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact914 («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact916 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
theorem fact917 : PreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic8 _ _ fact916 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact918 : CountablyCompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic4 _ _ fact897 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact919 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact920 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic8 _ _ fact919 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact921 : ¬(DiscreteTopology TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact907 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact922 : ¬(T25Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic122 _ _ _ fact898 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact923 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic2 _ _ fact922 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact924 : T1Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic63 _ _ fact903 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition925 : Nonempty TopologyByExample.OpcHewittStarDoubledCircle := by
  have h1637 : Nonempty TopologyByExample.OpcHewittStarDoubledCircle := inferInstance
  exact h1637
theorem fact926 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittStarDoubledCircle :=
  have _h1638 : Nonempty TopologyByExample.OpcHewittStarDoubledCircle := condition925
  propLogic8 _ _ fact924 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact927 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact928 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact929 : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic8 _ _ fact928 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact930 : ¬(NormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic123 _ _ _ _ fact903 fact898 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact931 : ParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic4 _ _ fact897 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact932 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic4 _ _ fact896 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact933 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact909 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact934 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic5 _ _ fact933 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact935 : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact934 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact936 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic8 _ _ fact903 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact937 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic5 _ _ fact898 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact938 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic16 _ _ _ fact936 fact937 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact939 : ¬(RegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact938 («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact940 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic8 _ _ fact902 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact941 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact912 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact942 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic19 _ _ _ fact940 fact941 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact943 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact903 fact942 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact944 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic30 _ _ fact943 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact945 : T0Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic63 _ _ fact936 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact946 : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact942 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact947 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact948 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic26 _ _ _ fact947 fact941 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact949 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact948 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact950 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic5 _ _ fact898 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact951 : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact950 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact952 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic33 _ _ _ fact936 fact950 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact953 : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic78 _ _ fact952 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact954 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact234 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact955 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact323 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact956 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic67 _ _ _ fact954 fact955 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact957 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic14 _ _ fact307 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact958 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic14 _ _ fact312 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact959 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact958 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact960 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ _ fact957 fact959 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact961 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact960 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact962 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic14 _ _ fact961 («conditional_rule.open-extension-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact963 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact964 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact965 : NormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact966 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic3 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact967 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact317 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact968 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) :=
  propLogic1 _ _ fact967 («conditional_rule.open-extension-t0» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact969 : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic14 _ _ fact239 («conditional_rule.open-extension-countable» (X := (WithTopology Bool ⊤)))
theorem fact970 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1723 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-discrete» (X := (WithTopology Bool ⊤)))
theorem fact971 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic5 _ _ fact970 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact972 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ fact969 fact971 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact973 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1728 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact974 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact975 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic8 _ _ fact974 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact976 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic14 _ _ fact975 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact977 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1737 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact978 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact979 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic3 _ («conditional_rule.open-extension-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact980 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact979 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact981 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1746 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (WithTopology Bool ⊤)))
theorem fact982 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic3 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact983 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact984 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact983 fact291 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact985 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic65 _ _ _ fact984 («conditional_rule.open-extension-locally-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact986 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic14 _ _ fact287 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact987 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic14 _ _ fact286 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact988 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1761 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact989 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic3 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact990 : ParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic3 _ («conditional_rule.open-extension-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact991 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic3 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact992 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1770 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact993 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1773 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact994 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact242 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact995 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1778 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact996 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1781 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact997 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1784 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact998 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1787 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact999 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1790 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact1000 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1793 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact1001 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1796 : Nonempty (WithTopology Bool ⊤) := condition237
  propLogic0 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1002 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := by
  have h1799 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1799
theorem fact1003 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  have _h1800 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := condition1002
  propLogic94 _ _ fact679 («conditional_rule.open-extension-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1004 : CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1005 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1805 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1006 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic63 _ _ fact688 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1007 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1810 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1008 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1009 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1010 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 _ _ fact1009 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1011 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1819 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1012 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1822 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1013 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1014 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic95 _ _ _ fact708 («conditional_rule.open-extension-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1015 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic63 _ _ fact681 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1016 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic30 _ _ fact682 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1017 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1833 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1018 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1019 : ParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1020 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1021 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1842 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1022 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1845 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1023 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic30 _ _ fact720 («conditional_rule.open-extension-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1024 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ («conditional_rule.open-extension-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1025 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic63 _ _ fact701 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1026 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1854 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1027 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1857 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1028 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1860 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1029 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1863 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1030 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1866 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1031 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1869 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1032 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1872 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition704
  propLogic0 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1033 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic124 _ _ fact670 fact670 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1034 : CompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact643 fact643 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1035 : ¬(CompletelyNormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic126 _ _ _ _ _ fact676 fact651 fact664 fact663 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1036 : CompletelyRegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact657 fact657 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1037 : PreconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact658 fact658 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1038 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic127 _ _ _ fact643 fact660 («conditional_rule.product-countably-metacompact-compact-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1039 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact666 fact666 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1040 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1889 : Nonempty TopologyByExample.LexicographicHilbertCube := condition667
  have _h1890 : Nonempty TopologyByExample.LexicographicHilbertCube := condition667
  propLogic128 _ _ _ _ _ _ _ fact649 fact651 fact671 fact677 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1041 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic5 _ _ fact1033 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact1042 : LocallyConnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact652 fact652 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1043 : T2Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact646 fact646 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1044 : NormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic17 _ _ _ fact1034 fact1043 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact1045 : RegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact648 fact648 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1046 : T0Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact665 fact665 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1047 : T1Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact651 fact651 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1048 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact650 fact650 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1049 : T25Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic125 _ _ fact678 fact678 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1050 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact1051 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1052 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1053 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1051 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1054 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic21 _ _ _ fact1052 fact1053 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1055 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1056 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ fact1055 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1057 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1058 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic21 _ _ _ fact1057 fact1053 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1059 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1060 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ fact1055 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1061 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ fact1060 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1062 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1063 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact1062 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1064 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact1065 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1066 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ fact1065 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1067 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1068 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ fact1067 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1069 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h1935 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h1935
theorem fact1070 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h1936 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1069
  propLogic8 _ _ fact1068 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1071 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact1072 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact1050 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1073 : ¬(LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact1062 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1074 : ¬(IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact1073 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1075 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact1073 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1076 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1077 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact1051 fact1076 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1078 : ParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1079 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact1050 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1080 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ _ fact1067 fact1079 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1081 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact1071 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1082 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic12 _ _ _ fact1068 fact1081 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1083 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1084 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ _ fact1058 fact1074 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1085 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ fact1068 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1086 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact1081 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1087 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1066 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1088 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic129 _ _ _ _ fact1083 fact1068 fact1064 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1089 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1972 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1972
  have h1973 : Countable ℕ := inferInstance
  let : Countable ℕ := h1973
  have h1974 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1972
    let h_countable := h1973
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1972
    let h_countable := h1973
    let h_countable_cofinal := h1974
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1090 : Nonempty (Topology.WithUpper ℕ) := by
  have h1976 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1977 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1976
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1977
  have h1975 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1976
    let h_nonempty := h1977
    exact (inferInstance))
  exact h1975
theorem fact1091 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1978 : Nonempty (Topology.WithUpper ℕ) := condition1090
  propLogic2 _ _ fact1089 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1092 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1981 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1981
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1093 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1094 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic8 _ _ fact1093 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1095 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1092 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1096 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic32 _ _ _ fact1095 fact1091 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1097 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact1096 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1098 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1099 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic8 _ _ fact1098 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1100 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic8 _ _ fact1099 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1101 : Countable (Topology.WithUpper ℕ) :=
  have h1998 : Countable ℕ := inferInstance
  let : Countable ℕ := h1998
  (by
    let X := ℕ
    let h_countable := h1998
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact1103 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1104 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic8 _ _ fact1103 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1105 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact1102 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact1106 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1107 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1106 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1108 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h2011 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h2011
  (by
    let X := ℕ
    let h_nontrivial := h2011
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1109 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic16 _ _ _ fact1107 fact1108 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1110 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1111 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h2015 : Nonempty (Topology.WithUpper ℕ) := condition1090
  propLogic17 _ _ _ fact1092 fact1110 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1112 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1113 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1114 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic8 _ _ fact1113 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1115 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact1091 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1116 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic106 _ _ _ _ _ fact1110 fact1112 fact1114 fact1115 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1117 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ _ fact1110 fact1108 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1118 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1092 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1119 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact1098 fact1117 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1120 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact1119 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1121 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic26 _ _ _ fact1113 fact1105 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact1122 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ _ fact1101 fact1121 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1123 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic19 _ _ _ fact1106 fact1108 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1124 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact1123 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1125 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
theorem fact1126 : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem fact1127 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1125 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1128 : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic8 _ _ fact1127 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1129 : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1126 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1130 : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1129 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1131 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic8 _ _ fact1130 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1132 : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem fact1133 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact1134 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact1135 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic8 _ _ fact1134 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1136 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1126 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1137 : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem fact1138 : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
theorem fact1139 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact1140 : T2Space TopologyByExample.SolomonScattered :=
  propLogic8 _ _ fact1139 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact1141 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact1142 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ _ fact1140 fact1141 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1143 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact1144 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact1145 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic16 _ _ _ fact1143 fact1144 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1146 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic2 _ _ fact1145 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact1147 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1148 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact1149 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact1150 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1149 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1151 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic2 _ _ fact1144 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1152 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic8 _ _ fact1139 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact1153 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact1143 fact1151 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1154 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic8 _ _ fact1139 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1155 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact1154 fact1151 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1156 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1155 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1157 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1150 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1158 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1147 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1159 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1148 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1160 : T0Space TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1143 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1161 : T1Space TopologyByExample.SolomonScattered :=
  propLogic8 _ _ fact1140 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1162 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1154 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1163 : T25Space TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1164 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1165 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic8 _ _ fact1164 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1166 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2099 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2099
theorem fact1167 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2100 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1166
  propLogic8 _ _ fact1165 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1168 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact1169 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic8 _ _ fact1168 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1170 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic8 _ _ fact1169 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1171 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h2107 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h2107
theorem fact1172 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h2108 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition1171
  propLogic8 _ _ fact1170 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1173 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1174 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic8 _ _ fact1173 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1175 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1176 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic31 _ _ _ fact1164 fact1175 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1177 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic81 _ _ _ _ fact1174 fact1176 fact1164 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1178 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact1179 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic8 _ _ fact1178 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1180 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact1181 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic20 _ _ _ fact1179 fact1180 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1182 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic31 _ _ _ fact1169 fact1181 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1183 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic102 _ _ _ _ _ fact1167 fact1172 fact1177 fact1182 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1184 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic102 _ _ _ _ _ fact1167 fact1172 fact1174 fact1179 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1185 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1186 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space))) :=
  propLogic101 _ _ _ _ _ fact1167 fact1172 fact1185 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1187 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic3 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1188 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic8 _ _ fact1175 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1189 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic8 _ _ fact1180 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1190 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic105 _ _ _ _ _ fact1167 fact1172 fact1188 fact1189 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1191 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic20 _ _ _ fact1174 fact1175 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1192 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic105 _ _ _ _ _ fact1167 fact1172 fact1191 fact1181 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1193 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic105 _ _ _ _ _ fact1167 fact1172 fact1173 fact1178 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1194 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic8 _ _ fact1165 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1195 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic8 _ _ fact1170 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1196 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic105 _ _ _ _ _ fact1167 fact1172 fact1194 fact1195 («conditional_rule.wedge-t0» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1197 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic105 _ _ _ _ _ fact1167 fact1172 fact1165 fact1170 («conditional_rule.wedge-t1» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1198 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic105 _ _ _ _ _ fact1167 fact1172 fact1164 fact1169 («conditional_rule.wedge-t2» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1199 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1200 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2155 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2154 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1199 h2155
    exact h2154
theorem fact1201 : T1Space TopologyByExample.LongLine :=
  propLogic8 _ _ fact1200 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1202 : Nonempty TopologyByExample.LongLine := by
  have h2157 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h2157
theorem fact1203 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h2158 : Nonempty TopologyByExample.LongLine := condition1202
  propLogic8 _ _ fact1201 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1204 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1205 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic31 _ _ _ fact1200 fact1204 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact1206 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ _ _ fact705 fact1203 fact679 fact1205 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1207 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1208 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ _ _ fact705 fact1203 fact1207 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1209 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2167 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2166 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic8 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1199 h2167
    exact h2166
theorem fact1210 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ _ _ fact705 fact1203 fact688 fact1209 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1211 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact1204 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1212 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ _ _ fact705 fact1203 fact694 fact1211 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1213 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1214 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact1213 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1215 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1214 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1216 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact1215 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact1217 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ _ _ fact705 fact1203 fact697 fact1216 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1218 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic3 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1219 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1220 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1219 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1221 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic8 _ _ fact1220 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1222 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic52 _ _ _ _ _ fact705 fact1203 fact681 fact1221 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1223 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ _ _ fact705 fact1203 fact682 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1224 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1209 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1225 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic52 _ _ _ _ _ fact705 fact1203 fact712 fact1224 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1226 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic26 _ _ _ fact1214 fact1207 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1227 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ _ _ fact705 fact1203 fact1226 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1228 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic52 _ _ _ _ _ fact705 fact1203 fact714 fact1204 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1229 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ _ _ fact705 fact1203 fact710 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1230 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic82 _ _ _ _ _ fact964 fact1203 fact956 fact1205 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1231 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic82 _ _ _ _ _ fact964 fact1203 fact962 fact1209 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1232 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic82 _ _ _ _ _ fact964 fact1203 fact963 fact1211 («conditional_rule.wedge-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1233 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic3 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1234 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic87 _ _ _ _ _ fact964 fact1203 fact965 fact1224 («conditional_rule.wedge-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1235 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic87 _ _ _ _ _ fact964 fact1203 fact966 fact1204 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1236 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine))) :=
  propLogic130 _ _ _ _ _ fact964 fact1203 fact968 («conditional_rule.wedge-t0» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
